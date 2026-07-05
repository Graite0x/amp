#!/usr/bin/env bash
# init.sh — bring the project up from a clean clone.
# Contract: idempotent, no human input, finishes in under 120s.
# Coding agents run this at the start of every session.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

PORT="${PORT:-3000}"
DB_FILE="${DB_FILE:-$ROOT/.data/app.db}"
LOG_FILE="$ROOT/.data/server.log"
PID_FILE="$ROOT/.data/server.pid"

# --- 1. sanity checks -----------------------------------------------------
command -v node >/dev/null 2>&1 || { echo "node is required"; exit 1; }
command -v npm  >/dev/null 2>&1 || { echo "npm is required";  exit 1; }

NODE_MAJOR="$(node -v | sed 's/v\([0-9]*\).*/\1/')"
if [ "$NODE_MAJOR" -lt 18 ]; then
  echo "node 18+ required (found $(node -v))"
  exit 1
fi

mkdir -p "$ROOT/.data"

# --- 2. install dependencies (idempotent, uses lockfile) ------------------
if [ ! -d node_modules ] || [ package-lock.json -nt node_modules ]; then
  echo "[init] installing dependencies..."
  npm ci --silent
else
  echo "[init] dependencies up to date, skipping install"
fi

# --- 3. local sqlite database + migrations --------------------------------
if [ ! -f "$DB_FILE" ]; then
  echo "[init] creating local sqlite database at $DB_FILE"
  npm run --silent db:migrate
else
  echo "[init] applying pending migrations (idempotent)"
  npm run --silent db:migrate
fi

# --- 4. stop any previously-running dev server ----------------------------
if [ -f "$PID_FILE" ] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
  echo "[init] stopping previous dev server (pid $(cat "$PID_FILE"))"
  kill "$(cat "$PID_FILE")" 2>/dev/null || true
  sleep 1
fi

# --- 5. start dev server in background ------------------------------------
echo "[init] starting dev server on port $PORT..."
: > "$LOG_FILE"
PORT="$PORT" nohup npm run dev >"$LOG_FILE" 2>&1 &
echo $! > "$PID_FILE"

# --- 6. wait for localhost readiness (max 60s) ----------------------------
READY=0
for i in $(seq 1 60); do
  if curl -sf "http://localhost:$PORT" >/dev/null 2>&1; then
    READY=1
    break
  fi
  sleep 1
done

if [ "$READY" -ne 1 ]; then
  echo "[init] dev server failed to become ready in 60s"
  echo "[init] last 40 lines of $LOG_FILE:"
  tail -n 40 "$LOG_FILE" || true
  exit 1
fi

echo "[init] ready. dev server up at http://localhost:$PORT (pid $(cat "$PID_FILE"))"
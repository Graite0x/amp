#!/usr/bin/env bash
# amp installer — fallback for users who don't want npx
# usage: curl -fsSL https://raw.githubusercontent.com/Graite0x/amp/main/install.sh | bash

set -euo pipefail

REPO="Graite0x/amp"
INSTALL_DIR="${AMP_INSTALL_DIR:-$HOME/.amp}"
BIN_DIR="${AMP_BIN_DIR:-$HOME/.local/bin}"
TARBALL_URL="https://github.com/${REPO}/archive/refs/heads/main.tar.gz"

if ! command -v node >/dev/null 2>&1; then
  echo "warning: node is not installed. amp needs node >=18. install from https://nodejs.org/" >&2
  exit 1
fi

NODE_MAJOR=$(node -p "process.versions.node.split('.')[0]")
if [ "$NODE_MAJOR" -lt 18 ]; then
  echo "warning: node $(node -v) is too old. amp needs node >=18." >&2
  exit 1
fi

echo "installing amp into ${INSTALL_DIR}..."
mkdir -p "${INSTALL_DIR}" "${BIN_DIR}"

TMP=$(mktemp -d)
trap 'rm -rf "${TMP}"' EXIT

curl -fsSL "${TARBALL_URL}" | tar -xz -C "${TMP}"
rm -rf "${INSTALL_DIR}"
mv "${TMP}"/amp-* "${INSTALL_DIR}"

chmod +x "${INSTALL_DIR}/bin/amp"
ln -sf "${INSTALL_DIR}/bin/amp" "${BIN_DIR}/amp"

echo "amp installed. make sure ${BIN_DIR} is on your PATH."
echo "run: amp scan"
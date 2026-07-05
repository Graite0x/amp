# amp

<p align="center">
  <b>amp up your Claude Code setup — the harness pattern in one command.</b>
</p>

<p align="center">
  <a href="https://www.npmjs.com/package/amp"><img src="https://img.shields.io/badge/npm-amp-black" alt="npm" /></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="license" /></a>
  <img src="https://img.shields.io/badge/harness-A%2B-brightgreen" alt="amp score" />
</p>

---

one command reads your Claude Code project, scores your harness on Anthropic's `Effective Harnesses for Long-Running Agents` reference standard, and installs the missing pieces.

no template zoo. no copy-paste. no deps. just one score, one boost.

## Demo

```
$ npx amp scan

  scanning /Users/you/projects/checkout-api ...

  CLAUDE.md            ✅ present
  init.sh              ❌ missing
  feature_list.json    ❌ missing
  claude-progress.txt  ❌ missing
  broken-window hook   ❌ missing
  .claude/skills/      ⚠  0 skills
  stop.sh / reset.sh   ❌ missing

  harness capacity     ▓▓▓░░░░░░░░░░░░░░░░░  15%
                       generic loop. long runs will drift.

  → run  npx amp boost  to install the harness pieces
```

```
$ npx amp boost

  installing harness pieces ...

    ✅ init.sh
    ✅ stop.sh, test.sh, reset.sh
    ✅ feature_list.json          (10 reference entries)
    ✅ claude-progress.txt        (4-section canonical format)
    ✅ CLAUDE.md                  (project instructions)
    ✅ .claude/skills/grill-me
    ✅ .claude/skills/passfail
    ✅ .claude/skills/broken-window
    ✅ .claude/skills/progress-note
    ✅ .claude/skills/feature-list-init
    ✅ .claude/skills/self-review

  harness capacity     ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░░░  84%   (+69)
                       A- · production shift discipline

  now edit the templates to match your project.
```

that's it. one npx call, your project has the full Anthropic-recommended harness — reference files, six curated skills, all four canonical script names.

## What amp does

- **scores your harness** on the 13 checks from Anthropic's post — screenshot the number
- **installs the reference standard** in one command — no config, no wizard
- **ships six curated skills** (below) that enforce the loop discipline
- **respects your existing files** — won't overwrite what's already there

## What amp doesn't do (yet)

- doesn't parse your CLAUDE.md to generate bespoke feature entries — you edit the template. that's v0.2.
- doesn't detect your stack — templates are Node/npm-oriented. rewrite `init.sh` for your language.
- not a linter with dozens of rules. one score, six skills, four templates.

## Quickstart

```
npx amp scan       # see where you are
npx amp boost      # install the pieces
npx amp show       # what was added last boost
```

empty project? `npx amp init` scaffolds the same set (currently identical to boost — the interactive flow lands in v0.2).

## The 6 skills amp installs

| skill                | what it does                                                                                        |
| -------------------- | --------------------------------------------------------------------------------------------------- |
| `grill-me`           | 8-question interview that forces spec-clarity before any code is written                            |
| `passfail`           | the ONLY way to flip a `feature_list.json` entry to true — requires a linked verification artifact  |
| `broken-window`      | session-start smoke test of the last-shipped feature. revert if broken.                             |
| `progress-note`      | enforces the 4-section Anthropic format for `claude-progress.txt` at session end                    |
| `feature-list-init`  | scans your spec and drafts a comprehensive `feature_list.json` (100+ entries for a typical web app) |
| `self-review`        | roleplays a skeptical senior reviewer before you commit                                             |

each is a plain `SKILL.md` markdown file. edit them. own them.

## What the score measures

13 weighted checks pulled directly from the Anthropic post:

- `CLAUDE.md` present (15 pts)
- `init.sh` present (15 pts)
- `feature_list.json` present + valid schema (22 pts)
- `claude-progress.txt` present + all 4 canonical headers (15 pts)
- `stop.sh` / `test.sh` / `reset.sh` (13 pts)
- `.claude/` directory + skills + hooks configured (15 pts)
- git initialized (5 pts)

total: 100. A+ ≥ 90, A ≥ 80, B ≥ 65, C ≥ 50, F < 50.

## How this fits with Anthropic's post

[Effective Harnesses for Long-Running Agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) (Nov 2025) named the pattern: initializer + coding agent, `feature_list.json`, broken-window check, clean-state contract.

the post named the pattern. amp ships the files.

## Roadmap

**v0.1 (this):** score + install the reference standard.
**v0.2:** parse your CLAUDE.md and generate bespoke feature_list entries. stack detection. auto-commit on boost.
**v0.3:** multi-harness compat (Claude Code + Codex + Cursor + Gemini CLI from one source).

## Contributing

PRs welcome. the scoring rubric lives in `bin/amp` (search for `WEIGHTS`). the templates in `templates/` are the reference standard — improve them and everyone downstream gets the improvement.

if `amp boost` produces a worse harness than what was there, open an issue with the repo link and the `amp scan` output.

## License

MIT. do whatever. ⭐ if it saved you a session.

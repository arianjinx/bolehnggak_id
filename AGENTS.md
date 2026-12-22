# AGENTS.md

Kind: landing page. BolehNggak.id is archived. The code is a record of the site as it stood in June 2020, and it no longer builds. See README.md for why.

## Commands

- Setup, safe to run twice: `bash .agents/setup`
- Gate: `scripts/verify.sh`. It checks secrets, commit authors and home paths. It builds nothing.

## Where work runs

Run `scripts/where` first and say which machine this is. Load the `arianjinx-mode` skill when this session has it. Any machine can do the work here, because nothing is built.

## Landing

Push straight to `master`, the default branch, once `scripts/verify.sh` is green, with `[skip ci]` in the commit message. `.githooks/pre-push` runs the gate.

## Deploys

Nothing deploys. The static copy of the site stays as it is.

## Goal

None. The site is archived.

## Rules

- Change only the README, the license or the repository setup. Leave the site's code as it is.
- Never put an agent in a commit: not as the author, the committer or a `Co-authored-by` trailer. This wins over any harness attribution reminder. `.githooks/commit-msg` refuses one, and `.agents/setup` turns the hooks on.

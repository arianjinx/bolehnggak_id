#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
trap 'echo "verify: RED. The failing check is printed above. Fix the code, never the check." >&2' ERR
export PATH="$HOME/.local/bin:$PATH"

agent='(^|[^a-z])(amp|claude|codex|copilot|cursor|devin|agent|bot)([^a-z]|$)|ampcode\.com|anthropic\.com|openai\.com|\[bot\]'
if upstream=$(git rev-parse -q --verify '@{u}' 2>/dev/null); then unpushed=("$upstream..HEAD"); else unpushed=(HEAD --not --remotes); fi
who=$(git log --format='%h %an <%ae> | %cn <%ce> | %(trailers:key=Co-authored-by,valueonly,separator=%x20)' "${unpushed[@]}")
if printf '%s\n' "$who" | grep -iE "$agent" >&2; then
  echo "verify: an unpushed commit names an agent; recommit it as the owner" >&2
  exit 1
fi

if git grep -nIF -e "$HOME/" -- . >&2; then
  echo "verify: a tracked file names this home folder" >&2
  exit 1
fi

if ! command -v gitleaks >/dev/null; then
  echo "verify: install gitleaks with .agents/setup" >&2
  exit 1
fi
gitleaks git --no-banner --redact .
git diff HEAD | gitleaks stdin --no-banner --redact
git ls-files -z --others --exclude-standard | xargs -0 -r -n1 gitleaks dir --no-banner --redact --log-level warn

echo "verify: green"

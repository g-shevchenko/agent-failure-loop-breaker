#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

test -f README.md || fail "README.md missing"
test -f TRUST.md || fail "TRUST.md missing"
test -f VERIFY_BEFORE_INSTALL.md || fail "VERIFY_BEFORE_INSTALL.md missing"
test -f trust/agent-failure-loop-breaker.trust.json || fail "trust manifest missing"
test -f skills/failure-loop-breaker/SKILL.md || fail "skill missing"

bash -n install.sh
node --check scripts/doctor.mjs
node scripts/doctor.mjs >/dev/null

if rg -n -i -g '!scripts/agent-preinstall-check.sh' '(github_pat_|gh[pousr]_|x-access-token|authorization: bearer|api[_-]?key\s*[:=]|secret\s*[:=]|password\s*[:=]|notion_token|telegram.*token)' .; then
  fail "secret-looking pattern found"
fi

if rg -n -i \
  -g '!scripts/agent-preinstall-check.sh' \
  -g '!trust/*.json' \
  -g '!README.md' \
  -g '!TRUST.md' \
  -g '!VERIFY_BEFORE_INSTALL.md' \
  -g '!PUBLIC_RELEASE_AUDIT.md' \
  -g '!CONTRIBUTING.md' \
  '(greg-personal-claude|hwai-internal|private notion|raw trace|raw screenshot|customer data dump)' .; then
  fail "private-reference pattern found"
fi

echo "preinstall_check_ok"

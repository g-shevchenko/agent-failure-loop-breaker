#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET=""
DRY_RUN="0"

usage() {
  cat <<'USAGE'
Usage:
  bash install.sh --target /path/to/project [--dry-run]

Installs the failure-loop breaker skill and agent rules into a local project.
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:-}"
      shift 2
      ;;
    --dry-run)
      DRY_RUN="1"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage
      exit 2
      ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  echo "Missing --target" >&2
  usage
  exit 2
fi

if [[ "$TARGET" != /* ]]; then
  TARGET="$(pwd)/$TARGET"
fi

say() {
  printf '%s\n' "$*"
}

run() {
  if [[ "$DRY_RUN" == "1" ]]; then
    say "+ $*"
  else
    "$@"
  fi
}

copy_file() {
  local src="$1"
  local dst="$2"
  if [[ "$DRY_RUN" == "1" ]]; then
    say "+ install -D $src $dst"
  else
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
  fi
}

say "Target: $TARGET"
say "Mode: $([[ "$DRY_RUN" == "1" ]] && echo dry-run || echo apply)"

run mkdir -p "$TARGET"

copy_file "$ROOT/skills/failure-loop-breaker/SKILL.md" "$TARGET/.claude/skills/failure-loop-breaker/SKILL.md"
copy_file "$ROOT/skills/failure-loop-breaker/SKILL.md" "$TARGET/.codex/skills/failure-loop-breaker/SKILL.md"
copy_file "$ROOT/rules/failure-loop-breaker.md" "$TARGET/.cursor/rules/failure-loop-breaker.mdc"
copy_file "$ROOT/rules/failure-loop-breaker.md" "$TARGET/.windsurf/rules/failure-loop-breaker.md"
copy_file "$ROOT/references/failure-loop-patterns.md" "$TARGET/docs/agent-failure-loop-breaker.md"

AGENTS_FILE="$TARGET/AGENTS.md"
BLOCK_FILE="$ROOT/templates/AGENTS.failure-loop-breaker.md"

if [[ "$DRY_RUN" == "1" ]]; then
  say "+ update managed block in $AGENTS_FILE"
else
  touch "$AGENTS_FILE"
  if grep -q '<!-- agent-failure-loop-breaker:start -->' "$AGENTS_FILE"; then
    tmp="$(mktemp)"
    awk '
      /<!-- agent-failure-loop-breaker:start -->/ { skip=1; while ((getline line < block) > 0) print line; next }
      /<!-- agent-failure-loop-breaker:end -->/ { skip=0; next }
      skip != 1 { print }
    ' block="$BLOCK_FILE" "$AGENTS_FILE" > "$tmp"
    mv "$tmp" "$AGENTS_FILE"
  else
    {
      printf '\n'
      cat "$BLOCK_FILE"
    } >> "$AGENTS_FILE"
  fi
fi

say "Installed failure-loop breaker."
say "Next: tell your agent: use failure-loop breaker when the same defect repeats."


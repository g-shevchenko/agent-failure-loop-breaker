# Trust Model

The installer is intentionally boring.

It copies a skill and rule files into a target project, then appends a managed
AGENTS.md block that teaches local agents when to use the failure-loop breaker.

## No secret boundary

This package does not need secrets. If an agent asks for a token to install or
run it, stop and inspect the command.

## Expected write paths

Inside the selected target project:

- `.claude/skills/failure-loop-breaker/SKILL.md`
- `.codex/skills/failure-loop-breaker/SKILL.md`
- `.cursor/rules/failure-loop-breaker.mdc`
- `.windsurf/rules/failure-loop-breaker.md`
- `docs/agent-failure-loop-breaker.md`
- `AGENTS.md`

## Verification

```bash
bash scripts/agent-preinstall-check.sh
node scripts/doctor.mjs
bash install.sh --target /tmp/failure-loop-breaker-smoke --dry-run
```


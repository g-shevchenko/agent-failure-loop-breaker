# Public Release Audit

Release target: `g-shevchenko/agent-failure-loop-breaker`

## Checklist

- [x] Self-contained public repo.
- [x] MIT license.
- [x] Verify-before-install docs.
- [x] Trust manifest.
- [x] No API keys required.
- [x] No sudo required.
- [x] Agent docs for Claude Code, Codex, Cursor, and Windsurf.
- [x] Doctor script.
- [x] Dry-run installer.
- [x] CI audit workflow.

## Proof commands

```bash
bash scripts/agent-preinstall-check.sh
node scripts/doctor.mjs
bash install.sh --target /tmp/failure-loop-breaker-smoke --dry-run
git diff --check
```


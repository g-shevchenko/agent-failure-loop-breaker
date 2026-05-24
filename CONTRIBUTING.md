# Contributing

Pull requests should keep the package inspectable and boring.

Before opening a PR:

```bash
bash scripts/agent-preinstall-check.sh
node scripts/doctor.mjs
bash install.sh --target /tmp/failure-loop-breaker-smoke --dry-run
git diff --check
```

Do not add secrets, private repo paths, raw traces, customer data, or examples
that require private infrastructure.


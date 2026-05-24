# Verify Before Install

1. Clone the repo.
2. Read `README.md`, `TRUST.md`, and `install.sh`.
3. Run:

```bash
bash scripts/agent-preinstall-check.sh
node scripts/doctor.mjs
```

4. Preview target writes:

```bash
bash install.sh --target /path/to/project --dry-run
```

5. Install only after the write paths match what you expect:

```bash
bash install.sh --target /path/to/project
```


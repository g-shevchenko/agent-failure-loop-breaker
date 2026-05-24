# Agent Failure Loop Breaker

Stop AI coding agents from repeating the same failed fix while calling it progress.

This repository packages a small, installable guardrail for Claude Code, Codex,
Cursor, Windsurf, and other repo agents. It turns a repeated defect into a
different mode of work: stop, diagnose, write a red-first gate, validate blind,
then either continue with evidence or hand the decision back to a human.

Origin essay: https://gregshevchenko.com/notes/ai-agent-failure-loop-breakers/

## Why this exists

AI agents can look busy while staying in the same failure loop:

- the user reports the same defect again;
- the agent patches the same surface again;
- the proof is too weak to catch the real problem;
- the agent asks for another human visual review;
- the defect survives.

The fix is not a better apology. The fix is a workflow interrupt.

## Verify before install

Clone and inspect first:

```bash
git clone https://github.com/g-shevchenko/agent-failure-loop-breaker.git
cd agent-failure-loop-breaker
bash scripts/agent-preinstall-check.sh
node scripts/doctor.mjs
```

Fast install after inspection:

```bash
bash install.sh --target /path/to/your/project
```

Dry run:

```bash
bash install.sh --target /path/to/your/project --dry-run
```

## What gets installed

By default the installer writes:

- `.claude/skills/failure-loop-breaker/SKILL.md`
- `.codex/skills/failure-loop-breaker/SKILL.md`
- `.cursor/rules/failure-loop-breaker.mdc`
- `.windsurf/rules/failure-loop-breaker.md`
- `docs/agent-failure-loop-breaker.md`
- a managed block in `AGENTS.md`

It does not require API keys, sudo, background services, network access at
runtime, or access to private Humanswith.ai systems.

## When agents should trigger it

Use this skill when a user says any of:

- "same bug again"
- "you did not fix it"
- "stop going in circles"
- "your gate is too weak"
- "prove this with TDD"
- "do not send this back for manual review until the checker catches it"
- "петля", "по кругу", "не дотянул", "ворота слабые", "сначала тесты"

## Core rule

After the same defect class appears twice, the agent must stop normal
implementation. It may not continue by making another speculative patch.

Instead it must produce:

1. A failure-loop diagnosis.
2. A rejected corpus of known-bad examples.
3. A red-first deterministic gate that fails on that corpus.
4. A fix that passes the gate.
5. A blind or independent validation pass when the author has seen the answer.
6. A bounded handoff if the gate cannot represent the user-visible defect.

## Public release posture

This is a public Humanswith.ai devtool repo. It is intentionally self-contained:
no private paths, no secrets, no private screenshots, no internal endpoints.

Run the audit before publishing changes:

```bash
bash scripts/agent-preinstall-check.sh
git diff --check
```


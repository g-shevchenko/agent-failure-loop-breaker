---
name: failure-loop-breaker
description: Use when an AI agent repeats the same failed fix, a user says the work is going in circles, gates are too weak, TDD/proof-loop is requested, or the agent must stop speculative patching and build a rejected corpus, red-first deterministic gate, blind validation, and decision handoff.
metadata:
  short-description: Stop repeated AI-agent failure loops with red-first gates
---

# Failure Loop Breaker

This skill interrupts repeated AI-agent failure loops.

Use it when a user reports the same defect class twice, says the agent is going
in circles, says the gate is weak, asks for TDD first, or asks not to return
work for manual review until the checker catches the visible defect.

## Hard Stop Rule

If the same defect class appears twice, stop normal implementation.

Do not make another speculative patch. Do not claim the work is fixed because
a proxy metric improved. Do not ask the user to inspect another build until
your own gate catches the previous failure.

## Required Output Before More Edits

Produce a compact failure-loop report:

```text
Failure class:
Repeated symptom:
Why previous proof missed it:
Rejected examples:
New red gate:
Pass threshold:
Blind/independent validation plan:
Continue / stop / human decision:
```

## Workflow

1. **Classify the repeated defect.**
   Name the stable failure class, not only the latest screenshot or complaint.

2. **Build a rejected corpus.**
   Collect at least three known-bad examples. Include the user's repeated
   examples and one near miss. Keep raw private data out of public artifacts.

3. **Write the red gate before patching.**
   The gate must fail on the rejected corpus. If it does not fail, the gate is
   not measuring the user's problem.

4. **Patch only after red.**
   Make the smallest implementation change that targets the measured failure.

5. **Run proof loop.**
   Verify before/after. Show the score delta. If the score cannot represent
   the human-visible issue, say so and stop.

6. **Use blind validation when contaminated.**
   If you wrote the expected answer or have seen the target output, do not
   grade your own subjective result as final. Use an independent reviewer,
   blind sample, or deterministic metric.

7. **Escalate after two failed redesigns.**
   If two new gates still miss the user's complaint, stop implementation and
   switch to research/architecture/handoff. Continuing patches is the failure.

## Gate Quality Checklist

A gate is acceptable only if all are true:

- It fails on the known-bad examples before the fix.
- It passes on known-good examples.
- It measures the artifact the user sees, not only an internal proxy.
- It has a threshold and a reason for that threshold.
- It reports per-case failures, not only a single aggregate score.
- It includes regression examples for every repeated user complaint.

## Anti-Patterns

- Patch-first, test-later.
- "Looks better to me" as proof.
- A metric that improves while the user-visible defect remains.
- Asking the user to re-check the same failure class after a weak gate.
- Hand-fitting the gate to one screenshot or one exact answer.
- Treating screenshots, generated artifacts, or subjective layout as passed
  without visual or deterministic artifact proof.

## Decision Rule

Continue only when the red gate turns green and the proof artifact shows the
user-visible failure class is gone.

Stop when the gate cannot see the defect, the defect class repeats after a
claimed fix, or the next step needs taste/strategy rather than execution.


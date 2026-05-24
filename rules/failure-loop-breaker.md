# Failure Loop Breaker Rule

When the same defect class appears twice, agents must stop normal patching.

Required sequence:

1. Name the repeated failure class.
2. Build a rejected corpus from known-bad examples.
3. Write a red-first gate that fails on those examples.
4. Patch only after the gate fails for the right reason.
5. Re-run the gate and report before/after.
6. Use blind or independent validation for subjective outputs.
7. Hand off when the gate cannot represent the human-visible defect.

Forbidden:

- another speculative patch before a red gate;
- asking for manual review when the gate still misses the known defect;
- claiming success from an aggregate score while per-case failures remain;
- validating your own expected output after seeing the answer key.


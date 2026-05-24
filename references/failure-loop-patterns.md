# Failure Loop Patterns

## Proxy gate failure

The agent measures something adjacent to the real problem. The score improves,
but the user-visible defect remains.

Fix: replace the proxy with a per-case gate built from rejected examples.

## Contaminated validation

The same agent writes the fix, knows the target, and judges the output.

Fix: use blind validation or a deterministic checker with withheld examples.

## Local patch churn

The agent keeps editing the latest visible symptom instead of redesigning the
representation or proof system.

Fix: stop implementation and write a failure taxonomy before the next patch.

## Manual-review laundering

The agent ships another artifact to the user even though its own gate cannot
detect the prior failure.

Fix: no handoff until the gate fails on the old artifact and passes on the new
artifact, or the agent explicitly asks for a human decision because automation
cannot represent the taste/quality requirement.


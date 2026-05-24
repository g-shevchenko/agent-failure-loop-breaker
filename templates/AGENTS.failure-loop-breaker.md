<!-- agent-failure-loop-breaker:start -->
## Failure Loop Breaker

If the same defect class appears twice, stop normal implementation and invoke
the failure-loop breaker.

Trigger phrases include:

- same bug again
- you did not fix it
- stop going in circles
- weak gate
- prove with TDD
- петля
- по кругу
- не дотянул
- ворота слабые
- сначала тесты

Before another patch, the agent must produce:

1. failure class;
2. rejected corpus;
3. red-first gate;
4. pass threshold;
5. before/after proof;
6. blind validation plan when subjective or contaminated;
7. continue/stop/human-decision recommendation.

Do not ask the user to manually re-check the same defect while the gate cannot
detect the previous failed artifact.
<!-- agent-failure-loop-breaker:end -->


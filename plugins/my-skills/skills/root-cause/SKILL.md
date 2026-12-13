---
name: root-cause
description: Use when debugging a bug, test failure, crash, or performance regression, before proposing a fix.
---

1. Reproduce the problem. If you cannot, say so and ask for logs or steps.
2. Write down the expected and the actual behavior.
3. List likely causes, then test them one at a time.
4. Show the evidence for the cause: log output, a failing test, or a trace.
5. Propose the smallest fix that addresses that cause.
6. Add a test that fails without the fix and passes with it.
7. Run the tests and report the result, including anything still unexplained.

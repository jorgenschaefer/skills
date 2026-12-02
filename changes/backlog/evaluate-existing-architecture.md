---
effort: L
value: M
---

# Evaluate an existing architecture against its quality goals

iSAQB CPSA-F LZ 01-04 names, as one of the architect's seven tasks, analysing and evaluating the architecture, above all for risks to meeting the requirements. The workflow does this only for the plan: the design reviewer (`plan-change/ARCHITECTURE_REVIEW.md`) checks that each quality goal is reached by something in docs/architecture.md and that open questions are named as risks. No step checks whether the system as built reaches its quality goals.

How it differs from the design review: it looks at the system, not a document. It reads the code, the git history and docs/architecture.md together, after the software has been in use for a while, and asks where the system misses its quality goals, where the risks and trade-offs are, and where the code has drifted from the file. Like `/review-change`, it would run in a fresh context and fix nothing.

Who would use it:

- the developer, from time to time or before a large step;
- `/plan-change` when the architecture is rethought as a whole, which today starts only from the developer's doubt;
- an existing project without docs/architecture.md. plan-change's first change assumes a new system, so today nothing recovers the architecture an existing system already has.

No test run has asked for it yet. Build it when the first existing project is brought in.

Related: `whole-repository-review-before-accept.md` also looks at the whole system, but for bugs, not for risks to the quality goals.

---
effort: M
value: L
---

# A whole-repository review before accepting a large change

A review of one change reads that change. In eule, the first part went through a build, two rounds of `/review-change` and `/try-change`, `/human-review`, `/accept-change` and the merge. Then the built-in `/code-review max` on the whole repository confirmed 15 important bugs. One was "Text typed for one incident can be saved on another incident", in a log the database refuses to change. Many were where client and server meet: refetch, live updates, tabs, the phone's outbox (`docs/evidence/2026-11-23-eule.md`, obs 1).

Open: what triggers it. A large change, the last change before a release, or a new system's first part. `/review-change` can already review a whole repository.

Seen before in kh-finder obs 4, workout-logbook obs 8 and drk-barmbek "What worked".

Related: `evaluate-existing-architecture.md` also looks at the whole system, but for risks to the quality goals, not for bugs.

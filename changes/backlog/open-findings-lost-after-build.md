---
effort: S
value: L
---

# Findings still open after the build are lost

`review-change` sends findings that are not fixed to the backlog (`review-change/SKILL.md:48`). When `build-change` runs it, what is still open after the second round only goes into the build's report (`build-change/SKILL.md:32,40`). `accept-change` sends only `## Could wait` to the backlog (`accept-change/SKILL.md:14`). Once the developer accepts the change, nothing holds those findings.

From `docs/roadmap.md`, finding 35. No test run has shown it on this path yet. The workout logbook lost two save bugs the same way, before `review-change` sent its findings to the backlog.

---
effort: S
value: L
---

# `upgrade-dependencies` ignores known vulnerabilities

There is no `npm audit`, and nothing puts security fixes first. If the fix for a known vulnerability is a major version that turns the checks red, the skill reverts it and hands it to the backlog like any other upgrade (`upgrade-dependencies/SKILL.md:56-66,94-97`).

From `docs/roadmap.md`, finding 15. No test run has shown it yet.

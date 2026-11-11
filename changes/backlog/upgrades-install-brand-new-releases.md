---
effort: M
value: M
---

# Upgrades install releases that are days old

`upgrade-dependencies` installs the newest versions right away, and their install scripts run (`upgrade-dependencies/SKILL.md:35,54`). There is no minimum age for a release, and no look at new transitive dependencies or install scripts. A compromised release that came out yesterday runs on the developer's machine.

From `docs/roadmap.md`, finding 20. No test run has shown it yet.

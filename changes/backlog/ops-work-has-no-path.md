---
effort: M
value: L
---

# Ops work has no path through the skills

Some work changes no software design: setting up off-site backups, heartbeats and alerts, moving apps to another host, copying data from SQLite to Postgres. `discover-change`, `discover-domain` and `design-change` find no domain and no architecture decision in it, so nothing fits. The work then runs as a bare session.

What such work needs instead is a short plan with five parts: the decisions the developer makes (such as where backups go and who holds the key), the steps, how to check each step (a restore test, an alert that fires once on purpose), how to roll back, and the runbook it leaves behind, such as the restore steps in the README.

Found while planning `infrastructure`'s off-machine backups and heartbeats and `drk-meldekopf`'s move to Postgres, 2026-11-29 (`../infrastructure/changes/backlog/off-machine-backups.md`, `job-heartbeats.md`, `../drk-meldekopf/changes/backlog/meldekopf-on-postgres.md`).

---
effort: S
value: M
---

# `learn-from-sessions` never reads a resumed session again

The list of read sessions holds only their IDs (`learn-from-sessions/sessions.py:59-70`). A session still running in another terminal is marked as read, and so is one the developer later resumes. Its later turns are skipped on every run, and nobody notices.

From `docs/roadmap.md`, finding 36. No test run has shown it yet.

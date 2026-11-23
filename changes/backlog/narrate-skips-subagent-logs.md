---
effort: S
value: M
---

# `narrate.py` leaves out what subagents did

A subagent's log is a file of its own, under `<session>/subagents/agent-*.jsonl`, and every line in it is marked `isSidechain`. `learn-from-sessions/narrate.py` skips such lines (lines 24-25), so it prints nothing for a subagent log. In the main session, the subagent's report shows up only as a tool result, cut to 300 characters (line 43).

So `learn-from-sessions` sees little of what fresh-context reviews, `try-change` runs and walked journeys found and did, and those are where many findings come from. Seen while reading the ORM sessions of ausgaben, domplan and workout-tracker-3 on 2026-11-23: narrate.py printed 0 bytes for `38c3d8fb/subagents/agent-a07387e7dc24e0747.jsonl`, so its contents had to be read from the raw JSON.

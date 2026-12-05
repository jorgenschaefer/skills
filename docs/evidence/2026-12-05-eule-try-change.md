# Evidence: eule, a slow `try-change` run, 2026-12-05

Two `try-change` runs tried the same change in `~/Projects/eule`:
`changes/2026-12-05-each-thing-once-in-the-stand.md`. Both ran in session
`0f3a8205`. The developer called the second one "ridiculous" because it took
so long.

| Run | Subagent | Time (UTC) | Length |
|-----|----------|------------|--------|
| first | `agent-aa3a22df` | 14:20 to 14:40 | 20 minutes, found nothing that matters |
| second | `agent-a23fa5cb` | 14:44 to past 15:23 | over 38 minutes, still running when looked at |

## Observations

### 1. The second run started the old version and tried everything twice

At 14:55 it added a worktree of `main` in its scratchpad and started a
second server on port 3260 with `bin/try-server start mainref 3260`.
Linking `node_modules` did not work, so it copied the whole folder and
started the server again (14:58). From 15:01 on it ran almost every scenario
on both servers, with scripts named by port (`cmp.mjs`, `korr.mjs`,
`aufn.mjs`, `absch.mjs`, `lsab.mjs`, `lslage.mjs`, `reload.mjs`,
`konflikt.mjs`, `pos.mjs`). The goal seems to have been to tell new problems
from old ones.

Why: nothing in the skill says to try only the change. Nothing says when a
run is done.

### 2. Every item in `## Look out for` was tried, on both servers

After the journeys it went on to offline use, corrections, reloading, two
devices, conflicts and positions. That was about 23 scripts at the time this
was written.

Why: step 2 says "where the change touches them", but there is no point
where the run stops.

### 3. Fixed waits made every script slow

Each script started a fresh Playwright browser and waited a fixed 3 to 5
seconds (`page.waitForTimeout`) at many steps. Many scripts took one to two
minutes. When a selector failed, it ran the whole script again.

### 4. Code was read, a little

It read `e2e/hilfen.ts`, grepped the e2e tests for action names, and listed
`src/app` for page routes. The skill says "Don't read the code." The core
already says this, so nothing was changed.

## What this suggests

Agreed and done.

- **Try the change, not the version before it.** Don't start the old
  version. If it is unclear whether a problem is new, report it and say so.
  Stop when what the change touches has been tried (1, 2).
- **Under `## Look out for`: waiting a fixed time** in a browser script (3).

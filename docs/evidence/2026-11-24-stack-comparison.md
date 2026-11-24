# Evidence: which stack and which review suit a coding agent, 2026-11-23 to 2026-11-24

The question was whether the developer's stack is chosen for humans, and
whether another stack would suit a coding agent better, when no human
reads or writes the code. It was answered in three steps: session logs
for the database layer, session logs for Next.js and Mantine, and one
change built three times. The builds also showed how `review-change`
compares with the built-in `/code-review max`. Each observation says what
happened, where to look, and why, as far as the runs show.

## The runs

| Step | Where |
|------|-------|
| Session logs on Prisma and Drizzle | 7 projects, about 150 sessions: ausgaben, domplan, drk-barmbek, einsatz, eule, haushaltsbuch, workout-tracker, workout-tracker-3 |
| Session logs on Next.js and the UI library | 12 projects, about 200 sessions and the review and try subagents in them |
| EULE's first part built three times | branches `stack-nextjs`, `stack-fastify` and `stack-hono` in worktrees next to `~/Projects/eule`, all from `aa9dccd`, the last design commit before the first build |
| The three builds | one workflow, `wf_b16e0da2-20d`: per stack, build, review and try, fix, review and try, fix and report, then a whole-repository `review-change` |
| Try runs on the final state of Next.js and Fastify | two subagents after the workflow |
| `/code-review max` | on `stack-nextjs` (finished); on `stack-hono` (stopped in verification by the usage limit); not on `stack-fastify` |
| `/code-review max` on the original EULE | session `a4220c4f` in `~/.claude/projects/-home-jorgen-Projects-eule/` |

The three stacks for the builds:

- **Next.js** with the App Router, Server Actions and route handlers, set up with `nextjs-project-setup`.
- **Vite and Fastify**: a React client with TanStack Router, a Fastify server with a shared Zod contract and a small typed fetch helper.
- **Vite and Hono**: the same client, a Hono server, and Hono's typed client `hc`.

All three used React, Mantine, TanStack Query, Zod, Drizzle and Postgres. All three got
the decisions made after EULE's first build: Drizzle, and map tiles served by their own container.

## Observations

### 1. For an agent, Prisma's cost is its tooling and its weak schema, not its client

In about 42 database sessions with Prisma, agents had no trouble with
the typed client: one stale client in all logs, fixed at once. The
trouble was around it:

- **Prisma Migrate wants a person at a terminal.** `migrate dev` refuses
  to run without one ("non-interactive, which is not supported"), and
  `migrate diff` needs a shadow database. Agents worked around it in at
  least four sessions. One edited `_prisma_migrations` by hand on the
  developer's database (drk-barmbek `03c5d9ed`).
- **Every Docker build needed workarounds**: libssl, a separate migrate
  stage, a fake `DATABASE_URL` for `prisma generate`, a lazy client so
  that `next build` runs.
- **The schema cannot hold the rules that keep data correct**: CHECK
  constraints, partial and case-insensitive unique indexes, row locks.
  Both race fixes in drk-barmbek needed raw SQL. In workout-tracker
  (`707c3e2c`) the rules moved out of the database into Zod.

With Drizzle (about 12 database sessions), eule's locks, savepoints,
partial and trigram indexes and CHECKs were ported in under an hour
(`60d21509`). Its gaps were safety nets it does not ship: no check that
migrations match the schema, migrations ordered only by time, random
names without `--name`, one type for the database and a transaction.

Why: Prisma's strengths serve a human typing, an agent gets little from
them, and its weak spots sit where an agent cannot see them. The Drizzle
evidence is a quarter the size of the Prisma evidence. `nextjs-project-setup`
now names Drizzle, with templates for the missing safety nets (`432fa95`).

### 2. In past projects, Next.js failed where the check cannot see

The session logs of 12 projects show the costs of Next.js in places the
fast check does not reach:

- **Runtime 500s at the line between server and client**, with `tsc`
  and all tests green. Almost always a Mantine component in a Server
  Component. In drk-barmbek it happened in 3 of 9 builds; also in
  domplan, eule and workout-tracker. Only try runs caught them.
- **Server Actions**: their IDs change with every build, which caused a
  production bug in dom (`19697c3b`). A `"use server"` file exposes every
  export, which needed two security fixes in dom. A failed action
  replaces the page and loses what was typed. `revalidatePath` lists are
  kept by hand and drift apart (haushaltsbuch `463eca52`).
- **Offline and live updates fight the server-first model.** Both
  workout apps ended up as a single-page app inside Next.js.
- **The dev toolchain breaks the check**: `.next/dev` types break `tsc`,
  two dev servers collide, Turbopack breaks on linked `node_modules`.

What did not cost anything: knowing the current version (agents read
the bundled docs), async params, standalone images.

Why: the most common failures happen at run time, often only on one
role's path, and an agent relies on the fast check.

### 3. Built three times, the stacks came out close, and the domain made most of the bugs

The three builds took the same time (about 45 minutes to the first full
build) and came out the same size (about 13,500 lines including tests).
All three checks pass. Framework bugs were rare and differ in kind:

- **Fastify**: the hand-written guard checked the raw URL, while the
  router decodes the path, so `/%61pi/...` skipped the login on every
  route. The review caught it (`63b4c85`).
- **Next.js**: a Server Action that fails shows nothing, and a retry
  creates a duplicate incident. After a restart, the old process kept
  its live streams open. Server Actions check Origin by default, which
  the other two had to add.
- **Hono**: a Vite build detail; it added its own CSRF check.
- **Mantine**: nothing clear, apart from dim text that is hard to read outdoors.

No build hit a crash at the line between server and client in Next.js.

All three fell into the same domain traps on their own, and so did the
original EULE build:

- a late or out-of-order report from a phone changes a status;
- a sign-in, a report or a position races the end of a Lage;
- writes still go into a closed Lage;
- an edit form sends every field, so a second screen's change, or a
  patient, is silently removed;
- a retry or a double tap does the same thing twice;
- a "connected" indicator follows the live stream, not whether data arrives;
- one client can block PIN sign-in for everyone.

Why: the stack decides little for an agent. Offline phones, several
screens and a record that cannot change produce the bugs, whatever the
stack. One run per stack, so small differences are noise.

### 4. `review-change` misses whole classes of bugs that `/code-review max` finds, and they are the same classes every time

On `stack-nextjs`, `review-change` ran three times: two rounds in the
build and one whole-repository review. Each reported about five findings.
Then `/code-review max` confirmed more than 15 important bugs. Some
overlap: stale edit forms, writes into a closed Lage, silent Server
Action failures and the PIN block were in `review-change`'s reports too.
These were not found by any `review-change` run:

- the incident form shows the state from one save earlier, and the next
  save undoes the first (React state reset before the refetch arrives);
- a timer keeps sending the phone's last GPS fix as fresh;
- every live event cancels the running state fetch, so under load the
  screen shows old data while it says "connected";
- the live stream never reconnects after one failed reconnect;
- a second tap on the status button sends the next step, up to "beendet";
- leaving a panel to pick a place on the map unmounts it and loses what was typed;
- clicking a marker while taking down an incident throws the draft away;
- "change password" lets someone guess the old password without limit,
  although the login is rate-limited;
- the record entry for "beendet" is written before the code decides that
  part of it is late, so the record claims a status that was never set.

The original EULE (`a4220c4f`) shows the same: after two rounds of
`review-change` and `try-change`, `/code-review max` confirmed 15 bugs.
Four of them are the same kinds as above: an old GPS fix sent as fresh,
an EventSource that never reconnects, `cancelRefetch` throwing away the
state fetch, and phone buttons that ignore queued reports. Others were
React state carrying over between items (no `key`), two tabs overwriting
each other's storage, and a phone that polls every 3 seconds.

Where `review-change` was strong: server domain logic, transactions and
races, late reports, and decisions nobody agreed to.

Why, as far as the runs show:

- **One reviewer, one context, about 14,000 lines.** It spends its depth
  on the server's domain logic. The client code, where most of the missed
  bugs are, gets little reading.
- **`/code-review max` splits the work.** Its finders each scan one area
  line by line (server domain, server HTTP, client) or look through one
  lens: behaviour that was removed, a value traced across files,
  language and framework pitfalls, wrappers and proxies, the project's
  own rules. Then one verifier per candidate tries to reproduce it, with
  jsdom, headless Chrome, the real server or a simulation of the library.
  A last sweep looks for gaps.
- **`review-change` asks for few findings.** "A long list of small things
  gets ignored" leads to about five findings per run, and the fixer only
  sees those.
- **Its `## Look out for` has no client-side kinds**: state across
  renders and unmounts, what a library does by default (cancel, retry,
  reconnect), timers that resend old data, the same action twice, every
  entry point to a security check, and record entries written before
  the outcome is decided.

New.

### 5. The fix rounds created bugs of the same family

In `stack-nextjs` and `stack-fastify`, the rule for late reports went
through three versions. Each fix answered one review finding, and the
next review found a new case: a slow phone clock, a late "beendet", two
phones. `/code-review max` still found one more: a late report that moves
the status forward is dropped.

Why: a fix answered one case, not the rule. The rule itself was a
decision for the developer, which the run made the builder decide alone.
Adds to drk-barmbek obs 1 (fixes after the review are not reviewed again).

### 6. Workflow agents read the user's last message as overriding their task

Five of six try steps in the workflow refused to run, or ran a second
review instead. They quoted the user's last message, "Just
review-change", which was only about the final review. The try runs were
done afterwards, outside the workflow.

Also: the Hono builder read later decisions from `main` through the
worktrees' shared `.git` and followed two of them.

Why: the workflow relays the user's last message to every agent. Each
prompt should say which instruction applies to it. Separate clones keep
later history out of an experiment. Product feedback for the first.

## What worked

- **Running the change three times in worktrees, from the commit before
  the build**, gave a fair base: the same change file, the same
  decisions, its own ports per stack.
- **Builders read the bundled Next.js docs** and made no version mistakes.
- **The Drizzle templates held in all three builds**: migrations at
  startup, the schema test, named migrations.
- **Try runs found what reviews did not**: the double tap (Fastify), the
  form one save behind (Next.js), the map pick on a phone, the grey map in
  production.
- **Ending the Lage, dead spots and server outages** worked in all three
  try runs.

## What this suggests

Not yet agreed. For discussion.

- **Stay with Next.js**, since the stacks came out close and switching
  costs the templates, `deployment-setup` and the developer's habits. Add
  a smoke test of every page per role on a production build, a Mantine
  theme with fixed defaults, and a rule that every Server Action call
  shows its failure (2, 3).
- **`design-change` asks about the domain traps** as kinds of risk:
  concurrent edits, what "connected" means, repeated actions that cannot
  be undone, reports that arrive late or out of order, writes after
  something has ended (3).
- **`review-change` covers the client side**: add the missed kinds to its
  `## Look out for`, and let it split a large review by area, with one
  fresh reviewer per area, as `/code-review max` does (4).
- **`review-change` reports every confirmed bug, not about five.** The
  cap on small things should not drop confirmed bugs (4).
- **A fix that changes a rule goes to the developer as a decision**,
  not as the next patch (5).

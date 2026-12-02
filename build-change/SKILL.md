---
name: build-change
description: Build a change from its change file, then check it with a fresh-context review and a user stand-in, fix what they find, and report to the developer only what needs them. Started by the developer in a fresh session once the change is designed.
disable-model-invocation: true
---

# Build a change

The developer's attention is the scarce resource. Build the change, then find what is wrong with it and fix it before they look. Show them only what needs them.

## 1. Read what was agreed

The change file is in `changes/`: the one the developer names, or the only one there. Read it, the mock-ups it links, and what it lists under Later. The Domain, the Journeys and the decisions under `## Decisions that matter` were settled with the developer. Build them as written, in the Domain's words, with the tests and the structure the decisions name.

If the project has docs/product.md, read it. Use its words, in the code and on the screen. A new word the user sees that neither docs/product.md nor the change file's Domain has is one to check with the developer.

If the project has docs/architecture.md, read it too. Build towards it, in its words, and keep to its rules. Where the change should depart from it, ask the developer before you build it: either the build changes, or the architecture does.

Build on the branch the change file was committed on.

**First, put what lasts in place.** Make docs/architecture.md and `docs/adr/` match each `### Lasting` in the change file, word for word: replace each section of docs/architecture.md it gives, add each ADR, and delete each ADR it replaces. Give each new ADR the next free number, in its file name and in the change file. Commit this on its own. The developer agreed to that text, so don't reword it. Where you can't build it as written, ask the developer.

## 2. Build

Build the smallest thing that does the job, in the domain's words, with the project's checks green.

If the project has journey tests, add, change or delete the test of each journey under the change file's `## Journeys`. Run all journey tests once the build is done, and again after the fixes in step 4. They are slow, so don't run them on every check.

## 3. Review and try it

Run both. Each runs in a fresh context, and they find different things: one reads the code, the other uses the software.

- **`/review-change`** on the change's branch against the default branch. Give it the change file as what the code is meant to do.
- **`/try-change`** on the change. Give it the change file. If you know how to start the software and the project's files don't say, give it that too. Don't give it your view of the change: it is there to see what a user sees.

## 4. Fix

Fix what they found, except what they marked "for the developer". Run the project's checks. Commit the fixes.

Then run `/review-change` and `/try-change` once more, as in step 3, and fix what they find. Don't run them a third time: what is still wrong goes into the report as still open.

## 5. Report

Tell the developer the change is ready to try, and show them only:

- **what needs their decision**: what the review and the user stand-in marked "for the developer" and is hard to undo, each with what it would cost to undo and what you recommend. Decide the cheap ones yourself;
- **what you decided alone**: each decision that is hard to undo and not under `## Decisions that matter`. Say what you built.
- **what is still open**: what you could not fix, and what nobody could try, such as a part the user stand-in could not reach.

Not what you fixed, and not what went well: the developer reads every line, and a problem that is fixed needs nothing from them. If there is nothing to show, say the change is ready to try, in one line.

**Question what the developer says, at any step.** It may not be thought through. When something they say adds complexity or makes the task harder than it needs to be, say so, name the simpler way, and ask whether they meant it. Ask once; then the developer decides.

Add what the developer settles to `## Decisions that matter` in the change file, with what holds it: the code, a test, structure, or an ADR for what the code cannot show. Build the test, the structure or the ADR, and commit.

When the code changes after the report, from the developer's answers or their feedback, run `/review-change` and `/try-change` once more on what changed since their last round. Fix what they find, and report as in step 5.

Then the developer tries the change. If it does not solve their problem, or they doubt the domain, such as what a word means or why an object exists, go back to `/plan-change` with what they found, before any code changes: don't rebuild after one answer. If it solves their problem, they start `/accept-change`.

## Look out for

A start, not the limit.

- **A fixed bug that broke something under `## Decisions that matter`.** Show it in the report in one line, although it is fixed: the developer will want to try that part themselves.
- **A cheap question that needs the developer's knowledge of the domain.** Ask it, and say that it is cheap.
- **A change too large for one reviewer to read closely**, such as the first part of a new system. Run one `/review-change` per area at the same time, such as the server's domain logic, its HTTP layer and the client. Tell each which area is its own, and to read the others only where they meet it.

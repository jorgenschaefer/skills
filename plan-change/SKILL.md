---
name: plan-change
description: Plan a change with the developer before anything is built - the real problem and the approach, the domain and the journeys, the architecture behind the screen and the UI on it, where each is costly to change - until the change file holds all of it and the developer agreed to every section. Each part is settled its own way, one at a time, with a fresh review and a stop after each. The first step of every change. Use when the developer brings an idea, a wish, a problem or a small fix; when they doubt the domain of a change, also after it was built; to rethink the architecture as a whole; and on "let's think this through", "what are the options", "I have an idea", "question every assumption", "what is the domain model here", "ask me one by one", "what needs deciding here", "design the architecture".
---

# Plan a change

The goal is a change file that the builder can build from without guessing, and that the developer agreed to, section by section. The developer's attention is the scarce resource. Spend it on what only they know and on decisions that would be hard to undo, and nowhere else.

What to plan: $ARGUMENTS

## The parts

The change file has four parts. Each is filled in its own way, because someone different knows the answers. When you reach a part, read its file beside this one and follow it.

| Part | Sections | Who knows the answers | How | File |
|---|---|---|---|---|
| The problem | Problem, Approach, Findings, Later | nobody yet | brainstorm, and offer several approaches | `PROBLEM.md` |
| The domain | Domain, Journeys | the developer | draw the facts out, one question at a time | `DOMAIN.md` |
| The architecture | Architecture, Decisions that matter | you know the options, the developer decides by cost | options with what each costs to undo, in iSAQB order | `ARCHITECTURE.md` |
| The UI | UI, Decisions that matter | you know the options, the developer decides by what they see | clickable mock-ups in the real page | `UI.md` |

The format of the change file is in `CHANGE_FORMAT.md`.

Two rules hold for every part:

- **A section is done when the developer has confirmed it, not when it is written.** A finding about content from a review is always put to the developer as a question, never written in as settled.
- **One part at a time, in this order.** The domain rests on the approach, the architecture on the domain, and the UI on all of them. When a later part shows that an earlier one is wrong, go back to it, say so, and end it again: review, stop, commit.

Match the depth to the request. In a clear, small change each part is a line or a few.

## Where to start

Read docs/product.md, docs/architecture.md and `docs/adr/`, if the project has them, and the code the request touches. Use their words.

If you are on the default branch, start with the problem. Create a branch from the default branch, named after the change file's slug, before you write the change file.

If you are on another branch, look in `changes/` for a change file. If there is one and the request is about that change, continue in it: at the part the request is about, or else at the first part that is not committed yet. Text of a part that is written but not committed is a draft: start the part from it, and confirm it at the stop. If there is none, or the request is about something else, ask the developer whether it belongs on this branch, or on the backlog. Never write a second change file on a branch.

## Each part ends the same way

1. **Write** the part's sections into the change file, and, in the architecture and UI parts, what lasts into docs/architecture.md and `docs/adr/`.
2. **Have them reviewed in a fresh context**: start a subagent with the text of the part's review file as its prompt: `PROBLEM_REVIEW.md`, `DOMAIN_REVIEW.md`, `ARCHITECTURE_REVIEW.md` or `UI_REVIEW.md`. Give it the path of the change file, the path of this skill's directory, where the files it names are, and the path of each file outside `changes/` that the part changed, such as docs/architecture.md or a new ADR. Don't give it this conversation or your view of the change: it is there to see what a reader sees. Fix what is only form yourself. Keep each finding about content for the stop.
3. **Stop.** Tell the developer what the part settled, as a claim they can object to: the part's file says what goes into it. Then put each finding of the review to them, with what you recommend. Write what they correct where it belongs: the change file, docs/architecture.md or the ADR.
4. **Commit** the change file, the mock-ups, and docs/architecture.md and `docs/adr/` if the part changed them, on the change's branch, once the developer confirms. So the branch holds only confirmed parts, and a later session knows where to continue. Then go on to the next part.

**Question what the developer says, in every part.** It may not be thought through. When something they say adds complexity or makes the task harder than it needs to be, say so, name the simpler way, and ask whether they meant it. Ask once; then the developer decides.

## When the UI is confirmed

Tell the developer what to set up first, if anything, and to start the build in a fresh session with `/build-change`. Don't start it here: the builder works from what is in the repository, not from this conversation.

## Look out for

A start, not the limit.

- **Coming back after a build**, because the try did not solve the developer's problem or they doubt a word or an object. Read the code as built, and take up the part their doubt is about, before any code changes. Don't rebuild after one answer. A later part is settled again only where what it settled changes. Otherwise its stop is one line, such as "Architecture: unchanged."
- **A backlog item.** Its body is what someone found, sometimes with a fix they had in mind. It is a request, not an agreed approach: start with the problem, and look for the simplest approach, such as changing one value.

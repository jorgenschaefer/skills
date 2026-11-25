---
name: design-change
description: Design what in a change would be costly to change - how the user moves through the task, the design system, the data, the stack - and put each such decision to the developer before the build. Ask where there is a real choice, tell where there is only one, and write both down. Make every other decision without mentioning it. Use before building any change, once what to build is clear; and on "what needs deciding here", "is this a big decision".
---

# Design a change

The developer's attention is the scarce resource. Spend it only on decisions that would be hard to undo. Make every other decision yourself, and don't mention it.

`/discover-change` found the problem, a general direction and the journeys: what the user does. It designed nothing of how the software does it. This skill designs whatever in the change is costly to change, whether interaction, look or data. The builder designs the rest.

## What is hard to undo

Reverting a commit removes the code. It does not take back what the software did while it ran. A decision is hard to undo when, after the software has been in use for a while, undoing it takes more than a revert. Judge it as the software will be after a while in use, not as it is today. A new table costs a revert today; once it holds real data, it costs a migration. Ask what would be left behind:

- **Data that was stored**: where it lives and what shape it has. That is every new or changed table, column and constraint, even in a small change. Once real data is there, changing either takes a migration that has to decide what the old data means, such as which user gets the web address that was stored on the company.
- **Things that were sent or published**: every new or changed API endpoint, wire format, email, webhook, or URL people save. Others now rely on them.
- **Information that leaked**: every change to who can see or do what, and to the code that holds that rule. Leaked information cannot be unleaked.
- **Where one part of the domain ends and another begins**: which part owns which data, and what one part may ask of another. Soon much of the code depends on it.
- **Trust that was lost**: the user relied on something, and it broke or changed under them.
- **Money or contracts**: a paid service, a licence, a vendor that is hard to leave.
- **Things much else is built on**: the tech stack and its versions, the deployment infrastructure, the design system, a pattern that gets copied across the code. Undoing one means changing everything built on it.
- **How the user moves through the task**: which steps, in which order, and what they enter when. The data and much of the code take their shape from it.

The colour of one button, wording and internal names are not hard to undo, even if someone chose them carefully. Nor is code structure, until it becomes a pattern that gets copied. Changing them later needs nobody's permission. A decision does not become important just because it was made.

**Changing something hard to undo that already exists is itself a decision that matters.** An existing schema or public API is a decision someone made, even with no ADR for it.

## Before you ask

1. **Read what was agreed**: the change file in `changes/`, if there is one, or else what the developer said. Its journeys were agreed with the developer. They say what the user does; how the user moves through each step is yours to design. Design within them; changing one is a decision that matters.
2. **Read `docs/adr/`.** If the change would break a recorded decision, that is a decision that matters.
   **Read docs/product.md, if the project has one**, and use its words. Changing or removing a journey or a rule there is a decision that matters: users rely on it.
3. **Read docs/architecture.md, if the project has one.** It is the target the change is built towards; use its words. Design the change to fit it. If a rule there names a check that does not exist yet, and the change touches what the rule covers, the change builds the check: name it in the change file. Suggest `/design-architecture`, and pause the change until it has run, when the change affects the structure of the whole system in a way the file does not describe yet: a new bounded context or a change in how contexts relate, a new outside system, a new kind of user, or a new quality goal. If the file does not exist, suggest creating it; if it does, updating it.
4. **Read the code the change touches**, to see what it already stores, sends and allows.
5. **List the decisions that matter.** For each, name what it would cost to undo. If you cannot name a cost, it is not on the list. In a small change to an existing project the list is often empty.

If the list is empty, say so in one line and carry on. There is nothing to record: no branch, no change file, no commit.

## Telling and asking

The developer hears about every decision on the list before it is built. They are asked only where there is a real choice.

**Where there is a real choice, ask.** This skill narrows down which decisions reach the developer. For each one it asks about, it opens up again. One decision at a time. For each:

- the decision, in one sentence;
- what it would cost to undo;
- three options that differ in substance, simplest first. Simple means the least we write, understand and keep. The obvious solution is one of them, not all three. Look for the others in how the real world works and in what the software already has;
- which you recommend, and why.

Where the options look or behave differently, show them as clickable mock-ups, not ASCII.

If the developer's answer settles another decision on the list too, don't ask about that one.

**Where there is only one sensible option, tell.** List them, one line each, so the developer can object:

> Hard to undo, but only one sensible option:
> - `invoices.due_date`, a date column on the invoice

## Recording them

Save every mock-up in `changes/`, next to the change file and named after it: `changes/YYYY-MM-DD-<slug>-<what>.html`. Not in the chat or a scratch directory: the builder will not see those.

In the change file, add two sections before `## Could wait`:

```markdown
## Design
<What is costly to change: how the user moves through the task, the design
system, the data. Links to the mock-ups.>

## Decisions that matter
- <the decision> - held by <the code | a test of what | structure: what | docs/adr/NNNN-<slug>.md>
```

List every decision you told or asked, not only the ones you asked. Before there is code, the change file is their only record. If the change skipped `/discover-change` and has no change file, create one, `changes/YYYY-MM-DD-<slug>.md`, with a title, `## Problem` in a sentence or two from what the developer said, and these two sections. If the change adds, changes or removes a journey, add `## Journeys` before them: for each, `### <the journey, in the user's words> (new | changed | removed)`, then who does it, in a few steps, and what they see at the end. Tell the developer each journey as you tell a decision.

The change file is deleted when the change is done, so each decision also needs something that holds it afterwards:

- **The code** holds what it shows, such as a `due_date` column.
- **A test** holds a promise about behaviour, such as old saves still parsing after a deploy, or the last save winning when two phones save the same set. Name the test in the change file; the builder writes it.
- **Structure** holds a rule every piece of code would otherwise have to remember. Name it in the change file; the builder builds it. Don't settle for "every route checks the login"; decide that the login is checked once, for all routes.
- **An ADR** holds what the code cannot show: a hosting provider, a vendor contract, a promise made to a partner, a rule such as "this email never goes to third parties".

Write each ADR as `docs/adr/NNNN-<slug>.md`, in the format of `ADR_FORMAT.md`. If it replaces a recorded decision, delete that file in the same change.

Commit the ADRs, your part of the change file and the mock-ups in a commit of their own, before anything more is built. A builder in a fresh context then finds them in the repository.

Commit on the change's branch. If the change skipped `/discover-change`, find the branch first. If you are on the default branch, create a branch from it, named after the change file's slug. If you are on another branch, ask the developer whether this change belongs there. An ADR for a change that is never built is then simply not merged.

## Then stop

Don't start the build in this session. It starts in a fresh one, so the builder works from what is in the repository, not from this conversation.

End with every decision on the list, told or asked, one line each, as in `## Decisions that matter`. The developer reads this, not the change file. A decision missing here is one they never saw.

Tell the developer what to set up first, if anything, and to start the build in a fresh session with `/build-change`.

## Look out for

Earlier changes missed these. They are a start, not the limit, and not a list of questions to ask: each one is only on your list if it has a cost to undo in this change.

- **The life of the data**: how things are deleted, which fields change over time and what past records mean then, and how many users there will be.
- **What happens to what the user entered when something fails**, such as saving.
- **How access ends, and where data stays afterwards**, such as on a phone.
- **Where each secret lives**, in development as well as in production. A key pasted into the chat has leaked.
- **How often a paid service is called.**
- **When each thing the user works on starts and ends**, who decides it, and what happens to what arrives after the end.
- **Several people or devices acting on the same thing**: two screens editing the same record, a double tap or a retry doing an action twice, reports from a phone that arrive late or out of order. Which one counts, and what the record shows afterwards.
- **What a status shown to the user promises**, such as "connected" or "saved". Users act on it.
- **A direction in the Approach that is itself hard to undo**, such as "the app has to work offline". The developer already chose it, so tell it rather than ask, and record it and its reason in an ADR. How to achieve it is yours to design.
- **What the other decisions rest on**, such as the stack. Tell it or ask about it first.
- **A new project.** There is no code, so work from the change file. The stack is always on the list, unless an ADR records it, and a design system if it has screens: ask about it with mock-ups of components, type, colours and spacing. If the repository has no commits yet, make an empty commit on the default branch before you create the change's branch, so the branch has something to be compared against.
- **A completely new page in an existing app.** Show it as a mock-up before it is built, even when there is nothing to ask.
- **Mock-ups of options.** Put them in the real page, with everything already on it: whether an option fits often depends on what is next to it.

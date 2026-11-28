---
name: design-change
description: Design the software for a change - what in it would be costly to change, and the architecture it is built towards, using iSAQB CPSA-F methods and domain-driven design - and put each such decision to the developer before the build. Ask where there is a real choice, tell where there is only one, and write both down; make every other decision without mentioning it. Grows docs/architecture.md change by change. Use after /discover-domain, once the domain is settled; to rethink the architecture as a whole; and on "what needs deciding here", "is this a big decision", "design the architecture".
---

# Design a change

The developer's attention is the scarce resource. Spend it only on decisions that would be hard to undo. Make every other decision yourself, and don't mention it.

`/discover-change` found the problem and the direction. `/discover-domain` settled the domain with the developer: the objects, the actions, who may see and do what, and the journeys. This skill designs the software for it: whatever is costly to change, whether architecture, interaction, look or data. Here you know the options, and the developer decides by cost. The builder designs the rest.

## What is hard to undo

Reverting a commit removes the code. It does not take back what the software did while it ran. A decision is hard to undo when, after the software has been in use for a while, undoing it takes more than a revert. Judge it as the software will be after a while in use, not as it is today. A new table costs a revert today; once it holds real data, it costs a migration. Ask what would be left behind:

- **Data that was stored**: where it lives and what shape it has. That is every new or changed table, column and constraint, even in a small change. Once real data is there, changing either takes a migration that has to decide what the old data means, such as which user gets the web address that was stored on the company.
- **Things that were sent or published**: every new or changed API endpoint, wire format, email, webhook, or URL people save. Others now rely on them.
- **Information that leaked**: every change to who can see or do what, and to the code that holds that rule. Leaked information cannot be unleaked.
- **How the building blocks depend on each other**: which part owns which data, and what one part may ask of another. Soon much of the code depends on it.
- **Trust that was lost**: the user relied on something, and it broke or changed under them.
- **Money or contracts**: a paid service, a licence, a vendor that is hard to leave.
- **Things much else is built on**: the tech stack and its versions, the deployment infrastructure, the design system, a pattern that gets copied across the code. Undoing one means changing everything built on it.
- **How the user moves through the task**: which steps, in which order, and what they enter when. The data and much of the code take their shape from it.

The colour of one button, wording and internal names are not hard to undo, even if someone chose them carefully. Nor is code structure, until it becomes a pattern that gets copied. Changing them later needs nobody's permission. A decision does not become important just because it was made.

**Changing something hard to undo that already exists is itself a decision that matters.** An existing schema or public API is a decision someone made, even with no ADR for it.

## Before you ask

1. **Read what was agreed**: the change file in `changes/`. Its Problem, Approach, This, not that, Domain and Journeys were agreed with the developer. Design within them. The journeys say which actions the user takes; how they move through each step is yours to design.
2. **Read `docs/adr/`.** If the change would break a recorded decision, that is a decision that matters.
3. **Read docs/product.md, if the project has one**, and use its words. Changing or removing a journey or a rule there is a decision that matters: users rely on it.
4. **Read docs/architecture.md, if the project has one.** It is the target the change is built towards; use its words. If a rule there names a check that does not exist yet, and the change touches what the rule covers, the change builds the check: name it in the change file.
5. **Read the code the change touches**, to see what it already stores, sends and allows.
6. **List the decisions that matter**, with the architecture questions below. For each, name what it would cost to undo. If you cannot name a cost, it is not on the list. In a small change to an existing project the list is often empty.

If the list is empty, the stop is one line, and the change file says so in a line.

## The architecture

The architecture is the target each change is built towards, in docs/architecture.md. It grows change by change: each change adds the decisions that still hold after it. Go through the questions in the order iSAQB teaches, because each rests on the ones before it, and visit each one the change touches:

1. **Quality goals and constraints.** The three to five quality goals that matter most, ranked, each with a scenario that makes it concrete. The change file's findings about qualities, such as "on a phone in the gym, not at a desk", are where they come from. Constraints the team cannot change, such as the law, the budget or systems that must be used. They come from the same findings, and from the constraints in docs/architecture.md.
2. **Context.** Who uses the system and which outside systems it talks to. What crosses the system's boundary, in both directions.
3. **Solution strategy.** The few basic choices the rest rests on, such as the stack and the architecture style, each with the quality goal it serves.
4. **Building blocks and their interfaces.** The bounded contexts of the domain are the top-level building blocks. Which may depend on which, and what each offers the others.
5. **Runtime.** How the building blocks work together in the few scenarios that matter most, such as the ones behind the quality goals.
6. **Deployment.** What runs where.
7. **Concepts across the system**, such as security, persistence, error handling and how parts talk to each other.

The first change of a new system touches all of them. A later change usually touches the building blocks and the concepts. Go back to an earlier question when a later one shows it was wrong. Design only what this change needs, and what would be costly to change later. Leave the rest open.

**The domain hands over to the design** in three ways. A bounded context becomes a building block, or a new one changes the building blocks. Who may see and do what becomes a security concept, held once in structure. The journeys become the interaction: which screens, and what the user enters when. When the domain is costly to build as settled, put that to the developer in the domain's words, not in tables.

**A rule written in a file is a convention, and conventions break.** For each rule the architecture sets, such as "the planning context does not read the billing context's data", name what holds it: a check that fails the build, by default, or the reviewer, only where no check can hold it. A check that does not exist yet is built by the first change that touches what the rule covers.

Talk German when the developer does. Use the German iSAQB terms where those are the usual ones, such as Qualitätsziele, Kontextabgrenzung and Bausteinsicht.

## Telling and asking

The developer hears about every decision on the list before it is built. They are asked only where there is a real choice.

**Where there is a real choice, ask.** Few decisions reach the developer, but think wide again about each one that does. Ask about one decision at a time, with:

- the decision, in one sentence;
- what it would cost to undo;
- three options that differ in substance, simplest first. Simple means the least we write, understand and keep. The obvious solution is one of them, not all three. Look for the others in how the real world works and in what the software already has. Say what differs for the developer and the users, not only in technology, and what each option costs: which quality goal it serves and which it hurts, and how hard it is to undo, where the options differ there;
- which you recommend, and why.

Where the options look or behave differently, show them as clickable mock-ups, not ASCII.

Don't ask about a decision the developer's answers have already made. But when you only worked a decision out from earlier answers, still put it to the developer: they may know more.

**Question what the developer says, at any step.** It may not be thought through. When something they say adds complexity or makes the task harder than it needs to be, say so, name the simpler way, and ask whether they meant it. Ask once; then the developer decides.

**Where there is only one sensible option, tell.** List them, one line each, so the developer can object. When a constraint is what leaves only one option, name it in the line:

> Hard to undo, but only one sensible option:
> - `invoices.due_date`, a date column on the invoice
> - shifts come from the rota system, not a list of our own: you said it must be used

## Recording them

Write each decision where it still holds, as soon as the developer makes it, so a session that ends early loses nothing:

- **Still holds after this change**: docs/architecture.md, in the format of `ARCHITECTURE_FORMAT.md`, or an ADR for a choice between real options, such as the stack or a vendor. Write each ADR as `docs/adr/NNNN-<slug>.md`, in the format of `ADR_FORMAT.md`. If it replaces a recorded decision, delete that file in the same change.
- **Only for this change**: the change file's Design and Decisions that matter, in the format of `CHANGE_FORMAT.md`, and the mock-ups. Save each mock-up in `changes/`, next to the change file and named after it: `changes/YYYY-MM-DD-<slug>-<what>.html`. Not in the chat or a scratch directory: the builder will not see those.

List every decision you told or asked under Decisions that matter, not only the ones you asked, and those that went into the architecture too. Before there is code, the change file is their only record of this change.

The change file is deleted when the change is done, so each decision also needs something that holds it afterwards:

- **The code** holds what it shows, such as a `due_date` column.
- **A test** holds a promise about behaviour, such as old saves still parsing after a deploy, or the last save winning when two phones save the same set. Name the test in the change file; the builder writes it.
- **Structure** holds a rule every piece of code would otherwise have to remember. Name it in the change file; the builder builds it. Don't settle for "every route checks the login"; decide that the login is checked once, for all routes.
- **An ADR** holds what the code cannot show: a hosting provider, a vendor contract, a promise made to a partner, a rule such as "this email never goes to third parties".

When a decision here changes something the change file says, such as its Domain or Journeys, update the change file yourself and tell the developer.

## Review it

Have it reviewed in a fresh context: start a subagent with the text of `REVIEW.md` as its prompt. Give it the path of the change file, and say whether docs/architecture.md changed. Don't give it this conversation or your view of the design: it is there to see what a reader sees. Fix what is only form yourself. Keep each finding about content for the stop.

Commit docs/architecture.md, the ADRs, your part of the change file and the mock-ups in a commit of their own, on the change's branch, before anything more is built. A builder in a fresh context then finds them in the repository. An ADR for a change that is never built is then simply not merged.

## Then stop

End with every decision on the list, told or asked, one line each, as in Decisions that matter. Say which went into the architecture. The developer reads this, not the change file. A decision missing here is one they never saw. When the list is empty, one line: "Design: nothing hard to undo." Then put each finding of the review to them, with what you recommend.

When the developer confirms, tell them what to set up first, if anything, and to start the build in a fresh session with `/build-change`. Don't start it here: the builder works from what is in the repository, not from this conversation.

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
- **A "later" in docs/architecture.md.** Write only what shapes a decision now, and name that decision. A plain todo goes to the backlog.
- **A new project.** There is no code. The stack is always on the list, unless an ADR records it, and a design system if it has screens: ask about it with mock-ups of components, type, colours and spacing. If the repository has no commits yet, make an empty commit on the default branch before you create the change's branch, so the branch has something to be compared against.
- **A new system that will grow**: the first change is a long session. Design the target for the later goals in the Approach and for what the Domain lists as Later, not only for the first part.
- **Rethinking the architecture without a change**, when the developer asks. Ask what brought them here: which change or insight does not fit the file? Start at the question it touches. There is no change file: commit docs/architecture.md and the ADRs on a branch of their own, and the review gets only the architecture.
- **A completely new page in an existing app.** Show it as a mock-up before it is built, even when there is nothing to ask.
- **Mock-ups of options.** Put them in the real page, with everything already on it: whether an option fits often depends on what is next to it.

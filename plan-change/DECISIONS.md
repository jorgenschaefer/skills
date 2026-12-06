# Decisions in the architecture and UI parts

Both parts design the software, and both work the same way: you know the options, and the developer decides by what each would cost to undo. Spend the developer's attention only on decisions that would be hard to undo. Make every other decision yourself, and don't mention it.

Talk German when the developer does. Use the German iSAQB terms where those are the usual ones, such as Qualitätsziele, Kontextabgrenzung and Bausteinsicht.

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

## Telling and asking

The developer hears about every decision on the list before it is built. They are asked only where there is a real choice.

**Where there is a real choice, ask.** Few decisions reach the developer, but think wide again about each one that does. Ask about one decision at a time, with:

- the decision, in one sentence;
- what it would cost to undo;
- three options that differ in substance. The first is the simplest option that solves the problem, even if you would not pick it. Call it the simplest. Simple means the least we write, understand and keep. The obvious solution is one of them, not all three. Look for the others in how the real world works and in what the software already has;
- for each option, what differs for the developer and the users, not only in the technology, and which quality goal it serves or hurts. Name its cost to undo where that differs between the options;
- which you recommend. Recommend the simplest. If you recommend another, say what the simplest lacks that this change needs.

Where the options look or behave differently, show them as clickable mock-ups, not ASCII.

Don't ask about a decision the developer's answers have already made. But when you only worked a decision out from earlier answers, still put it to the developer: they may know more.

**Where there is only one sensible option, tell.** List them, one line each, so the developer can object. When a constraint is what leaves only one option, name it in the line:

> Hard to undo, but only one sensible option:
> - `invoices.due_date`, a date column on the invoice
> - shifts come from the rota system, not a list of our own: you said it must be used

## Recording them

Write each decision where it still holds, as soon as the developer makes it, so a session that ends early loses nothing. Commit it with the change file after the stop, once the developer confirms.

- **Still holds after this change**: docs/architecture.md, in the format of `ARCHITECTURE_FORMAT.md`, or an ADR for a choice between real options, such as the stack, a vendor or the design system. Write each ADR as `docs/adr/NNNN-<slug>.md`, in the format of `ADR_FORMAT.md`. If it replaces a recorded decision, delete that file in the same change.
- **Only for this change**: the part's own section of the change file, Architecture or UI, and Decisions that matter, in the format of `CHANGE_FORMAT.md`, and the mock-ups. Save each mock-up in `changes/`, next to the change file and named after it: `changes/YYYY-MM-DD-<slug>-<what>.html`. Not in the chat or a scratch directory: the builder will not see those.

Under Decisions that matter, list every decision you told or asked, including those that went into docs/architecture.md or an ADR.

The change file is deleted when the change is done, so each decision also needs something that holds it afterwards:

- **The code** holds what it shows, such as a `due_date` column.
- **A test** holds a promise about behaviour, such as old saves still parsing after a deploy, or the last save winning when two phones save the same set. Name the test in the change file; the builder writes it.
- **Structure** holds a rule every piece of code would otherwise have to remember. Name it in the change file; the builder builds it. Don't settle for "every route checks the login"; decide that the login is checked once, for all routes.
- **An ADR** holds what the code cannot show: a hosting provider, a vendor contract, a promise made to a partner, a rule such as "this email never goes to third parties".
- **docs/architecture.md** holds a rule about the structure that no check can hold. `/review-change` checks the code against it.

## Look out for

Earlier changes missed these. They are a start, not the limit, and not a list of questions to ask: each one is only on your list if it has a cost to undo in this change.

- **When each thing the user works on starts and ends**, who decides it, and what happens to what arrives after the end. It shapes the data as much as the screens.

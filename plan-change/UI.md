# The UI

The domain part settled the journeys: who does each task, the actions they take in order, and what they see at the end. The architecture part designed what is behind the screen. This part designs what the user sees and does, where it is costly to change: how the user moves through each task, which pages there are and what they enter when, and the design system. The builder designs the rest, such as the order of two fields or the colour of one button.

Read `DECISIONS.md` beside this file first. It says what is hard to undo, how to ask and tell, and how to record each decision.

A change with no screens, or one that changes none, needs one line.

## Before you ask

1. **Read the change file**: its Journeys above all, and the Architecture, which says what the screens can rely on.
2. **Read docs/product.md, if the project has one.** Changing or removing a journey there is a decision that matters: users rely on it.
3. **Look at the screens the change touches**, and those that already do something like it, in the running software if you can. Look at the design system the project uses.
4. **List the decisions that matter.** For each, name what it would cost to undo. If you cannot name a cost, it is not on the list.

## What to design

- **How the user moves through each journey**: which steps, in which order, what they enter when, and where they start and end. Walk each journey of the change file through it, with the Problem's real instance.
- **Pages**: which there are, and what is on each. Reuse a screen that already does something like it before you design a new one.
- **The design system**: components, type, colours and spacing. In an existing app, use the one it has.

Show options as clickable mock-ups, not ASCII, and put them in the real page, with everything already on it: whether an option fits often depends on what is next to it.

When the UI needs something the architecture did not design, such as a draft that is stored, go back to the architecture part and say so.

## Write it down

Write the UI and add to Decisions that matter, as `DECISIONS.md` says. Link each mock-up from the UI section.

## The stop

End with every decision on the list, told or asked, one line each, and the mock-ups to open. When the list is empty, one line: "UI: no screen changes."

## Look out for

Earlier changes missed these. They are a start, not the limit, and not a list of questions to ask: each one is only on your list if it has a cost to undo in this change.

- **When each thing the user works on starts and ends**, who decides it, and what happens to what arrives after the end.
- **What a status shown to the user promises**, such as "connected" or "saved". Users act on it.
- **A new project.** A design system is always on the list if it has screens: ask about it with mock-ups of components, type, colours and spacing.
- **A completely new page in an existing app.** Show it as a mock-up before it is built, even when there is nothing to ask.

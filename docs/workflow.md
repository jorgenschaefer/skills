# Making a change

How a developer changes something in a project with these skills, whether the
project already has code or is new. It serves the ideas in
`docs/manifesto.md`. Changes too large for one session are not covered yet.

The developer is involved at four points: saying what they want, what the
domain is, the decisions that matter, and looking at the result. Everything
else is the agent's.

## The steps

1. **Say what you want**, in plain words.
2. **Plan** (`plan-change` skill). Fill in the change file with the
   developer, one part at a time, each in its own way:
   - **The problem.** Find the real problem behind the request. Propose
     at least three rough approaches, the simplest first, and agree on
     one. Write down what was found, each as "this, not that", such as
     "Orte are global, not per Lage" or "on a phone outdoors, not at a
     desk".
   - **The domain.** Settle what the change adds to the domain or changes
     in it: the objects, the actions on them, who may see and do what, the
     bounded context each belongs to, and the words. Then the journeys, as
     the actions a user takes in order. One question at a time, each about
     one fact of the real world, with a concrete case from the project and
     a suggestion. After each answer, say back what is now settled.
   - **The architecture.** Design what is behind the screen and costly to
     change: the data, what is sent to other systems, how access is held,
     the building blocks, and the architecture they are built towards.
     Ask the developer where there is a real choice, with options and a
     recommendation. Where there is only one sensible option, tell them in
     one line. Make every other decision without mentioning it. What still
     holds after the change, for `docs/architecture.md` and `docs/adr/`,
     is written out in the change file too.
   - **The UI.** Design what the user sees and does, where it is costly to
     change: how they move through each journey, the pages, the design
     system. Options are clickable mock-ups in the real page.

   Creates a branch for the change from the default branch, or asks
   whether the change belongs on the current one. Commits each part once
   the developer confirms it.
3. **Build** (`build-change` skill), started by the developer in a fresh
   session. First makes `docs/architecture.md` and `docs/adr/` match what
   the change file says will last, word for word. Then builds from the
   change file: the smallest thing that does the
   job, in the domain's words, with the tests the change file names and
   the project's checks green.

   Then two checks, each in a fresh context. A reviewer (`/review-change`)
   tries to find what is wrong with the diff, and lists the decisions made
   during the build that are hard to undo and not in the change file. A
   user stand-in (`/try-change`) uses the change on the running software
   as a real user would. The builder fixes what the two found, then runs
   both once more and fixes what they find then.

   The builder reports only what is hard to undo and what is still open.
   What the developer settles goes into the change file, with what holds
   it. Code that changes after the report gets one more review and try.
   Before trying the change, the developer can run `/human-review`:
   from the code alone, it shows what the change seems to do, what is hard
   to undo or surprising, and what to try. Then the developer tries the
   change. If it does not solve their problem, or they doubt the domain,
   back to step 2, at the part it is about, before any code changes.
4. **Accept** (`accept-change` skill), started by the developer once the
   change solves their problem. Reviews and tries the commits made after
   the build, such as fixes from feedback. Checks that each decision that
   matters is held by something that outlives the change file, and updates
   `docs/product.md` with the domain and the journeys. If the developer asks
   for a different behaviour here, it goes into the change file, and the
   build starts again in a fresh session. What comes later goes to the
   backlog, and the change file and its mock-ups are deleted and committed.
   The developer merges the branch. Merge without squashing: the change
   file and mock-ups are kept only in the branch's history.

## A review and a stop after every part

Each part of the plan, and the build, ends the same way. First, a
reviewer in a fresh context reads what was written and tries to find what
is wrong with it. It gets the files, not the conversation, so it sees what
the next part will see. Before the build, what was written is the
developer's decisions: the skill fixes what is only form, and brings each finding about content to the
stop, with what it recommends. In the build, the builder fixes what it
can, and brings only what needs the developer.

Then the stop. The skill says what the part settled in a line or a few,
and goes on to the next part only after the developer confirms. Every
change goes through all four parts, even a trivial one. For a trivial change,
each stop is a single line, such as "Domain: uses Einheit and its status as
they are. Adds no object, action or access rule."

Each stop states a claim the developer can object to, not a bare
"continue?". A bare question teaches them to click through, and "nothing
to settle here" is exactly the claim that went wrong in the Lagekarte run
(`docs/evidence/2026-11-28-eule-lagekarte.md`, observation 1).

The stops are worth more than the time they cost. If the problem was
summed up wrongly, going on without a stop runs two more parts on it.
Their output stays in the context, and the agent then adjusts its earlier
claims instead of starting over.

## How the plan is split

`plan-change` has one goal: a change file the builder can build from
without guessing, and that the developer agreed to, section by section.
A section is done when the developer has confirmed it, not when it is
written. The parts are split by who knows the answer, and each is filled
in its own way.

- **The problem part finds the problem and the direction.** What are we
  solving, and which way do we go? It is brainstorming: it opens up
  options and lets the developer think.
- **The domain part settles the domain: the developer knows the answer.**
  These are facts about the real world, and the agent draws them out.
  Nothing here is about software, so the developer can judge each answer
  quickly. The reviewers cannot: they check against the change file, and
  if the change file holds a wrong model, so does the code.
- **The architecture and UI parts design the software: the agent
  proposes, and the developer decides by cost.** The agent knows the
  options. The developer chooses where a choice is costly to undo. The
  builder designs the rest. The two are split by how the developer judges
  an option. Behind the screen, they judge it in words, by what it costs
  to undo. On the screen, they judge it by looking at it and clicking
  through it.

The domain hands over to the software in three ways:

- the bounded contexts become the building blocks;
- who may see and do what becomes a security concept, held once in
  structure;
- the journeys, as actions in order, become the interaction in the UI
  part: which screens, and what the user enters when.

When the architecture finds that the domain is costly to build as settled, it
goes back to the domain part, in the domain's words, not in tables. The
parts are settled in order, because each rests on the one before, but a
later part can always reopen an earlier one. When the UI needs something
the architecture did not design, such as a draft that is stored, it goes
back to the architecture part.

In both parts, the line runs between costly and cheap to change:

| | Costly to change: `plan-change` | Cheap to change: builder |
|---|---|---|
| **Interaction** | how the user moves through the task, what they enter when, when things start and end | the order of two fields |
| **Look** | the design system: components, type, colours, spacing | the colour of one button |
| **Data** | where it lives, what past records mean, deleting | an internal name |

A new app needs a design system, so the UI part asks about it, with real
alternatives the developer can see, not ASCII. In an existing app, a
completely new page is shown to the developer as a mock-up before it is
built, even when there is nothing to ask. So "tell" has two forms: a line of
text, or a picture.

## The architecture

A large system, built in many changes, needs a target that each change is
built towards. It is in `docs/architecture.md` in the project, with arc42
headings, and follows iSAQB CPSA-F methods and domain-driven design. It
serves maintainability, and the decisions that are hard to undo.

The architecture grows change by change. The architecture part writes each
decision that still holds after the change into the change file, as whole
sections for `docs/architecture.md` or as whole ADRs. `build-change` moves
them into place word for word before it builds anything. So every part of
the plan, the architecture included, goes through one file and one stop
per part, and the builder, the reviewer and the user stand-in then read the
architecture where it always is. The
architecture part goes through the
questions in the order iSAQB teaches, because each rests on the ones before
it, but visits only those the change touches. The first change of a new
system goes through all of them: quality goals, context, strategy and
stack, building blocks. A later change usually touches the building blocks
and the concepts. The architecture is never finished: it has what has been
decided so far, and what is still open. To rethink the architecture as a
whole, the developer starts a change whose problem is what no longer
fits.

The bounded contexts come from the domain: the domain part says which
context each object and action of a change belongs to. When something fits
no context, the design changes the architecture. A small app has one
context and says nothing about it.

When a change changes the architecture, the architecture part's reviewer looks above all for detail
that will go out of date as the code moves on, but also for gaps and
against what iSAQB CPSA-F teaches.

`build-change` builds towards the file, and `review-change` checks the code
against it. Its rules are held by checks that fail the build where possible.

## The product file

`docs/product.md` says what the software does today: who uses it, the
domain (the objects and actions in each bounded context, and who may see
and do what), the journeys, the domain's rules they rely on, and the
domain's words. Every project has one, small or large. Each agent arrives
knowing nothing about the project, and the change files are deleted, so
this is where what was learned about the domain stays. Every skill that
works on a change reads it. `accept-change` updates it from the change
file. Its format is in `accept-change/PRODUCT_FORMAT.md`.

## The change file

The change file holds what was agreed for one change, and is deleted when the
change is done. Its format, and which skill writes which section, are in
`plan-change/CHANGE_FORMAT.md`. What holds each decision after the
change file is gone is in `plan-change/DECISIONS.md`, under "Recording them".

There is no rule about test-driven development or coverage. In the first run
the bugs that mattered were the cases nobody had in mind, and such rules test
what someone has in mind.

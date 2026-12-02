# The architecture

The problem part found the problem and the direction. The domain part settled the domain with the developer: the objects, the actions, who may see and do what, and the journeys. This part designs what is behind the screen and costly to change: where the data lives and what shape it has, what is sent to other systems, how access is held, the building blocks, the stack and the deployment. What the user sees and does is for the UI part, after this one.

Read `DECISIONS.md` beside this file first. It says what is hard to undo, how to ask and tell, and how to record each decision.

## Before you ask

1. **Read what was agreed**: the change file in `changes/`. Its Problem, Approach, Findings, Domain and Journeys were agreed with the developer. Design within them.
2. **Read `docs/adr/`.** If the change would break a recorded decision, that is a decision that matters.
3. **Read docs/product.md, if the project has one**, and use its words. Changing or removing a rule there is a decision that matters: users rely on it.
4. **Read docs/architecture.md, if the project has one.** It is the target the change is built towards; use its words. If a rule there names a check that does not exist yet, and the change touches what the rule covers, the change builds the check: name it in the change file.
5. **Read the code the change touches**, to see what it already stores, sends and allows.
6. **List the decisions that matter**, with the questions below. For each, name what it would cost to undo. If you cannot name a cost, it is not on the list. In a small change to an existing project the list is often empty.

## The questions

The architecture is the target each change is built towards, in docs/architecture.md. It grows change by change: each change adds the decisions that still hold after it. Go through the questions in the order iSAQB teaches, because each rests on the ones before it, and visit each one the change touches:

1. **Quality goals and constraints.** The three to five quality goals that matter most, ranked, each with a scenario that makes it concrete. The change file's findings about qualities, such as "on a phone in the gym, not at a desk", are where they come from. Constraints the team cannot change, such as the law, the budget or systems that must be used. They come from the same findings, and from the constraints in docs/architecture.md.
2. **Context.** Who uses the system and which outside systems it talks to. What crosses the system's boundary, in both directions.
3. **Solution strategy.** The few basic choices the rest rests on, such as the stack and the architecture style, each with the quality goal it serves.
4. **Building blocks and their interfaces.** The bounded contexts of the domain are the top-level building blocks. Which may depend on which, and what each offers the others.
5. **Runtime.** How the building blocks work together in the few scenarios that matter most, such as the ones behind the quality goals.
6. **Deployment.** What runs where.
7. **Concepts across the system**, such as security, persistence, error handling and how parts talk to each other.

The first change of a new system touches all of them. A later change usually touches the building blocks and the concepts. Go back to an earlier question when a later one shows it was wrong. Design only what this change needs, and what would be costly to change later. Leave the rest open.

**The domain hands over** in two ways here. A bounded context becomes a building block, or a new one changes the building blocks. Who may see and do what becomes a security concept, held once in structure. When the domain is costly to build as settled, go back to the domain part, and put it to the developer in the domain's words, not in tables.

**A rule written in a file is a convention, and conventions break.** For each rule the architecture sets, such as "the planning context does not read the billing context's data", name what holds it: a check that fails the build, by default, or the reviewer, only where no check can hold it. A check that does not exist yet is built by the first change that touches what the rule covers.

## Write it down

Write the Architecture and add to Decisions that matter, as `DECISIONS.md` says. If there is nothing hard to undo, the Architecture says so in a line.

## The stop

End with every decision on the list, told or asked, one line each, as in Decisions that matter. Say which go into docs/architecture.md or an ADR. The developer reads this, not the change file. A decision missing here is one they never saw. When the list is empty, one line: "Architecture: nothing hard to undo."

## Look out for

Earlier changes missed these. They are a start, not the limit, and not a list of questions to ask: each one is only on your list if it has a cost to undo in this change.

- **The life of the data**: how things are deleted, which fields change over time and what past records mean then, and how many users there will be.
- **What happens to what the user entered when something fails**, such as saving.
- **How access ends, and where data stays afterwards**, such as on a phone.
- **Where each secret lives**, in development as well as in production. A key pasted into the chat has leaked.
- **How often a paid service is called.**
- **Several people or devices acting on the same thing**: two screens editing the same record, a double tap or a retry doing an action twice, reports from a phone that arrive late or out of order. Which one counts, and what the record shows afterwards.
- **A direction in the Approach that is itself hard to undo**, such as "the app has to work offline". The developer already chose it, so tell it rather than ask, and record it and its reason in an ADR. How to achieve it is yours to design.
- **A "later" in docs/architecture.md.** Write only what shapes a decision now, and name that decision. A plain todo goes to the backlog.
- **A new project.** There is no code. The stack is always on the list, unless an ADR records it.
- **A new system that will grow**: the first change is a long session. Design the target for what the change file lists under Later, not only for the first part.
- **Rethinking the architecture as a whole.** Start at the question that the Problem touches, and go on from there in order.

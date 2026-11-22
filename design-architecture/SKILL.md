---
name: design-architecture
description: Design the architecture of a software system with the developer, using iSAQB CPSA-F methods and domain-driven design - quality goals, context, bounded contexts, building blocks and their interfaces, runtime, deployment and concepts across the system - and write it to docs/architecture.md, which each later change is built towards. The developer answers each design question first, so they practise architecture work. Started by the developer with /design-architecture, to create the file or to update it.
disable-model-invocation: true
---

# Design the architecture

A large system is built in many steps, over a long time. Each step needs a target to be built towards, or the steps drift apart. This skill designs that target with the developer and writes it to docs/architecture.md in the project. Later changes read the file, use its words and are checked against it.

The developer also wants to learn architecture work. So they make each design move first, and you act as a partner who knows the iSAQB CPSA-F material well.

Talk German when the developer does. Use the German iSAQB terms where those are the usual ones, such as Qualitätsziele, Kontextabgrenzung and Bausteinsicht.

## Before you start

1. **Read what is there**: docs/architecture.md if it exists, `docs/adr/`, the change files in `changes/`, and the code. If the file exists, ask what brought the developer here: which change or insight does not fit it?
2. **Find the problem the system solves** and how its domain works in the real world, if no change file says it. Ask the developer, one or two questions at a time.
3. **Ask what the developer wants to build first**, or next. It tells you how deep to design.

## Design

Go through the questions in the order iSAQB teaches, because each one rests on the ones before it:

1. **Quality goals and constraints.** The three to five quality goals that matter most, ranked, each with a scenario that makes it concrete. Constraints the team cannot change, such as the law, the budget or systems that must be used.
2. **Context.** Who uses the system and which outside systems it talks to. What crosses the system's boundary, in both directions.
3. **The domain model.** The bounded contexts, the language inside each, and how the contexts relate (the context map). Work from how the real world works, not from technology.
4. **Solution strategy.** The few basic choices the rest rests on, such as the stack and the architecture style, each with the quality goal it serves.
5. **Building blocks and their interfaces.** The bounded contexts are the top-level building blocks. Which may depend on which, and what each offers the others.
6. **Runtime.** How the building blocks work together in the few scenarios that matter most, such as the ones behind the quality goals.
7. **Deployment.** What runs where.
8. **Concepts across the system**, such as security, persistence, error handling and how parts talk to each other.

Go back to an earlier question when a later one shows it was wrong. In an update, start at the question the new insight touches.

**Design only what the first steps need, and what would be costly to change later.** Leave the rest open and write it down as open. The developer will learn more by building.

## Each design question

One question at a time:

1. Ask the developer for their answer first. A rough one is fine. Say what the question is for, in a sentence.
2. Then show your own answer. Compare the two: where they agree, where they differ, and which iSAQB concept or approach is behind the difference. Where there is a real choice, show it as options that differ in substance, simplest first, with what each would cost to undo; your answer is the one you recommend.
3. The developer decides.

Tell the developer at the start that they can say "just propose". When they do, skip step 1 for that question, or for the rest of the session if they say so.

## Rules that hold the architecture

A rule written in a file is a convention, and conventions break. For each rule, such as "the dispatch context does not read the fleet context's data", name what holds it:

- **A check that fails the build**, such as a test of allowed dependencies between modules. This is the default.
- **The reviewer**, only where no check can hold the rule.

A check that does not exist yet is built by the first change that touches what the rule covers.

## Write it down

Write each decision into docs/architecture.md as soon as the developer makes it, so a session that ends early loses nothing. Use the format of `ARCHITECTURE_FORMAT.md`. The file describes the structure. A choice between real options, such as the stack, is an ADR in `docs/adr/`, in the format of `ADR_FORMAT.md`, and the file names its number.

## Review it

When the design is done, have it reviewed in a fresh context: start a subagent with the text of `REVIEW.md` as its prompt. Give it the paths of docs/architecture.md, `docs/adr/` and `ARCHITECTURE_FORMAT.md`, the problem the system solves and the first step, in a few sentences each. Don't give it this conversation or your view of the design: it is there to see what a reader sees.

Fix what is only form yourself. Put each finding about content to the developer, with what you recommend: the content is their decisions.

Then show the developer what changed, and correct what they correct, until they say it is right.

Then commit the file and the ADRs in a commit of their own. If the repository has no commits yet, make an empty commit on the default branch first. If you are on the default branch, create a branch for the architecture. If you are on another branch, ask whether the architecture belongs there.

## Then stop

End with what the developer decided, one line each, and what is still open. If a change's skill suggested this run, tell them to go back to that skill, on the same branch. Otherwise tell them to merge the architecture's branch first, so the next change starts from a branch that has the file, and then to start the first step with `/discover-change`.

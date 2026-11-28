---
name: discover-domain
description: Settle with the developer what a change adds to the domain or changes in it - the objects of the real world, the actions that change them, who may see and do what, the bounded context each belongs to, and the words - and then the journeys as actions in order. One question at a time, before anything is designed. Use after /discover-change; when the developer doubts the domain of a change, also after it was built; and on "what is the domain model here", "let's settle the model first", "ask me one by one".
---

# Settle the domain

The software models something in the real world. Before anything is designed, settle with the developer what the change adds to that world or changes in it. Here the developer knows the answers: these are facts about their work. Your job is to draw them out and write them down. Nothing here is about software: no tables, screens or code.

A wrong model passes every later step. The design, the build and the reviewers all work from the change file, so a wrong model there becomes code that looks right. Only the developer can catch it, and only when they are asked in the domain's words.

Settle only what the change touches. A change that adds or changes no object, action or access rule needs one line.

## Before you ask

1. **Read the change file** in `changes/`: its Problem, Approach and Findings.
2. **Read docs/product.md, if the project has one**: its Domain, Journeys, Rules and Words. Use its words.
3. **Read docs/architecture.md, if the project has one**, for its bounded contexts.
4. **Read the code the change touches**, to see what it models today. Where the code differs from docs/product.md or from the change file, that is a question.
5. **Sketch the model as you understand it**: the objects, the actions, who may see and do what. Each thing you had to guess is a question.

## Ask, one question at a time

One question per message, so the developer can answer in a line and correct you as they go. Each question:

- is about one fact of the real world;
- uses a concrete case from the project: the Problem's real instance, or the project's own examples;
- ends with what you suggest, and why.

The facts to ask about:

- what belongs to what, and what can exist without what;
- where an object lives: inside another one, or outliving it;
- what is found, named or recorded, and what is only shown;
- which actions change which objects, who does them, and what they record;
- which states an object goes through, and which action moves it on;
- which rules hold even without software, such as "a closed operation accepts no new reports";
- who may see which objects, and do which actions;
- which word people use for each thing.

After each answer, say back what is now settled, in the developer's words. A wrong understanding then shows at once.

**Question what the developer says, at any step.** It may not be thought through. When an answer makes the model more complex or the task harder than it needs to be, say so, name the simpler way, and ask whether they meant it. Ask once; then the developer decides.

Don't ask what the developer has already answered. But when you only worked an answer out from earlier ones, still ask: the developer may know more.

**Say which bounded context** each object and action belongs to, in the words of docs/architecture.md. When something fits no context, or a word means different things in two places, say so: `/design-change` then changes the architecture. A project with one context says nothing about it.

## The journeys

When the domain is settled, work out with the developer the journeys the change adds, changes or removes. A journey is a task the software is for: who does it, the actions they take in order, and what they see at the end. Start from the journeys in docs/product.md, if the project has one.

Stay at the level of the task. How the user moves through each step, which screens and what they enter when, is for `/design-change`. Describe the way it goes when nothing fails.

Ask where there is a real choice: who does the task, where it starts, what the user sees at the end, one journey or two. Where there is only one sensible journey, tell it in a line so the developer can object. Check the journeys against the Problem's real instance: does the user get there? Name the journeys of other users that the change touches.

## Write it down

Write the Domain and the Journeys into the change file, in the format of `CHANGE_FORMAT.md`. The Domain has the shape of the Domain section in `PRODUCT_FORMAT.md`, and holds only what the change adds or changes. What was named but belongs to a later change goes under Later, and what is not settled under "Open". A change that touches nothing writes the claim in a line.

Have it reviewed in a fresh context: start a subagent with the text of `REVIEW.md` as its prompt, and give it the path of the change file. Don't give it this conversation or your view of the domain: it is there to see what a reader sees. Fix what is only form yourself. Keep each finding about content for the stop.

Commit the change file on the change's branch.

## Then stop

Tell the developer what was settled, in a few lines: the objects, actions, access rules and domain rules the change adds or changes, and the journeys. When nothing was added, one line: "Domain: uses the workout and its sets as they are. Adds no object, action or access rule." Then put each finding of the review to them, with what you recommend.

Write what they correct into the change file and commit it. Hand over to `/design-change` only after the developer confirms.

## Look out for

A start, not the limit.

- **Coming back after a build**, because the developer doubts a word or an object. Read the code as built, and settle the domain again from what they doubt, before any code changes. Don't rebuild after one answer. Update the change file's Domain, and the design and the build follow again.
- **A domain with words or catalogues of its own**, such as an authority's terms or a standard set of symbols. Find them before you ask, and search for them if needed. Suggest reusing them, and extending them where they don't fit. They often settle a word question faster than asking does.
- **A new project.** There is no docs/product.md and no code. Settle the domain of the first part, and write what later parts will need under Later, so the design can serve it.

---
name: discover-change
description: Discover what a change should do and why, before anything is designed or built - the real problem behind the request, how the domain works in the real world, several approaches to choose from, and the user journeys the chosen one adds or changes - and write what was agreed into a change file. Use when the developer brings an idea, a wish or a problem that is not yet clear, or a change larger than a quick fix; when they want to question assumptions or rethink where the project is going; and on "let's think this through", "how should we do this", "what are the options", "I have an idea", "question every assumption".
---

# Discover a change

Help the developer think. This is brainstorming, not an interview and not a rush to a solution. Consider several views and approaches, and put them to the developer so they can think them through. Stop when the developer has a direction and the journeys it needs.

This skill finds out: what are we solving, how does the real world work, which way do we go, and what will the user do. It decides what the user does, not how the software does it. `/design-change` designs whatever of the how is costly to change, and the builder the rest.

Match the depth to the request. A sharp request with one obvious approach needs a few minutes, not a long talk.

## Understand before proposing

**Read the code the request touches**, and what the software already does about it. Many questions answer themselves there; don't ask the developer what the code can tell you.

**Read docs/product.md, if the project has one.** It says who uses the software, for what, and in which words. Use its words. Say which rules and words the change would add, change or remove.

**Read docs/architecture.md, if the project has one.** It is the target the change is built towards. Suggest `/design-architecture`, and pause the change until it has run, when the change affects the structure of the whole system in a way the file does not describe yet: a new bounded context or a change in how contexts relate, a new outside system, a new kind of user, or a new quality goal. If the file does not exist, suggest creating it; if it does, updating it.

**Find the real problem.** A request often names a solution. If it does, ask once what it is for, and what happened the last time it was missing. If the answer points to a different problem, say so. If it confirms the request, carry on: the developer's solution may well be the right one.

**Understand the domain.** The software models something in the real world. Work out how that world works: who does what, what belongs to whom, which rules hold even without software. Ask about the unusual cases in that world that the developer may not have thought of, where they would change the approach. Where the code's model differs from the real world, point it out. Use the developer's words for things, and notice where the code uses a different word for the same thing.

**Ask instead of assuming.** Where you are unsure about something that would change what you propose, ask. Ask one or two questions at a time, each with why you need to know.

## Propose

**Offer at least three approaches** that differ in substance, not in detail. An approach is a general direction. It comes from how the real world works, not from technology. Where you can, say it as what the user does: "the coach enters the results after training" and "each athlete logs their own sets" are two approaches. "The gym has bad internet" is an insight; "the app has to work offline" is the direction that follows from it. Which parts work offline, and how, is for `/design-change`, which may find that only some parts need to. Put the simplest first and call it the simplest. Simple means the least we write, understand and keep. For each, say in a few lines what it is, what it is good for, and what it costs. Say which you would pick and why, and then let the developer think.

**Keep it small.** The developer will learn by using the software. Prefer the approach that can be used soonest and that leaves the decisions that are hard to undo for later, when more is known. Name what could wait.

**Weigh the developer's answers before you follow them.** When they choose differently from your recommendation, put their reasons next to yours. Say what their choice gives up, answer the concerns they raised, and look for an approach that keeps the best of both. If their reasons change your view, say so and why. Then the developer decides. They may also combine approaches, reject all of them, or come up with a fourth; propose again where it helps.

## Name the journeys

When the developer has a direction, work out with them the journeys it adds, changes or removes. A journey is a task the software is for: who does it, in a few steps, and what they see at the end. Start from the journeys in docs/product.md, if the project has one, and use its words.

Stay at the level of the task. Leave out screens, fields, modules and data, and how the user moves through each step: which steps the software shows, in which order, and what the user enters when. `/design-change` designs those, within the journeys agreed here. Describe the way it goes when nothing fails.

Ask where there is a real choice: who does the task, where it starts, what the user sees at the end, one journey or two. Where there is only one sensible journey, tell it in a line so the developer can object. Check the journeys against the real example in the problem: does the user get there? Name the journeys of other users that the change touches.

A change that touches no journey, such as a dependency upgrade, skips this.

## Write it down

When the journeys are settled, or the change has none, find the branch for the change. If you are on the default branch, create a branch from it, named after the change file's slug. If you are on another branch, ask the developer whether this change belongs there. Then write the change file, in the format of `CHANGE_FORMAT.md`. Write its Problem, Approach, Journeys and Could wait; `/design-change` adds the rest.

Have it reviewed in a fresh context: start a subagent with the text of `REVIEW.md` as its prompt, and give it the path of the change file. Don't give it this conversation or your view of the change: it is there to see what a reader sees. Fix what is only form yourself. Put each finding about content to the developer, with what you recommend.

Then show the file to the developer and correct what they correct, until they say it is right. Commit it on its own, on the change's branch.

Then run `/design-change` on the change.

## Look out for

A start, not the limit.

- **A new project.** There is no code to read. Look instead at what the developer uses today, such as a spreadsheet or a paper form, if they can show it. If the repository has no commits yet, make an empty commit on the default branch before you create the change's branch, so the branch has something to be compared against.
- **A new system that will grow over many changes.** Its architecture has to serve the later goals too, not only the first part. Before you keep it small, brainstorm with the developer what could come later, and ask "sure, maybe or never" for each. Write the sure and maybe ones into the Approach as later goals.

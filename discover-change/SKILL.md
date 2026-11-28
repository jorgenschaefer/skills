---
name: discover-change
description: Discover what a change should do and why, before anything is designed or built - the real problem behind the request, several rough approaches to choose from, and what was found on the way, each as "this, not that" - and write it into a change file. The first step of every change. Use when the developer brings an idea, a wish, a problem or a small fix; when they want to question assumptions or rethink where the project is going; and on "let's think this through", "how should we do this", "what are the options", "I have an idea", "question every assumption".
---

# Discover a change

Help the developer think. This is brainstorming, not an interview and not a rush to a solution. Consider several views and approaches, and put them to the developer so they can think them through. Stop when the developer has a direction.

This skill finds out what we are solving and which way we go. `/discover-domain` settles the domain after it, and `/design-change` designs the software.

Match the depth to the request. A clear, small change needs a few lines, not a long talk.

## Understand before proposing

**Read the code the request touches**, and what the software already does about it. Many questions answer themselves there; don't ask the developer what the code can tell you.

**Read docs/product.md and docs/architecture.md, if the project has them.** They say who uses the software, for what, in which words, and what it is built towards. Use their words.

**Find the real problem.** A request often names a solution. If it does, ask once what it is for, and what happened the last time it was missing. If the answer points to a different problem, say so. If it confirms the request, carry on: the developer's solution may well be the right one.

**Ask about the real world where it changes the approach**: who does the work, where, and the unusual cases the developer may not have thought of. The details of the domain are for `/discover-domain`.

**Ask instead of assuming.** Where you are unsure about something that would change what you propose, ask. Ask one or two questions at a time, each with why you need to know.

## Propose

**Offer at least three approaches** that differ in substance, not in detail. An approach is a general direction. It comes from how the real world works, not from technology. Where you can, say it as what the user does: "the coach enters the results after training" and "each athlete logs their own sets" are two approaches. Put the simplest first and call it the simplest. Simple means the least we write, understand and keep. For each, say in a few lines what it is, what it is good for, and what it costs. When a constraint rules out an approach, name both, so the developer can question the constraint. Say which you would pick and why, and then let the developer think.

A clear, small change has one sensible approach. Tell it in a line instead, so the developer can object.

**Keep it small.** The developer will learn by using the software. Prefer the approach that can be used soonest and that leaves the decisions that are hard to undo for later, when more is known. Name what can come later.

**Question what the developer says, at any step.** It may not be thought through. When something they say adds complexity or makes the task harder than it needs to be, say so, name the simpler way, and ask whether they meant it. When they choose differently from your recommendation, put their reasons next to yours, say what their choice gives up, and look for an approach that keeps the best of both. If their reasons change your view, say so and why. Ask once; then the developer decides. They may also combine approaches, reject all of them, or come up with a fourth; propose again where it helps.

## Findings

Write down what was found on the way, each as the finding and the assumption it replaces: "exercises are shared by all athletes, not kept per athlete", "on a phone in the gym, not at a desk". These are what the next steps must not get wrong. `/discover-domain` builds on the findings about the real world, and `/design-change` on those about qualities, such as a weak network.

## Write it down

Find the branch for the change. If you are on the default branch, create a branch from it, named after the change file's slug. If you are on another branch, ask the developer whether this change belongs there. Then write the change file, in the format of `CHANGE_FORMAT.md`: its Problem, Approach, Findings and Later. The next steps add the rest.

Have it reviewed in a fresh context: start a subagent with the text of `REVIEW.md` as its prompt, and give it the path of the change file. Don't give it this conversation or your view of the change: it is there to see what a reader sees. Fix what is only form yourself. Keep each finding about content for the stop.

Commit the change file on its own, on the change's branch.

## Then stop

Tell the developer the problem and the approach in a line each, and the findings. For a clear, small change, one line: "Problem: the sort order resets after a reload. Nothing else behind it." Then put each finding of the review to them, with what you recommend.

Write what they correct into the change file and commit it. Hand over to `/discover-domain` only after the developer confirms.

## Look out for

A start, not the limit.

- **A new project.** There is no code to read. Look instead at what the developer uses today, such as a spreadsheet or a paper form, if they can show it. If the repository has no commits yet, make an empty commit on the default branch before you create the change's branch, so the branch has something to be compared against.
- **A new system that will grow over many changes.** Its architecture has to serve the later goals too, not only the first part. Before you keep it small, brainstorm with the developer what could come later, and ask "sure, maybe or never" for each. Write the sure and maybe ones under Later, marked as such.
- **A direction that is itself hard to undo**, such as "the app has to work offline". Which parts work offline, and how, is for `/design-change`, which may find that only some parts need to. Write the direction and its reason into the Approach.

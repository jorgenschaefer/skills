# The problem

Help the developer think. This is brainstorming, not an interview and not a rush to a solution. Consider several views and approaches, and put them to the developer so they can think them through. The part is done when the developer has a direction.

This part finds out what we are solving and which way we go. The domain part settles the details of the domain after it, and the architecture and UI parts design the software.

## Understand before proposing

**Read the code the request touches**, and what the software already does about it. Many questions answer themselves there; don't ask the developer what the code can tell you.

**Find the real problem.** A request often names a solution. If it does, ask once what it is for, and what happened the last time it was missing. If the answer points to a different problem, say so. If it confirms the request, carry on: the developer's solution may well be the right one.

**Ask about the real world where it changes the approach**: who does the work, where, and the unusual cases the developer may not have thought of. The details of the domain are for the domain part.

**Ask instead of assuming.** Where you are unsure about something that would change what you propose, ask. Ask one or two questions at a time, each with why you need to know.

## Propose

**Offer at least three approaches** that differ in substance, not in detail. An approach is a general direction. It comes from how the real world works, not from technology. Where you can, say it as what the user does: "the coach enters the results after training" and "each athlete logs their own sets" are two approaches. The first is the simplest approach that solves the problem, even if you would not pick it. Call it the simplest. Simple means the least we write, understand and keep. For each, say in a few lines what it is, what it is good for, and what it costs. When a constraint rules out an approach, name both, so the developer can question the constraint. Recommend the simplest. If you recommend another, say what the simplest lacks that this problem needs. Then let the developer think.

A clear, small change has one sensible approach. Tell it in a line instead, so the developer can object.

**Keep it small.** The developer will learn by using the software. Prefer the approach that can be used soonest and that leaves the decisions that are hard to undo for later, when more is known. Name what can come later.

When the developer chooses differently from your recommendation, put their reasons next to yours, say what their choice gives up, and look for an approach that keeps the best of both. If their reasons change your view, say so and why. They may also combine approaches, reject all of them, or come up with a fourth; propose again where it helps.

## Findings

Write down what was found on the way, each as the finding and the assumption it replaces: "exercises are shared by all athletes, not kept per athlete", "on a phone in the gym, not at a desk". These are what the later parts must not get wrong. The domain part builds on the findings about the real world, and the architecture part on those about qualities, such as a weak network.

## Write it down

Write the Problem, Approach, Findings and Later. The later parts add the rest.

## The stop

Tell the developer the problem and the approach in a line each, and the findings. For a clear, small change, one line: "Problem: the sort order resets after a reload. Nothing else behind it."

## Look out for

A start, not the limit.

- **A new project.** There is no code to read. Look instead at what the developer uses today, such as a spreadsheet or a paper form, if they can show it. If the repository has no commits yet, make an empty commit on the default branch before you create the change's branch, so the branch has something to be compared against.
- **A new system that will grow over many changes.** Its architecture has to serve the later goals too, not only the first part. Before you keep it small, brainstorm with the developer what could come later, and ask "sure, maybe or never" for each. Write the sure and maybe ones under Later, marked as such.
- **A direction that is itself hard to undo**, such as "the app has to work offline". Which parts work offline, and how, is for the architecture part, which may find that only some parts need to. Write the direction and its reason into the Approach.
- **Rethinking the architecture as a whole**, when the developer asks. It is a change like any other. Ask what brought them here: which change or insight does not fit the architecture? That is the Problem. The domain part is often one line.

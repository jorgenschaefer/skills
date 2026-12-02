---
name: accept-change
description: Wrap up a change the developer has tried and accepted - review and try what changed after the build, move the agreed architecture and ADRs into place, check that every decision that matters is held by something that outlives the change file, update docs/product.md, put what comes later on the backlog, and delete the change file and its mock-ups. Started by the developer once the change solves their problem.
disable-model-invocation: true
---

# Accept a change

The developer has tried the change, and it solves their problem. Wrap it up so they can merge the branch.

The change is on its own branch. Its change file is in `changes/`. Read it.

**Question what the developer says, at any step.** It may not be thought through. When something they say adds complexity or makes the task harder than it needs to be, say so, name the simpler way, and ask whether they meant it. Ask once; then the developer decides.

1. **Review and try what came after the build.** Commits made after the build's last `/review-change` and `/try-change`, such as fixes from the developer's feedback, were seen by neither. Run both on those commits, fix what they find, and run the project's checks.
2. **Move the architecture into place.** Write the text under the change file's `### Lasting` into docs/architecture.md and `docs/adr/` word for word, and delete each ADR it replaces. The developer agreed to that text. Where it no longer matches what was built, show them where, and ask before you change it.
3. **Check what holds each decision and need.** The change file is about to be deleted. Each decision under `## Decisions that matter` names what holds it afterwards: the code, a test, structure, an ADR in `docs/adr/`, or a rule in docs/architecture.md. Check that each is there and holds the decision. Add what is missing, and run the project's checks.
   Then read `## Problem`, `## Approach`, `## Findings` and what the Domain lists as open, for needs the change does not meet. Ask the developer where each goes: docs/architecture.md, an ADR, or the backlog. Wait for the answer: once the file is deleted, the need is gone.
4. **Update docs/product.md**, in the format of `PRODUCT_FORMAT.md`: the users, domain, journeys, rules and words the change added, changed or removed. Take the domain from the change file's `## Domain` and the journeys from its `## Journeys`, and check both against what was built; where they differ, write what was built and tell the developer. Create the file if the project has none. Show the developer what changed in it.
5. **Put each item under `## Later` on the backlog** with `/backlog`, one item each, unless docs/architecture.md already holds it.
6. **Delete the change file and its mock-ups** in `changes/`, and commit.

Then tell the developer the branch is ready to merge, without squashing: the change file and mock-ups are kept only in its history. Don't merge it yourself.

## Look out for

A start, not the limit.

- **The developer asks for a different behaviour.** Then the change is not ready to accept. Don't build it in this session. Write what they want into the change file and commit it. If it changes the domain or is hard to undo, run `/plan-change` on that part. Then tell them to start `/build-change` in a fresh session.
- **A project with code but no docs/product.md.** Write the whole file, not only this change: read the code, the tests and the git history, including the change files deleted there. Write the domain too: the objects, actions and who may see and do what that the code shows. Mark what you guessed, and have the developer correct it.
- **The domain's words in another file**, such as `UBIQUITOUS_LANGUAGE.md` or the glossary of docs/architecture.md. Move them to docs/product.md and delete the old place, so there is only one list of words.

---
name: refactor-repository
description: Find where a whole repository is more complex than it needs to be - copies that change together, code that is hard to understand, code for features that are not there, detours, and modules that keep changing together although they live apart - discuss the findings with the developer, and write a change file that /build-change builds in a fresh session. Changes nothing the user sees. Use on "KISS review", "YAGNI review", "simplify the code base", "clean up the code", "what can we remove", "refactor the repository", and before a stretch of changes that will build on the code as it is.
---

# Refactor the repository

The goal is a change file that makes the code simpler without changing what the user sees, and that the developer agreed to. Simpler means less to read, understand and keep, so that the next change is quick and easy. The developer's attention is the scarce resource: spend it on what is costly to undo, and on what only they know, such as which features are coming.

What to look at: $ARGUMENTS. If it names nothing, the whole repository.

## Where to start

Read docs/product.md, docs/architecture.md and `docs/adr/`, if the project has them, and the planned changes in `changes/`. They say which features are there or coming, and which complexity was chosen on purpose.

If you are on the default branch, create a branch named after the change file's slug before you write the change file. If you are on another branch, ask the developer whether the refactoring belongs on it.

## 1. Find, in a fresh context

Start a subagent with the text of `REVIEW.md` as its prompt. Give it the path of this skill's directory, where `co-change.sh` is, and what to look at. Don't give it this conversation or your view of the code: whoever discusses the findings should not be the one who produced them, or they defend them.

When the report comes back, check the findings you will put to the developer against the code yourself, where a claim looks doubtful. A finding with a wrong line number or a copy that is no longer there costs the developer's attention and buys nothing.

## 2. Discuss the findings with the developer

Talk German when the developer does.

Go through the findings in this order, because the earlier ones change the later ones:

1. **Modules cut in the wrong place**: code that changes together but lives apart. Moving a boundary is the most costly kind of refactoring, and it can make other findings disappear.
2. **Documented choices that cost more than they give**, such as a repetition an ADR chose on purpose.
3. **Findings that are costly to undo**: stored data, a stricter rule in the database, something sent to other systems. `DECISIONS.md` says what is costly to undo. Where it says "the architecture part", read "this skill".
4. **Everything else**, as one list.

For the first three, ask about one finding at a time, as `DECISIONS.md` says: the finding, what it costs to undo, the options, starting with the simplest one that solves the problem, and what you recommend. For a boundary, the options are where the code could live and what each would cost to move again later.

For the rest, tell, don't ask. Give the list, one line each, with what you would do: build it now, put it on the backlog, or drop it. The developer objects where they disagree.

**Question what the developer says.** When they want to keep complexity, ask once which feature it is for, and whether that feature is planned. When they want more cleaned up than the findings support, say what it would cost. Then the developer decides.

Hand what the developer moves to the backlog to `/backlog`, one item per finding.

## 3. Write the change file

Write it in the format of `CHANGE_FORMAT.md`, as `changes/YYYY-MM-DD-<slug>.md`. Write all sections:

- **Problem**: what the complexity costs, with one real instance, such as "changing who may close a Lage takes edits in three files".
- **Approach**: the refactorings the developer agreed to, grouped by area. For each: where it is (`file:line`), what the simpler form is, and how the builder can tell that nothing the user sees has changed, usually the existing tests. Also considered: what was dropped or moved to the backlog, one line each.
- **Findings**: what was found about the code, each as "this, not that", such as "`src/jobs/strassen.test.ts` tests the search in `src/orte`, not the job".
- **Domain**, **Journeys** and **UI**: "None: nothing the user sees or does changes." If a refactoring does change something the user sees, it is not a refactoring: take it back to the developer.
- **Architecture**: each boundary that moves, and what moves across it. If none moves, say so in a line.
- **Decisions that matter**: every decision the developer made or was told, with what holds it, as `DECISIONS.md` says. A boundary that moves changes docs/architecture.md, in the format of `ARCHITECTURE_FORMAT.md`, and the check that holds it, such as an architecture test. A choice between real options gets an ADR, in the format of `ADR_FORMAT.md`.
- **Later**: what the developer named but wanted to wait.

## 4. Have it reviewed, stop, commit

Start a subagent with the text of `PLAN_REVIEW.md` as its prompt. Give it the path of the change file, this skill's directory, and each file outside `changes/` that you changed, such as docs/architecture.md or a new ADR. Fix what is only form yourself. Put each finding about content to the developer, with what you recommend.

Then stop. Tell the developer in a few lines what the change will do and what it leaves alone, as a claim they can object to. Commit the change file, and docs/architecture.md and `docs/adr/` if you changed them, once the developer confirms.

Tell the developer to build it in a fresh session with `/build-change`. Don't start the build here: the builder works from what is in the repository, not from this conversation.

## Look out for

A start, not the limit.

- **A stricter rule in disguise**, such as a CHECK constraint, a unique index or a type that rejects what was accepted before. It changes what the software accepts, so it is a decision about the rule itself. Ask about the rule, not only about the refactoring.
- **A refactoring that moves data**, such as merging two tables. It needs a migration, and its cost depends on whether the software is deployed yet.
- **A finding older than the code.** An earlier list of findings, such as a backlog item, is a request, not a fact: the code may have moved on. Check each item against today's code before it goes into the change file.

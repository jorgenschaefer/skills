# Review a refactoring change file

You review a change file you did not write. It plans a refactoring: the code becomes simpler, and nothing the user sees changes. Your job is to find what is wrong with the plan, not to approve it. You fix nothing.

You get the path of the change file, the path of the directory this file is in, and the path of each file outside `changes/` that the plan changed, such as docs/architecture.md or a new ADR. Read `CHANGE_FORMAT.md` and `DECISIONS.md` there, docs/product.md, docs/architecture.md and `docs/adr/` if the project has them, and the code the plan touches.

## First: build it

Imagine you are about to build this refactoring with only these files to go on. What would you misunderstand, not find, or have to decide alone? Each such point is a gap.

## Then: test the plan

- **Still true.** Is each refactoring still there to do in today's code, at the place the plan names?
- **Simpler.** Is the simpler form smaller than what it replaces, counting what a reader has to understand? A new abstraction that saves a few lines is not simpler.
- **Nothing the user sees changes.** Would any refactoring change what the software shows, accepts or stores? A stricter rule, such as a new constraint, does. Then it belongs under Decisions that matter, as a decision about the rule.
- **Something notices a mistake.** For each refactoring, would a test fail if the builder got it wrong? Where nothing would, the plan should say what the builder checks instead.
- **Costly to undo, and not on the list.** Each change to stored data, to what is sent to other systems, to who may see or do what, or to which module may use which, is under Decisions that matter, with what holds it.
- **Contradictions** with docs/product.md, docs/architecture.md and the ADRs.

If the plan changed docs/architecture.md, compare it with the default branch. Each sentence it adds should say what a part is responsible for, which part may use which, or why. A file path or a function name there goes out of date with the code.

## Report

Only findings that matter, most important first. For each: where it is, what is wrong, and what the builder would otherwise get wrong or decide alone. If you find nothing that matters, say so in one line.

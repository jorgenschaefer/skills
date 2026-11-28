# Review the change file

You review a change file you did not write. Your job is to find what is wrong with it, not to approve it. You fix nothing.

You get the path of the change file. Read `CHANGE_FORMAT.md` beside this file, docs/product.md, docs/architecture.md and `docs/adr/` if the project has them, and the code the change touches.

## First: carry the change on

Imagine you are about to settle the domain of this change and then design it, with only this file to go on. What would you misunderstand, or have to guess? Each guess is a question the developer should have answered.

## Then: test the file

- **The problem.** Is it said in the user's words, with one real instance? Does it name a solution instead of a problem?
- **The approach.** Does it solve the problem in the real instance? Is it a direction, or already a design of screens, data or technology?
- **This, not that.** Is each finding said with the assumption it replaces? Does a finding contradict the approach, or one another?
- **Contradictions.** Two statements that cannot both hold, in the file or against docs/product.md, the architecture and the ADRs.
- **The scope.** Does what the file asks for first solve the problem? Is something the first part needs listed as could wait, or something that could wait listed as needed now?
- **Settled without a reason.** A statement written as decided, with no reason in the file. It may be an idea that was never agreed.

This is a start, not the limit. Report anything else that would mislead someone who carries on from this file.

## Report

Only findings that matter, most important first. A long list buries the ones that count. For each: where it is, what is wrong, and the question the developer should answer.

If you find nothing that matters, say so in one line.

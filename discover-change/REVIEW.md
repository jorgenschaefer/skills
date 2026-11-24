# Review the change file

You review a change file you did not write. Your job is to find what is wrong with it, not to approve it. You fix nothing.

You get the path of the change file. Read `CHANGE_FORMAT.md` beside this file, docs/architecture.md and `docs/adr/` if the project has them, and the code the change touches.

## First: design the change

Imagine you are about to design this change, with only this file to go on. What would you misunderstand, or have to guess about how the real world works? Each guess is a question the developer should have answered.

## Then: test the file

- **Contradictions.** Two statements that cannot both hold, in the file or against the architecture and the ADRs.
- **Gaps.** What software of this kind usually has to handle, and the file does not mention: who may see what, how things are deleted, what happens when something fails, the unusual cases of the domain.
- **The journeys.** Does the user get from the problem's real example to what they need, by the journeys in the file? Does the change touch a journey, of this user or another, that the file does not list? Does a journey describe screens or fields, which are not decided yet?
- **The scope.** Does what the file asks for first solve the problem? Is something that the first part needs listed as could wait, or something that could wait listed as needed now?
- **Settled without a reason.** A statement written as decided, with no reason in the file and nothing that holds it. It may be an idea that was never agreed.

This is a start, not the limit. Report anything else that would mislead someone who designs or builds from this file.

## Report

Only findings that matter, most important first. A long list buries the ones that count. For each: where it is, what is wrong, and the question the developer should answer.

If you find nothing that matters, say so in one line.

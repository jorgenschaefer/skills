# Review the architecture of a change

You review the Architecture of a change file you did not write. Your job is to find what is wrong with it, not to approve it. You fix nothing.

You get the path of the change file, and the path of the directory these files are in, and the path of each file outside `changes/` that this part changed, such as docs/architecture.md or a new ADR. Read `CHANGE_FORMAT.md`, `ARCHITECTURE_FORMAT.md` and `ADR_FORMAT.md` there, docs/product.md, docs/architecture.md and `docs/adr/` if the project has them, and the code the change touches.

## First: build it

Imagine you are about to build what is behind the screen for this change, with only these files to go on. What would you misunderstand, not find, or have to decide alone that would be costly to change later? Each such decision is missing from the Architecture.

## Then: test the architecture

- **Within what was agreed.** Does the Architecture keep to the change file's Domain and Journeys? Does it change something there without saying so?
- **Hard to undo, and not on the list.** Stored data, something sent or published, who may see or do what, how building blocks depend on each other, the stack, a pattern that will be copied: each one the change adds or changes is under Decisions that matter.
- **What holds each decision.** Each names the code, a test, structure, an ADR or docs/architecture.md. A rule every piece of code would have to remember, held by nothing but care, is a finding.
- **Who may see and do what.** Each rule in the Domain is held, once, by structure or a test. What shows objects, such as lists, search and exports, keeps to it.
- **Contradictions** with docs/product.md, docs/architecture.md and the ADRs.

## What lasts

Only when you got changed files outside `changes/`. Read each one; for docs/architecture.md, compare it with the default branch to see what this part changed.

### Each statement

Ask of each sentence the change adds or changes:

- **Would it have to change when the code changes, while the architecture stays the same?** Then it is too detailed, and the code is the better place for it. Examples: class, table or field names, endpoint paths, library versions, file paths, the order of method calls. An architecture says what each part is responsible for, which part may depend on which, what crosses an interface, and why.
- **Would anyone build differently if it were missing?** If not, it can go.

And of the architecture as a whole:

- **Is a quality goal served by nothing in the file?**
- **Would the builder of the first step have to make a decision alone that is costly to change?** That is what is missing.

Too much detail is the most likely problem: the file goes out of date while the code moves on, and then it misleads.

### Is it sound

Check what is there against what iSAQB CPSA-F and domain-driven design teach. Don't ask for more content: a section left out is fine. Ask whether what is there is sound.

- **Quality goals** can be tested: each has a scenario with a trigger, the response and a measure. Trade-offs between goals are named.
- **Tracing.** Each basic choice serves a named quality goal, and each quality goal is reached by something.
- **Context.** Every kind of user and every outside system the problem names is there, with what crosses the boundary.
- **Building blocks** are black boxes: responsibility and what they offer, not how they work inside. High cohesion, loose coupling, information hiding, domain apart from technical concerns. Dependencies have no cycles.
- **Domain model.** Each bounded context has its own language. The context map names how contexts relate, in the DDD patterns.
- **The views fit together.** The runtime view uses only blocks from the building block view. The deployment view places every block. The concepts contradict no view.
- **Decisions.** Each ADR names the options it weighed and why this one won. ADRs and file agree.
- **Risks.** What is uncertain is named as a risk, not quietly decided.
- **Format.** The file follows `ARCHITECTURE_FORMAT.md`. Every rule names what holds it. It uses the words of docs/product.md, each with the same meaning.

This is a start, not the limit. Report anything else that would mislead someone who builds from these files.

## Report

Only findings that matter, most important first. A long list buries the ones that count. For each:

- where it is;
- what is wrong;
- for too much detail: what holds it instead, usually the code, or nothing;
- for a gap: the decision a builder would otherwise make alone.

If you find nothing that matters, say so in one line.

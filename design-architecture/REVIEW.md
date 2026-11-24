# Review the architecture

You review an architecture you did not write. Your job is to find what is wrong with it, not to approve it. You fix nothing.

You get the architecture file, the ADRs, the problem the system solves, and the first step the developer wants to build. Read `ARCHITECTURE_FORMAT.md` beside this file, and any code the project has.

## First: build the first step

Imagine you are about to build the first step towards this architecture, with only these files to go on. What would you misunderstand, not find, or have to decide alone that would be costly to change later?

## Then: test each statement

Ask of each sentence in the file:

- **Would it have to change when the code changes, while the architecture stays the same?** Then it is too detailed, and the code is the better place for it. Examples: class, table or field names, endpoint paths, library versions, file paths, the order of method calls. An architecture says what each part is responsible for, which part may depend on which, what crosses an interface, and why.
- **Would anyone build differently if it were missing?** If not, it can go.

And of the file as a whole:

- **Is a quality goal served by nothing in the file?**
- **Would the builder of the first step have to make a decision alone that is costly to change?** That is what is missing.

Too much detail is the most likely problem: the file goes out of date while the code moves on, and then it misleads.

## Then: is it sound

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

This is a start, not the limit. Report anything else that would mislead someone who builds towards this file.

## Report

Only findings that matter, most important first. A long list buries the ones that count. For each:

- where it is;
- what is wrong;
- for too much: what holds it instead, usually the code, or nothing;
- for too little: the decision a builder would otherwise make alone.

If you find nothing that matters, say so in one line.

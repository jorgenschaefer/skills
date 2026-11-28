---
effort: XL
value: XL
---

# Split the workflow into problem, domain, design and build

A change can pass `discover-change` and `design-change`, be built, reviewed and tried, and still rest on a domain model nobody settled. The gaps show only when the developer looks at the built software. Then they cost a rebuild. In the eule Lagekarte change, a conversation with the developer settled the model. The developer found it "exceedingly useful". Thinking it through showed that the model is more than one more section of the change file. Utility, security and structure can all be stated on it. So the workflow gets a step of its own for the domain, and the steps around it change.

## The steps

1. **Problem** (`discover-change`, much smaller). Brainstorm what the problem really is and the rough approach to solve it. The result is the problem description and a list of "this not that" findings, such as "Orte are global, not per Lage" or "on a phone outdoors, not at a desk".
2. **Domain** (a new skill). Settle the domain with the developer: the objects, the actions on them, who may see and do what, the bounded contexts, the words. The journeys become sequences of actions.
3. **Design** (`design-change` and `design-architecture`, merged). Design the software: the architecture, how the domain is built, the interaction, the design system, the data.
4. **Build** (`build-change`, as today).

### Split by who knows the answer

Steps 2 and 3 are split by who knows the answer, not by scope:

- **In the domain step the developer knows the answer.** These are facts about the real world. The agent draws them out. The developer can judge them quickly, because nothing is about software. In eule they caught what two rounds of review and try had missed: the reviewers checked against the change file, and the change file held the error.
- **In the design step the agent proposes, and the developer decides by cost.** The agent knows the options. The developer chooses where a choice is costly to undo.

### Actions and access on the model

- **Actions**: an object, an actor and what changes, such as "alarmieren" starting the pair of Einheit and Einsatz with status "alarmiert" and writing an ETB entry. Several corrections in eule were about actions, not objects.
- **Access**: which kind of user may see which object, and may do which action, at which level. In eule the Abschnitt turned out to be for access. Today `design-change` treats access as a technical risk (routes, roles). Stated on the model, the developer can answer it from what they know about their work. The design step then decides only how the rules are held, and `review-change` has something to check the code against. "See" includes lists, search and exports. Injection, secrets and sessions stay with design and review.

### Bounded contexts from the bottom up

The domain step finds the bounded contexts from what each change settles: objects that share a language, actions that change several objects together, words that mean different things in different places. Each change says which context its objects and actions belong to. When something fits no context, that is the reason to change the architecture. A small app has one context and says nothing about it.

### One design skill, separated by where a decision is written

`design-architecture` and `design-change` can't be separated well. Their line, "does it affect the whole system?", is a guess, and every costly decision in a change is partly architecture. So they merge. Each decision is written where it still holds:

- still holds after this change: `docs/architecture.md` (arc42 headings) or an ADR;
- only for this change: the change file and its mock-ups.

The iSAQB order stays, but a change visits only the questions it touches. The first change of a new system goes through all of them. A later change usually touches building blocks, data and interaction. The developer can still start the skill without a change, to rethink the architecture. The architecture grows change by change, and is never finished: it has what has been decided so far, and what is open.

Handovers from the domain to the design:

- bounded contexts become building blocks;
- access rules become a security concept, held once in structure;
- journeys as actions become the interaction: which screens, and what the user enters when.

The "this not that" findings split the same way: about the real world goes to the domain, about qualities such as a weak network goes to the design as quality goals. When the design finds that the model is costly to build as settled, it goes back to the developer in domain words, not schema words.

### A confirmed stop after every step

Each step hands over to the next only after the developer confirms. A trivial change then has three short stops. Each stop states a claim in a line, not a bare "continue?", such as "Domain: uses Einheit and its status as they are. Adds no object, action or access rule." A bare question teaches the developer to click through. The claim "nothing to settle here" is exactly what failed in eule.

A handover without a stop is not worth the time it saves. A wrongly summarised problem would show only after two more skills had run on it, and their output stays in the context: the agent keeps its earlier claims, adjusted, instead of starting over.

Every change goes through all steps. Today a clear, small change skips discovery, and can quietly add a domain object. The claims are written into the change file, even when they are three lines, so the builder in a fresh session can read them.

### What else changes

- `CHANGE_FORMAT.md`: the findings, and a Domain section written by the domain step.
- `PRODUCT_FORMAT.md` and `accept-change`: product.md keeps the domain between changes: objects and actions per context, who may do what, then Journeys, Rules and Words. The change file is deleted, so without this the model is lost after accept.
- `build-change`: when the developer doubts the model, go back to the domain step before touching code.
- Every step before the build ends with a fresh-context review of what it wrote, as the build does for the code. The domain reviewer can't know whether the domain is true, but it can find what doesn't fit together. Above all, the objects and the actions have to agree: every relation between objects is made or changed by some action, and every effect of an action is in the model. Other examples: a word used for two things, an action without a rule for who may do it, a journey that uses an action the model doesn't have, an object with no level.
- `docs/workflow.md` first, then the skills.

### Watch

- The first change of a new system becomes one long design session. If it is too heavy, split it there (quality goals, context and stack first), not back into system and change.
- Keep the `design-architecture` reviewer, which looks for detail that goes out of date, for every change that writes to architecture.md.
- "Build small and learn early": settle only what the change touches, and write down what comes later and what is open, as eule did.
- Only one session supports this. Test it on a run before rewriting the skills.

## Evidence: what happened in eule

eule, branch `lagekarte`, session `d148a23a` in `~/.claude/projects/-home-jorgen-Projects-eule/`, 2026-11-27 to 2026-11-28. The result is the section `## Domain model` in `changes/2026-11-27-lagekarte.md` (commit 7f438f8).

1. `discover-change` and `design-change` had agreed on a Lagekarte with "places". Hospitals and Pflegeheime were a kind of place, stored as codes. Each Abschnitt had a Standort. `build-change` built it, with two rounds of review and try, and reported it ready.
2. The developer asked why hospitals and Pflegeheime were special, and what a Standort was. They said "Standort" was the wrong word, and stored codes weren't needed.
3. The agent answered one follow-up question and rebuilt the model at once (commit 5fe0390: the Standort became part of the Abschnitt). The developer stopped it: "I think we should discuss the domain model first here", and later "Ask me your questions one by one."
4. About 25 questions followed, one per message. Each was about one fact of the real world, gave a concrete case from the project's own examples (the Bombenfund, km 3, UHSt 2, AK Barmbek), and ended with what the agent suggested and why. After each answer, the agent said back what was now settled, in the developer's words. Once, the agent searched the web for options (libraries for taktische Zeichen) before asking.
5. The developer corrected the agent several times. Each correction changed the model:
   - Domain objects and what the map shows are different things. The Abschnitt is for access and has no place.
   - "km 3 should be a poi so it can be found": a named place is a domain object, and a drawing is only shown.
   - Orte live at a level above the Lage (global), and nothing global writes an ETB entry.
   - "Wache" is a mark on an Ort, not its own object.
   - The status "im Einsatz" is not FMS status 3. It is EULE's own, and status 3 belongs to the pair of Einheit and Einsatz, which starts with "alarmiert".
   - "frei auf Wache" also writes an ETB entry, against the agent's suggestion.
   - The developer gave the terminology of the Rettungsdienst Hamburg for the statuses: reuse it, extend where it doesn't fit. The agent found that it uses "Standort" for what EULE calls the Wache, which settled the word question from step 2.
6. At the end, the agent wrote the whole model back: levels, objects, marks, statuses as a table, what is in this change, what comes later, and what is still open.

The result replaced the kinds of places and the Standort of the Abschnitt that had been designed, built and reviewed. The scope of the change was cut again from it, and search became its own change.

### What seemed to make it work

- One question per message, so the developer could answer in a line and correct as they went.
- Questions about the real world (what belongs to what, what can exist without what, what is found, what is recorded, what is only shown), not about screens or tables.
- A concrete case from the project in each question, and a suggestion the developer could accept or correct.
- Saying back the settled model after each answer, so a wrong understanding showed at once.
- Asking about words, and checking them against the terms people in the domain already use.
- Not changing code until the model was settled.

### Where the skills fell short

- `discover-change` says "Understand the domain" and "Ask one or two questions at a time", but it looks at the domain through the change's approach and journeys. It does not ask for the model itself.
- `design-change` asks about "where one part of the domain ends and another begins", but not about the objects inside a part. The model first appears there as tables, told in one line, in a form the developer can't judge.
- `design-architecture` has a step for the domain model, but it runs once for the whole system, not per change.
- `build-change` rebuilt a model change after one question from the developer, instead of going back to settling the model.

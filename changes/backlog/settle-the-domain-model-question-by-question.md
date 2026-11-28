---
effort: M
value: L
---

# Settle the domain model question by question

A change can pass `discover-change` and `design-change`, be built, reviewed and tried, and still rest on a domain model nobody settled. The gaps show only when the developer looks at the built software. Then they cost a rebuild. In the eule Lagekarte change, a conversation with the developer settled the model. The developer found it "exceedingly useful" and wants something like it in the skills, in `discover-change` and/or `design-architecture`.

## What happened

Evidence: eule, branch `lagekarte`, session `d148a23a` in `~/.claude/projects/-home-jorgen-Projects-eule/`, 2026-11-27 to 2026-11-28. The result is the section `## Domain model` in `changes/2026-11-27-lagekarte.md` (commit 7f438f8).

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

## What resulted

A model with levels (global, Lage, Abschnitt), Orte with shapes and marks (Wache), drawings, taktische Zeichen stored as their parts, Einheiten with a home Wache, and statuses that reuse FMS terminology with EULE's own extensions. It replaced the kinds of places and the Standort of the Abschnitt that had been designed, built and reviewed. The scope of the change was cut again from it, and search became its own change.

## What seemed to make it work

- One question per message, so the developer could answer in a line and correct as they went.
- Questions about the real world (what belongs to what, what can exist without what, what is found, what is recorded), not about screens or tables.
- A concrete case from the project in each question, and a suggestion the developer could accept or correct.
- Saying back the settled model after each answer, so a wrong understanding showed at once.
- Asking about words, and checking them against the terms people in the domain already use.
- Not changing code until the model was settled.

## Where the skills fell short

- `discover-change` says "Understand the domain" and "Ask one or two questions at a time", but it looks at the domain through the change's approach and journeys. It does not ask for the model itself: which objects exist, how they relate, at which level they live, and which are only shown.
- `design-change` asks about "where one part of the domain ends and another begins", but not about the objects inside a part.
- `design-architecture` has a step for the domain model, but it runs once for the whole system, not per change.
- `build-change` rebuilt a model change after one question from the developer, instead of going back to settling the model.

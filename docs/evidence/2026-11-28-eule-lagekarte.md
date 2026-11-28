# Evidence: settling the domain model of the EULE Lagekarte, 2026-11-27 to 2026-11-28

The Lagekarte change passed `discover-change`, `design-change` and
`build-change`, with two rounds of review and try, and was reported
ready. When the developer looked at it, the domain model was wrong. A
conversation of about 25 questions settled it, and the developer found
that conversation "exceedingly useful". Each observation says what
happened, where to look, and why, as far as the run shows.

## The run

| What | Where |
|------|-------|
| Project and branch | eule, branch `lagekarte` |
| Session | `d148a23a` in `~/.claude/projects/-home-jorgen-Projects-eule/` |
| The rebuild the developer stopped | commit 5fe0390 |
| The settled model | section `## Domain model` in `changes/2026-11-27-lagekarte.md`, commit 7f438f8 |

## Observations

### 1. A wrong domain model passed every step and both checks

`discover-change` and `design-change` agreed on a Lagekarte with
"places". Hospitals and Pflegeheime were a kind of place, stored as
codes. Each Abschnitt had a Standort. `build-change` built it, and two
rounds of `review-change` and `try-change` found nothing wrong with the
model. The developer then asked why hospitals and Pflegeheime were
special and what a Standort was. "Standort" was the wrong word, and the
stored codes weren't needed.

Why: `discover-change` looks at the domain through the approach and the
journeys, and does not ask for the model itself. `design-change` first
shows the model as tables, told in one line, in a form the developer
can't judge. The reviewers check against the change file, and the change
file held the error. Only the developer knew the domain well enough.

### 2. The builder rebuilt the model after one question

The agent answered one follow-up question and rebuilt the model at once
(commit 5fe0390: the Standort became part of the Abschnitt). The
developer stopped it: "I think we should discuss the domain model first
here", and later "Ask me your questions one by one."

Why: `build-change` treats what the developer says after trying as
something to fix. A doubt about the model is not a fix request.

### 3. Settling the model question by question worked

About 25 questions followed, one per message. Each:

- was about one fact of the real world: what belongs to what, what can
  exist without what, what is found, what is recorded, what is only
  shown;
- gave a concrete case from the project's own examples (the Bombenfund,
  km 3, UHSt 2, AK Barmbek);
- ended with what the agent suggested and why.

After each answer, the agent said back what was now settled, in the
developer's words, so a wrong understanding showed at once. Once, the
agent searched the web for options (libraries for taktische Zeichen)
before asking. No code changed until the model was settled. At the end,
the agent wrote the whole model back: levels, objects, marks, statuses
as a table, what is in this change, what comes later, and what is still
open.

### 4. The corrections were about objects, actions, access and levels

The developer corrected the agent several times. Each correction changed
the model:

- Domain objects and what the map shows are different things. The
  Abschnitt is for access and has no place.
- "km 3 should be a poi so it can be found": a named place is a domain
  object, and a drawing is only shown.
- Orte live at a level above the Lage (global), and nothing global
  writes an ETB entry.
- "Wache" is a mark on an Ort, not its own object.
- The status "im Einsatz" is not FMS status 3. It is EULE's own, and
  status 3 belongs to the pair of Einheit and Einsatz, which starts with
  "alarmiert".
- "frei auf Wache" also writes an ETB entry, against the agent's
  suggestion.

Several corrections were about actions (what writes an ETB entry, what
starts a status), one about access (the Abschnitt), and one about the
level an object lives at.

Why: these are facts the developer knows from their work and can judge
in a line, once they are asked in the domain's words.

### 5. The domain's own words settled a word question

The developer gave the terminology of the Rettungsdienst Hamburg for the
statuses: reuse it, extend where it doesn't fit. The agent found that it
uses "Standort" for what EULE calls the Wache. That settled the word
question from observation 1.

Why: the people in a domain often have words already. Checking against
them finds a wrong word faster than asking about it.

### 6. The settled model changed the scope

The model replaced the kinds of places and the Standort of the Abschnitt
that had been designed, built and reviewed. The scope of the change was
cut again from it, and search became its own change.

Why: the model decides what a change has to build. Settling it after
the build costs a rebuild and a second scope decision.

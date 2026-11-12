# Evidence: drk-barmbek, 2026-11-11 to 2026-11-12

What we saw when one large change ran through the workflow on an existing
project. Each observation says what happened, where to look, and why, as far
as the sessions show.

## The project and the sessions

`~/Projects/drk-barmbek` is the web app and two Slack bots of a Red Cross
chapter: shift scheduling, stock and equipment checks. The change made the
app plan a multi-week event with several shifts per day. The developer
had it split into six steps. Each step had its own change file and branch,
merged back into one shared branch.

| Step | Session |
|------|---------|
| `backlog`, picking the next item | `276e4a4b` |
| `discover-change` and `design-change`, then the split into six steps | `4cc14c6e` |
| `build-change`, step 1 (a new table for who fills a position) | `58bb6866` |
| `accept-change`, step 1 | `49154c44` |
| `build-change` and `accept-change`, step 2 (data only) | `03c5d9ed` |
| `build-change` and `accept-change`, step 3 (a form) | `c5a2ea9e` |

Steps 4 to 6 ran later, in one session that ran `build-change` and then
`accept-change` for each step through subagents. That session is not read
here yet. The session logs are in
`~/.claude/projects/-home-jorgen-Projects-drk-barmbek/`.

## Observations

### 1. Nobody reviews or tries what the build changes after its report

In two builds, the developer answered the report's questions, and the
builder then built the answers and committed at once. Neither
`review-change` nor `try-change` saw that work.

- In step 2 the answers changed the migration, the part hardest to undo. They
  also added new rules: assigning a person deletes their opt-out, and moving
  or deleting a shift changes the sign-ups. The agent then went straight on
  to `accept-change` (`03c5d9ed`: "Ich setze die Antworten um: Einteilen
  löscht die Absage (zur Laufzeit und in der Migration) …").
- In step 3 the answers changed who can see a free-text comment. That is
  access-control code. They also changed what "signed up for a shift" means,
  which reaches Slack and the overview. While building it, the builder found
  a new consequence, which only it looked at (`c5a2ea9e`: "Wird eine Schicht
  zurückgezogen, die nur mitgedeckt ist, fällt die umschließende Schicht mit
  weg."). `accept-change` then ran no checks: "Es fehlte nichts, also habe
  ich keinen Code geändert und die Checks nicht neu laufen lassen."

Why: step 5 of `build-change` says to build what the developer settles, and
commit. It has no case for an answer that changes behaviour or a migration.
This is the same gap as kh-finder obs 6, there in `accept-change`. Now it is
seen in two skills and three sessions.

### 2. No skill covers splitting a change into steps

`design-change` produced one very large change. It only noted that the
change "lässt sich gut in Schritten bauen". Then three things went wrong
(`4cc14c6e`):

- **The developer had to ask for the split**: "Wie splitte ich den Change
  denn sinnvoll auf, damit der Kontext nicht voll läuft?"
- **The agent got the branches wrong.** It proposed putting all six step
  files on the main branch, and the developer corrected it: "Nein, wir nutzen
  dom-sanitaetsdienst als den Branch, auf den alles gemerged wird."
- **The agent decided alone while splitting.** Writing the step files meant
  writing new design sections. The agent made four decisions there, and told
  the developer only after the commit: "Beim Aufteilen musste ich ein paar
  Details festlegen, die wir nicht besprochen hatten."
  - One was a real choice, and the agent said so itself. Step 2 reversed it.
  - One contradicted what the developer had said earlier, about which column
    of the outside plan tells a person's qualification.
  - One was a rule that the build of step 6 did not enforce, so it went to
    the backlog.

There is a second gap: a step that changes only data cannot be tried. The
build report said "bereit zum Ausprobieren", and `accept-change` starts from
"The developer has tried the change". The developer said: "Naja, ausprobieren
kann ich das eigentlich erst ganz am ende." (`03c5d9ed`) By the time the
developer can try it, the migration is buried under later steps.

Why: `design-change` stops once the design is written. Splitting is treated
as clerical work, although it writes new design. The workflow assumes one
change file can be tried on its own. Related to 2026-11-05 open question 4
(branches) and to 2026-11-08 obs 1 (a builder fills gaps alone).

### 3. A decision nobody agreed to got firmer from one step to the next, this time about who can see what

In step 2, a comment on the schema said a free-text field on a sign-up is
"sichtbar für alle". Nothing shows that the developer agreed to this. In
step 3 the builder treated it as settled. To make the project's security
check pass, it widened the written rule so that every member saw the
comment, including two shared accounts (`c5a2ea9e`: "Ich habe ihn vorerst
für alle freigegeben. So stand es schon in Schritt 2 im DSGVO-Kommentar am
Schema."). The review caught it: "Diese Freigabe steht nicht in `## Decisions
that matter`." The developer then limited the comment to the planners and
the author.

The split in obs 2 is the same pattern: details the agent settled alone
became the change file of the next step.

Why: a later step reads what an earlier step wrote as agreed. This adds to
2026-11-09 obs 1 and 2026-11-08 obs 1. It is the first case about who can
see what, and the project's security check pushed the builder to write the
rule down.

### 4. `accept-change` loses things the build report left open

- **Open items are lost.** The step 3 build report listed open items. The
  user stand-in had marked them for the developer, for example that a
  comment typed before pressing "Absagen" is lost without a hint. The
  developer never answered them. `accept-change` put only the change file's
  "Could wait" on the backlog, so the open items are now in no file
  (`c5a2ea9e`). The review had warned: "Dieser Bericht ist der einzige Ort,
  an dem die Befunde stehen." In kh-finder (68ef4750), `accept-change` once
  asked about such items without being told to. Here it did not, so that
  does not hold without a rule.
- **The report hides where each decision now lives.** The step 2 accept
  report said only that every decision is held by the schema or a test. The
  developer had to ask: "Was passiert eigentlich mit den Decisions that
  matter?" (`03c5d9ed`). Only then did the agent list each decision with
  what holds it. It also said that one decision needed an ADR, because the
  code cannot show its reason.

Why: step 2 of `accept-change` names only "Could wait". Step 1 checks what
holds each decision, but the report does not have to show it.

### 5. The build fixed bugs that were there before the change, and broke something

The first user stand-in in step 1 reported problems with a shared person
picker, and said they "were the same on `main`, so this change didn't cause
them". The builder fixed them anyway, in a component that another field
uses too. The second review found that the fix broke that field: "This is a
regression. On main, every pick called `onChange`." (`58bb6866`)

Why: step 4 of `build-change` says "Fix what they found". It does not tell
bugs the change caused from older ones, which could go to the backlog. It is
also more evidence that the second round earns its place.

### 6. `discover-change` designed a data model based on guesses about the domain

During discovery the agent already proposed tables and fields. It guessed
how the shifts relate in time instead of asking: it thought they follow one
another, though the outside plan it had read showed times per position. It
read "one event per day" literally and built a series on it. In
`design-change` those guesses came back as tells with a single option, such
as "Wir rechnen den DOM nicht ab". The developer corrected three of them
(`4cc14c6e`):

- "Aber wenn die POSITION die Zeiten hat, wieso haben wir dann überhaupt
  noch Schichten? Das Modell verstehe ich nicht ganz."
- "Wir rechnen den DOM ab, aber als einzelnen Dienst. … Ob dann die
  Abbildung über "Serie" noch Sinn macht weiß ich nicht."

Why: `discover-change` says it designs nothing and asks instead of assuming.
The agent asked about the plan's columns, but not how the real event is
organised and billed. A tell that rests on a guess about the domain should
have been a question. This is the first evidence against the rule from
2026-11-05 obs 14. The tells did work as a safety net: all three guesses
were corrected in one reply, before anything was built.

### 7. Smaller ones

- **Known, seen again.**
  - The agent recommended the heavier option, and the developer said "Use
    the simplest approach" (`03c5d9ed`). Adds to kh-finder obs 1.
  - The report put two points under "needs your decision" that only mattered
    in a later step. The developer answered "As recommended" (`03c5d9ed`).
    Adds to 2026-11-09 obs 2.
- **A flow decision changed between rounds.** The user stand-in marked a
  form default "for the developer". The builder changed it anyway in its
  fixes. The second review then flagged the new default as not agreed
  (`c5a2ea9e`). Nothing was lost. Weak, but related to 2026-11-09 obs 2.
- **Unchanged behaviour reported as a decision.** The report listed keeping
  main's behaviour under "what I decided alone". The developer asked: "Ist
  das eine Änderung?" It was not (`58bb6866`).
- **The build did not say what comes next.** The developer asked:
  "jetzt käme accept-change oder was?" `accept-change` cannot be started by
  the model, and the report did not say to start it, or whether in a fresh
  session (`58bb6866`).
- **Viewing a mock-up cost a detour.** The browser tool blocks `file:` URLs
  and screenshots outside the repository. The agent served the folder over
  HTTP, and its later `pkill` killed its own shell (`4cc14c6e`).

## What worked

- **Cheap questions that need the developer's domain knowledge paid off in
  three sessions.** Each time an answer changed the plan. A question about a
  preselected shift showed that a sign-up for the whole day did not cover
  the shifts inside it (`58bb6866`, `03c5d9ed`, `c5a2ea9e`). This supports
  kh-finder obs 10, and argues against widening 2026-11-09 obs 2 too far.
- **The second round of review and try found serious bugs in every build.**
  It found a race that lost a sign-up, proven with a throwaway test. It found
  a member already assigned who could still withdraw through two other
  paths. And it found the regression in obs 5 (`58bb6866`, `03c5d9ed`,
  `c5a2ea9e`). Adds to kh-finder obs 4.
- **Earlier fixes held.**
  - The review asked about the rule beneath a unique index, not only about
    the index (2026-11-09 obs 1).
  - The user stand-in used a copy of the database (2026-11-08 obs 2).
  - `backlog` proposed sizes and waited when a build handed it an item
    (kh-finder obs 3).
  - Build reports kept to their three sections and listed no fixes
    (kh-finder obs 2).
- **`discover-change` started by itself on an open request**, unlike
  kh-finder obs 7. It logged into the real outside plan to see its
  structure, recommended the smallest step first, and raised an outside
  step: clearing an automated fetch with the plan's owners (`4cc14c6e`).
- **The project's security check worked as designed.** It forced the
  visibility of the comment into a written rule, which is what the review
  then caught (`c5a2ea9e`).
- **`backlog` and `accept-change` for step 1 ran cleanly**, with nothing for
  the developer to correct (`276e4a4b`, `49154c44`).

## What this suggests

Not yet agreed. For discussion.

- **Work built after the report goes through review and try again** when it
  changes behaviour, access or a migration (1).
- **Splitting a change is design work.** Something should own it: say how to
  split, where the branches go, and put the new decisions to the developer.
  It should also say what replaces trying a step that has no UI (2).
- **A later step re-asks what an earlier step settled alone**, at least when
  it is about who can see what (3).
- **`accept-change` also handles what the build report left open**, and its
  report lists each decision with what holds it (4).
- **The build sends bugs that were already there to the backlog** instead of
  fixing them in the change (5).
- **A tell that rests on a guess about the domain becomes a question** (6).

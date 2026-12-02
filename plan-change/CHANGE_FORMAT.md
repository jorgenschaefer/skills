# Change file format

`changes/YYYY-MM-DD-<slug>.md`. It holds what was agreed for one change, so it
can be built and checked. It is deleted when the change is done, so nothing in
it is read later as a rule. Git history keeps it.

```markdown
# <Title>

## Problem
<What is wrong, in the user's words, and one real instance.>

## Approach
<The general direction chosen. Also considered: <the others, one line each>.>

## Findings
- <What was found>, not <what one could have assumed>.

## Domain
<What the change adds to the domain or changes in it, in the shape of the
Domain, Rules and Words sections of docs/product.md: objects, actions, who
may see and do what, rules and words, under a heading per bounded context
when there is more than one.>
Open: <what is not settled yet>

## Journeys
### <The journey, in the user's words> (new | changed | removed)
<Who does it, the actions they take in order, and what they see at the
end. For a changed one: which steps change, and how.>

## Architecture
<What is costly to change behind the screen: the data, what is sent to other
systems, how access is held, the building blocks.>
### Lasting
<What still holds after the change. See below.>

## UI
<What is costly to change on the screen: how the user moves through each
journey, the pages, the design system. Links to the mock-ups in changes/.>
### Lasting
<What still holds after the change. See below.>

## Decisions that matter
- <the decision> - held by <the code | a test of what | structure: what | docs/adr/NNNN-<slug>.md | docs/architecture.md>

## Later
- <what was named but belongs to a later change> (sure | maybe)
```

`plan-change` writes it in four parts. The problem part writes Problem,
Approach, Findings and Later. The domain part writes Domain and Journeys,
and adds to Later. The architecture part writes Architecture, and the UI
part writes UI. Both add to Decisions that matter: every decision they told
or asked, each with what holds it after the change file is gone.

Each section is written, even when a part found nothing. It then states
the claim the developer confirmed, in a line, such as "None: uses the workout
and its sets as they are." The builder reads the claims, and the
reviewers can question them.

**Findings** holds what was found while discovering the problem, each
as the finding and the assumption it replaces. The domain part builds on
findings about the real world, such as "exercises are shared by all
athletes, not kept per athlete", and the architecture and UI parts on those about
qualities, such as "on a phone in the gym, not at a desk". It also holds
constraints, such as "shifts come from the rota system, not a list of our
own". Any step that hears of a constraint adds it here.

**Later** holds what was named but belongs to a later change: later goals,
parts of the domain, and what could wait. Mark what the developer called
sure or maybe. The architecture part allows for what shapes a decision now, and
`accept-change` puts the rest on the backlog.

**Domain** uses the words of docs/product.md, and says only what the change
adds or changes. Nothing in it is about tables, screens or code.

**Journeys** use the words and the level of docs/product.md: the way it goes
when nothing fails, as the actions of the Domain section, without screens
or fields. `accept-change` moves them, and the Domain, into docs/product.md.

**Lasting**, under Architecture and under UI, holds what will still hold
after the change, as the developer agreed it. Each section of
docs/architecture.md that the change adds or changes is given in full,
under its heading. Each new ADR is given in full, numbered `NNNN`, with the
number of the ADR it replaces. Leave a Lasting out when the part has
nothing that lasts. `build-change` makes docs/architecture.md and
`docs/adr/` match each Lasting, word for word, before it builds anything,
and gives each new ADR its number.

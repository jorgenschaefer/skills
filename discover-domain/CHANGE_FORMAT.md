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

## This, not that
- <What was found>, not <what one could have assumed>.

## Domain
<What the change adds to the domain or changes in it, in the shape of the
Domain section of docs/product.md: objects, actions, who may see and do
what, the rules, and words, under a heading per bounded context when there is more
than one.>
Later: <what was named but belongs to a later change>
Open: <what is not settled yet>

## Journeys
### <The journey, in the user's words> (new | changed | removed)
<Who does it, the actions they take in order, and what they see at the
end. For a changed one: which steps change, and how.>

## Design
<What is costly to change: how the user moves through the task, the design
system, the data. Links to the mock-ups in changes/.>

## Decisions that matter
- <the decision> - held by <the code | a test of what | structure: what | docs/adr/NNNN-<slug>.md>

## Could wait
- <item> -> backlog
```

`discover-change` writes Problem, Approach, This not that and Could wait.
`discover-domain` writes Domain and Journeys, and adds to Could wait.
`design-change` adds Design and Decisions that matter: every decision it
told or asked, each with what holds it after the change file is gone.

Each section is written, even when a step found nothing. It then states
the claim the developer confirmed, in a line, such as "None: uses the workout
and its sets as they are." The builder reads the claims, and the
reviewers can question them.

**This, not that** holds what was found while discovering the problem, each
as the finding and the assumption it replaces. "Exercises are shared by
all athletes, not kept per athlete" goes to the domain; "on a phone in the
gym, not at a desk" goes to the design. So does a constraint, such as
"shifts come from the rota system, not a list of our own". Any step that
hears of a constraint adds it here.

**Domain** uses the words of docs/product.md, and says only what the change
adds or changes. Nothing in it is about tables, screens or code.

**Journeys** use the words and the level of docs/product.md: the way it goes
when nothing fails, as the actions of the Domain section, without screens
or fields. `accept-change` moves them, and the Domain, into docs/product.md.

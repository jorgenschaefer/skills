# Architecture format

docs/architecture.md in the project. It describes the target structure of the
system: what each change is built towards. Parts of the target may not be
built yet. It is kept up to date with the current target, without history.
Git history and the ADRs keep that.

The sections are the arc42 headings, in arc42 order. Leave out a section that
has nothing to say. Don't write "None". Section 9, the decisions, is always
left out: they are in docs/adr/, and a second list would drift from it.

```markdown
# Architecture: <system>

## 1. Introduction and goals
<What the system is for, in a few sentences. The quality goals, ranked, three
to five, each with a scenario that makes it concrete. The stakeholders and what
each expects.>

## 2. Constraints
<What the team cannot change: law, budget, systems that must be used.>

## 3. Context and scope
<Who uses the system and which outside systems it talks to. What crosses the
boundary, in both directions.>

## 4. Solution strategy
<How the basic choices fit together to reach the quality goals, in a few
sentences. The choices themselves are ADRs: name their numbers, don't restate
them.>

## 5. Building block view
<The bounded contexts as top-level building blocks: what each is responsible
for, what it offers the others, and the context map. Below that, only the
levels the next steps need.>

## 6. Runtime view
<How the building blocks work together in the few scenarios that matter
most.>

## 7. Deployment view
<What runs where.>

## 8. Cross-cutting concepts
<Security, persistence, error handling, how parts talk to each other: each
concept that applies across the system.>

## 10. Quality requirements
<Further quality scenarios, beyond the goals in section 1.>

## 11. Risks and technical debt
<What could go wrong, and what is still open.>
```

Section 12, the glossary, is left out too: the domain's words are in
docs/product.md, in the format of `PRODUCT_FORMAT.md`. The architecture uses
them.

Each rule the architecture sets, wherever it is written, ends with what holds
it:

```markdown
- <the rule> - held by <the check> | held by the reviewer
```

A check is the default, even before it is built: the first change that touches
what the rule covers builds it. "The reviewer" is only for a rule no check can
hold.

The headings stay as they are here. The content is in the language the
developer talks.

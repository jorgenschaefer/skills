# Architecture skill

## Problem
Large new software, such as an Einsatzleitsystem (a dispatch system), needs a
long-term architecture that each step is built towards. No skill designs it
today. `design-change` and `discover-change` decide structure one change at a
time, and nothing looks at the system as a whole. We have not built software
this big with the skills yet, so there is no test run to point to. The
developer also wants to practise architecture work for the iSAQB CPSA-F.

## Approach
A new skill that the developer always starts themselves. It designs the
architecture with iSAQB CPSA-F methods, including domain-driven design, and
creates and updates `docs/architecture.md`. The file describes the target
structure. It uses arc42 headings and fills only the sections that have
something to say: goals and constraints, context, the domain model with its
bounded contexts as top-level building blocks, their interfaces, key runtime
scenarios, deployment, concepts across the whole system, and a glossary of the
domain's words. Decisions go into `docs/adr/` as they do today. Rules in the
file are held by checks that fail the build where possible, such as allowed
dependencies between contexts.

On each design question, the developer gives their answer first. The agent
then shows its own, explains the difference with the iSAQB concept behind it,
and the developer decides. The developer can say "just propose" for questions
they don't want to practise.

Three skills get small hooks:
- `discover-change` and `design-change` read `docs/architecture.md` if it
  exists, and use its words.
- They suggest the architecture skill when a change affects the structure of
  the whole system: a new bounded context or a change in how contexts relate,
  a new outside system, a new kind of user, or a new quality goal. If the file
  does not exist, they suggest creating it. If it does, they suggest updating
  it.
- `review-change` checks the diff against the file.

`docs/workflow.md` and the README name the new skill. The skill is written in
English, with German iSAQB terms where those are usual.

Also considered:
- The new skill only, with the hooks added after the first real run.
- The new skill also splits a large system into steps to build one after
  another.

## Design
What is costly to change here is the contract between the skills and the
projects that use them. Once projects have an architecture file, every skill
that reads it, and every project that holds one, depends on its path and its
headings.

- The skill is `design-architecture`, started only by the developer
  (`disable-model-invocation: true`).
- The file lives at `docs/architecture.md` in the project. Its sections are
  the arc42 headings, in arc42 order. A section with nothing to say is left
  out, not filled with "None". The format goes in a format document beside
  the new skill. Only this skill writes the file, so only it needs the
  format.
- Each rule in the file names what holds it: a check that fails the build,
  or "the reviewer" where no check can hold it. This mirrors "held by" in
  `design-change`.
- Decisions go to `docs/adr/` in the existing ADR format. The new skill gets
  its own copy of `ADR_FORMAT.md`, because a skill only sees its own
  directory.

Note for the builder: `tests/no-dangling.sh` checks every backticked path in
a skill against this repository. A backticked path to the architecture file
inside a skill will fail it, so either write the path differently or teach
the test to tell project paths apart.

## Decisions that matter
- Skill name `design-architecture`, started only by the developer - held by
  the code (directory name and `disable-model-invocation`)
- Path `docs/architecture.md` with arc42 headings in arc42 order, empty
  sections left out, and section 9 always left out because the decisions
  are in `docs/adr/` - held by the code (the format document in
  `design-architecture`, and the hooks in `discover-change`,
  `design-change`, `build-change` and `review-change`)
- Each rule in the file names what holds it: a check, or the reviewer - held
  by the code (the format document)
- On each design question the developer answers first, then the agent shows
  its version - held by the code (the skill)
- Architecture decisions go to `docs/adr/` in the existing ADR format - held
  by the code (a copy of `ADR_FORMAT.md` in the new skill)
- The file is reviewed in a fresh context before the developer sees it:
  first for detail that will go out of date, then for gaps, then against
  iSAQB CPSA-F and DDD - held by the code (`REVIEW.md` in the new skill)
- The architecture serves maintainability and the decisions that are hard
  to undo; practising is a way of working, not its purpose - held by
  `docs/workflow.md`

## Could wait
- Splitting a large system or change into steps that can be built and tried
  one after another (drk-barmbek, observation 2) -> backlog

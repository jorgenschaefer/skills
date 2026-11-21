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

## Could wait
- Splitting a large system or change into steps that can be built and tried
  one after another (drk-barmbek, observation 2) -> backlog

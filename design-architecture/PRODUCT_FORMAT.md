# Product format

docs/product.md in the project. It says what the software does today, for
whom, and in which words. An agent arrives knowing nothing about the project,
and this file is where it learns what the software is for. It describes what
is built, not plans: plans are in change files and docs/architecture.md. It
changes when a change is accepted, and when the architecture names the
domain's words.

Keep it short, under about 300 lines, so it is read in one go. Say what the
user wants and what they see, not how the screen does it: "signs in with
their PIN", not "taps the green button". Leave out what changes when the code
changes, such as field names, error messages and screen layouts. The code and
its tests hold those.

```markdown
# <Product>

## Users
<Each kind of user: who they are, what they want to get done, and where they
use the software, such as a phone outdoors with a weak network.>

## Domain
### <Bounded context, only when there is more than one>
Objects:
- **<object>**: <what it is in the real world>. Belongs to <object | nothing>.
  <What it holds, and what it cannot exist without.> States: <state>, <state>.

Actions:
- **<action>**, by <who>: <what it changes among the objects, and what it
  records>.

Who may see and do what:
- <kind of user>: sees <which objects, and whose>; does <which actions>.
  - held by <a test of what | structure: what>

## Journeys
### <The journey, in the user's words>
<Who does it, the actions they take in order, and what they see at the end.>
Held by <the end-to-end test> | no test yet

## Rules
- <A rule of the domain the users rely on.> - held by <a test of what | structure: what | the code>

## Words
- **<word>**: <what it means>. Not: <other words for the same thing>.
```

**Domain** is what the software models: the objects of the real world,
the actions that change them, and who may see and do what. Each object and
action in a line or two, in the domain's words, not as tables or screens.
"Belongs to" says where an object lives: a set belongs to a workout, an
exercise to nothing, because it outlives every workout. What the software
only shows, such as a chart of progress, is not an object. Who may see and do
what is harm hard to undo when broken, so each line names what holds it.

**Journeys** are the tasks the software is for, usually five to fifteen. Each
is the way it goes when nothing fails. Errors and unusual cases are held by
tests, not described here.

**Rules** are the domain's rules that do harm hard to undo when broken, such
as "a closed operation accepts no new reports". Not input checks, and not
how the code works.

**Words** are the domain's words. The people and the code use them for the
same things. Where a word means something different in different bounded
contexts, put each context's words under a `###` heading of its own.

Leave out a section that has nothing to say. The headings stay as they are
here. The content is in the language the developer talks.

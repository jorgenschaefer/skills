# Jorgen's agent skills

**A way to build software with AI agents in which the developer makes the decisions that matter.**

These are skills for [Claude Code](https://claude.com/claude-code) and other AI agents. Together they
take a change from the first idea to the finished, tested result.

AI agents write code fast. So the bottleneck is now the developer's attention: nobody can check
everything an agent does. These skills spend that attention on decisions that are hard to undo, and
leave the rest to the agent.

## How a change is made

| Step | What the agent does | What the developer does |
| --- | --- | --- |
| **Plan** (`plan-change`) | Looks for the real problem, asks about the domain, and proposes an architecture and clickable mock-ups | Confirms each part |
| **Build** (`build-change`) | Writes the code and the tests in a fresh session. One agent then reviews the code, another uses the app like a real user, and the problems they find are fixed | Decides what is hard to undo |
| **Try** (`human-review`) | Shows on one page what is risky or surprising in the change | Tries the change |
| **Accept** (`accept-change`) | Checks the last fixes and updates the documentation | Merges the branch |

## The ideas behind it

- **Only decisions that matter go to the developer.** What matters is harm that is hard to undo, such
  as lost data or leaked information.
- **Fresh eyes check the work.** The reviewer does not know how the author was thinking. So it sees
  mistakes that the author cannot see.
- **An agent tries the software first.** It uses the app like a real user before the developer spends
  time on it.
- **The skills change because of evidence.** When a run goes wrong, I write down what happened and
  improve the skill. One example is
  [a test run that took far too long](docs/evidence/2026-12-05-eule-try-change.md).

[The manifesto](docs/manifesto.md) explains the ideas, and [the workflow](docs/workflow.md) describes
every step.

I use these skills in my own projects. A public example is
[einsatz](https://github.com/jorgenschaefer/einsatz), an app for managing medical service operations.

## Install

```bash
npx skills add jorgenschaefer/skills                # all skills
npx skills add jorgenschaefer/skills@<skill-name>   # one skill
```

## Available skills

- **`accept-change`**: wrap up a change the developer has tried and accepted: review and try
  what changed after the build, check that each decision that matters is held by something,
  update `docs/product.md`, backlog what could wait, and delete the change file. **Typed**:
  start it with `/accept-change` once the change solves your problem.
- **`backlog`**: add to, extend or pick from the project's backlog in `changes/backlog/`.
- **`build-change`**: build a change from its change file, check it with a fresh review and a
  user stand-in, fix what they find, and report only what needs the developer. **Typed**:
  start it with `/build-change` in a fresh session once the change is planned.
- **`git-commit-message`**: write a commit message that follows the repository's conventions.
- **`human-review`**: write a local HTML page that shows the developer only what in a change
  they should look at themselves: what it seems to do, what is hard to undo or surprising, and
  what to try. It reads only the code, in a fresh context. **Typed**: start it with
  `/human-review`, before you try a change.
- **`learn-from-sessions`**: read a project's sessions since the last run, and propose what
  should change in the project or, as evidence, in these skills. **Typed**: it only runs when
  you type `/learn-from-sessions`, in the project's repository.
- **`nextjs-project-setup`**: set up a TypeScript / Next.js project the way this developer
  sets them up, including the database, the login and the journey tests, with templates for
  Drizzle and tested templates for three kinds of users.
- **`plan-change`**: plan a change with the developer before it is built, until the change file
  holds all of it and the developer agreed to every section. Four parts, each filled in its own
  way: the real problem and an approach, by brainstorming; the domain and the journeys, one
  question at a time; the architecture behind the screen, with iSAQB CPSA-F methods and
  domain-driven design; and the UI, with clickable mock-ups. A fresh review and a stop after
  each part, and each part is committed only once the developer confirms it. The first step
  of every change.
- **`propose`**: sharpen an idea of any kind with a partner who is on your side but critical,
  until a paragraph or two says the whole idea. **Typed**: start it with `/propose` and the
  idea.
- **`refactor-repository`**: find where a whole repository is more complex than it needs to
  be, in a fresh context: copies that change together, code that is hard to understand, code
  for features that are not coming, detours, and modules that keep changing together in the
  git history although they live apart. Discusses the findings with the developer, and writes
  a change file that `build-change` builds. Changes nothing the user sees.
- **`review-change`**: review code in a fresh context and find what is wrong with it: bugs, ways
  someone can see or do more than they should, and code that makes future changes hard.
- **`try-change`**: use a change on the running software as a real user would, in a fresh
  context, look at what it shows, and report what a user would trip over or could not read.
- **`upgrade-dependencies`**: upgrade npm dependencies one step at a time, green after each.
  **Typed**: it only runs when you type `/upgrade-dependencies`.

## Working on this repository

`docs/evidence/` holds one file per test run: what was observed, and where in the session logs to
look. `docs/reference/` holds outside material, such as a summary of Anthropic's AI-native SDLC
playbook.

A skill installs alone and cannot read a sibling's directory, so a file two skills need is
copied into each.

### The sync

`./sync.sh` links every directory here that holds a `SKILL.md` into `~/.claude/skills`, so
editing a skill in this repository is editing the one a session reads. Then it removes the
links that no longer resolve, because a renamed skill leaves one behind, and a dangling link
fails silently: the agent reads nothing and carries on. It only ever removes symlinks. The real
directories in there are skills from elsewhere, and this is not their owner.

### The tests

`./test.sh` checks that every script passes `shellcheck`, that no skill points at something
that is not there, and what `sync.sh` does.

## License

[MIT](LICENSE)

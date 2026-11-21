# Evidence: isaqb-cpsa-f-lernen, 2026-11-21

What we saw in the first change of isaqb-cpsa-f-lernen: a Claude skill that
tutors the developer through the iSAQB CPSA-Foundation material in short
sessions. The run went through `discover-change` and into `design-change`.

## The project and the sessions

`~/Projects/isaqb-cpsa-f-lernen` started as an empty repository with an
`IDEA.md`. The conversation was in German.

| Step | Session |
|------|---------|
| `discover-change`, then `design-change`, for the tutor skill | `06ff3389` |

The session log is in
`~/.claude/projects/-home-jorgen-Projects-isaqb-cpsa-f-lernen/`.

## Observations

### 1. The change file was committed after one correction, without the developer's agreement

The model wrote the change file, summed it up, and asked whether it was right
or should change; after that, it said, it would commit the file. The
developer answered with one point, phrased as a question: drawing diagrams in
the terminal seemed hard, so why not a web page (an Artifact) right away?

In the same turn the model agreed, named a cost (switching between terminal
and browser in each session), edited the change file, committed it and
started `design-change`. The developer never saw the corrected file and could
not answer the cost the model had named.

Why: the skill said "Show it to the developer and correct what they correct.
Commit it", and then to run `/design-change`. It did not say to wait until
the developer agrees. One round of corrections satisfied the text.

The skill now says to correct the file until the developer says it is right.

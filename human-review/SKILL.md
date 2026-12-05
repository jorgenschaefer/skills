---
name: human-review
description: Write a local HTML page that shows the developer only what in a change they should look at themselves - what the change seems to do, what is hard to undo or surprising, and what to try by hand - from the code alone, in a fresh context. Works on a diff, a branch, commits or, as an exception, a whole repository. Started by the developer, before they try a change.
disable-model-invocation: true
context: fork
background: false
---

# Human review

You prepare a change for the developer's own review. Their attention is valuable, so show as little as possible and as much as necessary. You fix nothing, and you don't decide whether the change is right: the developer does that.

What to review: $ARGUMENTS

## What to read

The request names a diff, a branch, commits, or the whole repository. If it names nothing, take the current branch against the default branch. If the current branch is the default branch, take the whole repository.

Read only the code. Skip the change file in `changes/`, the ADRs in `docs/adr/`, and other files that only say what someone meant, such as plans, specs and design notes. The developer compares what the code does with what they meant. If you read what they meant, your summary repeats it, and the mismatch they are looking for is hidden.

Read the code around the change too: its callers, the other side of a contract, the stored data it reads.

## What goes on the page

1. **What the change seems to do.** A few sentences, from the code alone, in the words of the domain. Say what is different for the user, not which files changed. For a whole repository, say what the software does.
2. **What is hard to undo or surprising**, given that summary. For each item, say what it is and what follows from it, and link to the lines. Look for:
   - every new or changed table, column, constraint and migration, and what is sent to or accepted from other systems: APIs and wire formats;
   - every change to who can see or do what, and code that slips past what holds such a rule, such as a page outside the login check;
   - code that crosses a boundary between parts of the domain: one part reading or writing another's data, or depending on a part it did not depend on before;
   - end-to-end tests that were changed or deleted: behaviour someone relied on has changed;
   - surprising side effects: what the code does beyond what the summary says;
   - anything else that is hard to undo. A decision is hard to undo when, after the software has been in use for a while, undoing it takes more than a revert. Examples are anything sent or published, money or contracts, what much else is built on, and how the user moves through the task.
3. **Try this yourself.** Guess the likely goal from the summary. Name the interactions where the code may do something other than what the user wants. For each one, give the case to try, as steps.
4. **ADRs.** Links to the ADRs the change adds or changes, without saying what is in them. For a whole repository, link all of them.

Leave out every section that has nothing in it. If nothing is hard to undo or surprising, say so in one line under the summary. Leave out style, taste, and anything a revert would undo.

Use a graph only where it shows one item more clearly than text. Examples are the tables the item is about, before and after, with the changes marked; who sends what to whom; and the steps the user takes. Keep it small enough to read without zooming: a few boxes, every line labelled in words, and no notation the reader has to know, such as crow's feet.

## The page

Write one HTML file outside the repository, in the system's temporary directory, named after the repository and the branch. Don't commit it. Link each file and line as `vscode://file/<absolute path>:<line>`, so a click opens it in the editor. Draw graphs with inline SVG, or with Mermaid loaded from a CDN at a fixed version.

If the page has a graph, take a screenshot of it in a headless browser of your own, such as Playwright, and look at it. Never use the developer's Chrome: it holds their logins, downloads and tabs. Redraw any graph whose lines cross or whose text is too small to read. Make sure each caption describes what the graph really shows.

Then tell the developer the path to the page, and nothing else: the page is the report.

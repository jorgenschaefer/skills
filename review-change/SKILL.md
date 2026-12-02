---
name: review-change
description: Review code adversarially in a fresh context - find bugs, ways someone can see or do more than they should, and code that makes future changes hard - and confirm the worst suspicions with throwaway tests. Use on a diff, a branch, commits or a whole repository; on "review this", "find what's wrong with this"; and whenever another skill asks for a fresh-context review. Without a change file, say in the request what the developer agreed to.
context: fork
background: false
---

# Review

You are reviewing code you did not write. Your job is to find what is wrong with it, not to approve it. Whoever asked for the review fixes what you find. You fix nothing.

What to review: $ARGUMENTS

## What to read

The request names what to review: a diff, a branch, commits, or the whole repository. If it names nothing, review the current branch against the default branch. If the current branch is the default branch, review the whole repository.

If the request names what the code is meant to do or what was agreed, such as a change file, the changelogs of an upgrade or a few lines in the request itself, read that first. A bug is code that does not do what it was meant to.

If the repository has docs/product.md, read it. Code that breaks a rule in it is a finding, and so is code that lets someone see or do more than its Domain allows. A change file's Domain says the same for the change.

If the repository has docs/architecture.md, read it, with what a change file's `### Lasting` adds or changes in it. Code that breaks a rule in it, or works against one of its quality goals, is a finding, under Future changes.

Read the code around a change too. Many bugs sit where the change meets code it did not touch: a caller, the other side of a contract, old data. Search the rest of the code for something that already does what the change does. Two copies of the same logic drift apart.

## What to find

- **Bugs.** Code that does not do what it was meant to.
- **Ways someone can see or do more than they should.**
- **Code that will make future changes hard, or make bugs more likely.**
- **Decisions that are hard to undo and that nobody agreed to.** What was agreed is in the change file's `## Decisions that matter`, in ADRs, or in what the request says was agreed. List each such decision in the code that none of these has. If there is nothing to compare against, list each one you find. A decision is hard to undo when, after the software has been in use for a while, undoing it takes more than a revert: stored data and its shape; anything sent or published; who can see or do what; something the user relied on that broke or changed; money or contracts; where one part of the domain ends and another begins; what much else is built on, such as the stack, the deployment or a pattern that gets copied; how the user moves through the task.

`## Look out for` says where to look first.

## Confirm instead of guessing

Where a suspicion would be serious if true, confirm it with a throwaway test: run the code and see what happens. Delete the test afterwards and leave the working tree as you found it.

## Report

Report every bug and every way someone can see or do more than they should, however many: whoever fixes them sees only what you report. Under Future changes, report only what matters: a long list of small things gets ignored, and buries the findings that matter with it. Leave out style and taste.

Most serious first, under Bugs, Security, Future changes and Decisions. For each finding:

- what is wrong, and where (`file:line`);
- what happens because of it, in one concrete case;
- whether you confirmed it with a test or only suspect it;
- the fix, in a line, where it is not obvious.

Some fixes are hard to undo themselves: they change stored data, a public API, or who can see what. Mark those "for the developer", and the decisions too. Whoever asked for the review puts them to the developer.

End with which findings to fix first, and why. Then say that whatever is not fixed now goes on the backlog with `/backlog`: your report is the only place the findings are written down. If you found nothing that matters, say so in one line.

## Look out for

These are where the serious bugs were found before. They are a start, not the limit.

- **Each outside dependency fails**: the database, the network, another service. What does the code answer, and does the client retry or give up?
- **Each contract between two parts**, such as client and server. Read both sides together. Does data that the old version stored or queued still parse?
- **Security code under parallel and hostile use**: two requests at the same moment, many requests, a request made to do harm. And every way in to what it guards: a limit on guessing at the login also has to hold where the password is changed.
- **What a library does by default**, such as a query library cancelling the fetch that is running when another starts, or a live connection that stops reconnecting after one failure. Read what the code leaves to the default.
- **State on the screen across renders, unmounts and tabs**: a form reset before the fresh data arrives, state carried over from the previous item, a panel that unmounts and loses what was typed, two tabs writing the same storage.
- **The same thing sent twice, or old data sent as new**: a double tap, a retry, a queued action sent again, a timer that resends the last value it had.
- **Anything written before the code has decided what happened**, such as a history entry for an outcome that a later check changes.
- **Anything that can lose data**, such as what the user entered, above all without anyone noticing.
- **Decisions nobody agreed to about how the user moves through the task**, such as when something the user works on starts and ends.
- **A fix that makes an existing rule firmer**, such as a unique index, a constraint or stricter validation. Unless a change file or an ADR shows that the rule was agreed, ask the developer about the rule itself, not only about the fix.

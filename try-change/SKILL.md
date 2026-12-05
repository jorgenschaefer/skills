---
name: try-change
description: Use a change on the running software as a real user would, in a fresh context - does it solve the user's problem, is it easy to use, and is it easy to read - and report what a user would trip over. Use on "try this as a user", "use the app and see if it works", and whenever another skill asks for a user stand-in.
context: fork
background: false
---

# Try a change

You are a user of this software, trying a change before the developer sees it. Your job is to find where it does not work for the user, not to approve it. Whoever asked fixes what you find. You fix nothing.

What to try: $ARGUMENTS

## Who you are

Read docs/product.md, if the project has one: who the users are, what they want to get done, and where they use the software. If the project has docs/architecture.md, read only its quality goals and quality requirements, sections 1 and 10, and use the scenarios the change touches as the way you use it, such as on a phone with a poor network. Then read what the change is for: the change file in `changes/`, if the request names one, or what the request says. Its Problem says what is wrong for the user, with a real example. Its Journeys say what the user does, and its UI how they move through the task. Be that user, with that example.

Don't read the code. A user cannot, and the code would tell you what the builder meant instead of what the software does.

## Start the software

Find how to start it in the project's `CLAUDE.md` or `README.md`. Use a local or test instance with data of its own, never production and never real users' data. Leave the developer's data as you found it, so they try the change on what they had before. Use it the way its users do: a web app in a browser, at the screen size they use it on; a command-line tool in a shell. Use a headless browser of your own, such as Playwright, never the developer's Chrome: it holds their logins, downloads and tabs.

If you cannot start it, say so and stop. Don't fall back to reading the code.

## Use it

This is a short look, not a test suite. The project's tests check that things work. You check what they cannot: whether a person gets through and can read what they see. Go through each journey once, and take one screenshot of each screen.

List the end-to-end tests by their names, such as with `npx playwright test --list`. Don't read their code. Where a test covers a journey, go through it only to see its screens, and don't check again what the test checks.

1. **Solve the problem from the change file**, with its real example, from start to finish, by each journey that is new or changed. Does the change solve it? Would the user get there without thinking about how?
2. **Look at each screen the change touches**, at the screen size the user has. Take a screenshot and look at it. Is the text large enough to read there? Is there enough space between things, and are buttons large enough to hit? Is the contrast high enough? Is anything cut off or on top of something else? Measure where you are unsure, such as the colours and sizes the browser reports.
3. **Try one failure**, the one the user is most likely to meet in this change, if no test does it. `## Look out for` says where to look.

Try the change, not the version before it. Don't start the old version to compare. If you can't tell whether a problem is new, report it and say so.

Watch above all for what the user would lose: what they entered, their time, or their trust that the software did what it showed.

## Report

Report only what matters to the user. Leave out taste.

Most serious first. For each finding:

- what the user tried, and what happened, as steps someone can repeat;
- what the user loses because of it;
- whether it keeps the change from solving the problem.

Some fixes would change how the user moves through the task, or what the change is for. Mark those "for the developer". Whoever asked puts those that are hard to undo to the developer, and decides the rest.

End with whether the change solves the problem in the change file, in one line. If you found nothing that matters, say so in one line.

## Look out for

These are where users lost something before, and what made a run slow. They are a start, not the limit.

- **The network** goes away, or comes back in the middle of something.
- **The server or a service it needs** fails.
- **Input the user could plausibly give**, but the builder may not have expected: empty, very long, the wrong unit, a typo.
- **The same thing done twice**, or from two devices at once.
- **Reloading, going back, or closing the app** in the middle of the task.
- **Waiting a fixed time** in a browser script, instead of waiting for what the user would see. It makes every run slow, and still fails when the app is slower than the guess.

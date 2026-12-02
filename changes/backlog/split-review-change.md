---
effort: L
value: L
---

# review-change misses bugs that a split review finds

One `review-change` reads the whole change in one context. On large changes it misses whole classes of bugs, and they are the same classes every time. On `stack-nextjs`, three runs of `review-change` reported about five findings each. Then `/code-review max` confirmed more than 15 important bugs, most of them in the client code: a form that shows the state from one save earlier, a timer that sends an old GPS fix as fresh, a live stream that never reconnects, a second tap that sends the next status, text lost when a panel unmounts, and unlimited guessing of the old password where the login is rate-limited (`docs/evidence/2026-11-24-stack-comparison.md`, obs 4). The original EULE showed the same (`a4220c4f`).

The evidence file names why: one reviewer spends its depth on the server's domain logic, and the client gets little reading. `/code-review max` splits the work into finders per area and per lens, and then lets one verifier per candidate try to reproduce it.

The developer's first idea was one agent per goal of the manifesto. We dropped it: a utility agent would still read the whole change in one context, and usability is what `/try-change` checks by using the software. What was discussed instead:

- finders per area, such as the server's domain logic, its HTTP layer and the client, each looking for bugs and security problems in its own area and reading the others only where they meet it;
- one security agent across all areas, for every way in to each guard and for parallel and hostile use;
- one agent for future changes and decisions nobody agreed to, against `docs/architecture.md` and the change file;
- one verifier per serious suspicion that tries to reproduce it.

Today the split by area exists only in `build-change`, for a change too large for one reviewer (`build-change/SKILL.md:64`). In eule each area found different bugs (`docs/evidence/2026-11-29-eule.md`, obs 3).

Risks seen so far:

- `review-change` is a forked skill (`review-change/SKILL.md:4`). Whether a fork can start agents is not checked. In eule, wrapper Agents called the skill without arguments, and six reviews ran instead of three (obs 3).
- Parallel reviewers share one working tree and one test database. One saw another's throwaway test, and a throwaway journey test dropped the shared test database while another session used it (obs 3 and 4). `try-change` already uses its own port and database.

Related: `whole-repository-review-before-accept.md` asks when a whole-repository review runs. This item asks how a review reads the code.

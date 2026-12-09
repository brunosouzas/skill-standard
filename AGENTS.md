# skill-standard: project context

A public format standard for agent skills (frontmatter, names, descriptions, relations, rules files, agents, plugin marketplaces, structure), as versioned text plus examples. [stackledger](https://github.com/brunosouzas/stackledger) checks it and pins a version. Owner: Bruno Souza. See [README.md](README.md) and [SPEC.md](SPEC.md).

## Technology

Stack: Markdown, YAML, POSIX shell
Standards: none
Delivery: E reference
Integration branch: `main`
Data: none
Spec: none: every change takes the small path
Tracker: Linear brunosouzas, team SW, label plugins
Approver: brunosouzas
Docs: README.md, SPEC.md, CHANGELOG.md, examples/README.md, AGENTS.md
Article: none

- Build: not applicable
- Test: `scripts/check.sh` (Node.js 22.12 or later; it runs `npx @brunosouzas/stackledger` on every example, `STACKLEDGER_VERSION` chooses the release)
- Run locally: not applicable
- Deliver and verify: a merge into `main` publishes nothing; a version is a git tag `vX.Y.Z` created only after Bruno's yes, with its CHANGELOG entry; stackledger pins a tag in its own repository

## Rules for this repository

- Repository text is in English.
- The scope is the **format** of skills. The review and versioning process of skills is out of scope, and so is any private skill's content.
- Every rule in `SPEC.md` has an ID, a level in RFC 2119 words, a `Why:` and a `Status:` line, `checked by stackledger X` or `not checked yet`. A change to a status is made together with its example and a green `scripts/check.sh`. Why: a status that nothing tests goes stale.
- A rule ID is never reused and never changes meaning inside a major version; a dropped ID goes under Retired IDs. Why: reviews and checkers cite IDs.
- Every rule family has a valid and an invalid example in `examples/`, and an invalid example breaks one rule only (its folder name starts with the rule's ID). A rule the tool does not check gets an `unchecked` example where a snapshot of files can show it, so the gap is visible.
- Examples are fictitious (company Northwind, people with no real name). No real skill, catalogue, host, account or path of a real machine (`/Users/username` only). Why: the standard is public and covers private skills; its examples must not leak them.
- The relation keys are `skill-standard-*`; the legacy `stackledger-*` keys are described only under Transition. Do not change this without Bruno.
- A new version is released only with Bruno's yes: bump the version line in `SPEC.md`, move the CHANGELOG entry from Unreleased, then tag.

# skill-standard

A format standard for agent skills: one way to write the frontmatter, names, descriptions, relations, rules files, agents and plugin marketplaces of a skill set, so that every skill of an owner reads the same and a tool can check it. [stackledger](https://github.com/brunosouzas/stackledger) is the reference checker.

Status: **0.2.0**, pre-1.0 (rules may still change in a minor version), see [CHANGELOG.md](CHANGELOG.md).

| What | Where |
|---|---|
| The specification: numbered rules in RFC 2119 words, each marked `checked by stackledger X` or `not checked yet` | [`SPEC.md`](SPEC.md) |
| A valid and an invalid example for each rule family, with fictitious data (company Northwind) | [`examples/`](examples) |
| The script that runs stackledger on every example and confirms what the specification says it checks | [`scripts/check.sh`](scripts/check.sh) |

The standard covers the **format** only. It does not define how skills are reviewed or versioned, only what a skill, an agent, a rules file and a marketplace look like. It covers public and private skills alike; the text itself is public, and a public set follows [STR-6](SPEC.md#str-structure-and-content) (nothing private in it).

## Adopt it

1. Read [`SPEC.md`](SPEC.md). Its families are FM (frontmatter), NAME, DESC (description), REL (relations), RUL (rules files), AGT (agents), MKT (marketplaces and plugins) and STR (structure and content).
2. Check your skills with stackledger (Node.js 22.12 or later), from the top of your skills repository or marketplace:

   ```sh
   npx --yes @brunosouzas/stackledger@0.18.0 skills validate
   ```

   It exits 1 on any error and 0 with warnings, one problem per line. What it does not check yet is listed in the specification (`not checked yet`); a reviewer applies those rules.
3. Say which version you follow, in the `AGENTS.md` or README of the skills repository: `Skill standard: 0.2.0`.
4. Run the same command in your pipeline on every pull request, pinned to an exact stackledger version (a recommendation, not a rule); stackledger's documentation has a workflow ([docs/skills.md](https://github.com/brunosouzas/stackledger/blob/main/docs/skills.md#in-ci)).

The relation keys of this version are `skill-standard-*`; stackledger up to 0.18 still reads them under the names `stackledger-*`. See [Transition](SPEC.md#transition) before you declare relations.

## Check the examples

```sh
scripts/check.sh
```

It runs `skills validate` on every example (`STACKLEDGER_VERSION` chooses the release, default 0.18.0) and fails when one ends differently from its `EXPECT` file (an error, a warning or no problem). It does not check which message was given; the examples are one-rule cases so that the outcome says which rule it was. Use it when you change a rule's status or add an example.

## Versioning

The specification follows [SemVer](https://semver.org/): a rule added as MUST, made stricter or removed is a new major version once the standard is 1.0 (before that, a minor); a rule added as SHOULD, a new example or a clearer wording is a patch or minor. A version is a git tag (`v0.1.0`) and a [CHANGELOG](CHANGELOG.md) entry. A checker pins one version; nothing depends on this repository at run time.

## Licence

Apache-2.0, see [`LICENSE`](LICENSE).

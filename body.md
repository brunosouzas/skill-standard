Found while making stackledger (brunosouzas/stackledger#91, SW-382 step 1) report these rule IDs and prove every `checked by stackledger` mark with a test.

- AGT-1: an agent's missing field is reported with FM-3 (the rule it breaks); only the no-frontmatter warning carries AGT-1.
- STR-4: a marketplace manifest over 1 MiB is an error, a plugin manifest a warning, neither with the STR-4 ID (the rule names no manifest). The old mark said "a manifest ... is a warning".
- STR-5: `.stackledgerignore` is scanned for secrets too.

Status lines and changelog only; no rule text changes, so a patch release, 0.1.1. Not tagged: waiting for Bruno's yes; stackledger#91 pins 0.1.1 and merges after the tag.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

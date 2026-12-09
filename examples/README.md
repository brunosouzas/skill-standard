# Examples

One folder per rule family, each with `valid/` and `invalid/` cases. All data is fictitious (company Northwind).

- A `valid/<name>/` case is a skill, a set or a marketplace that conforms: `stackledger skills validate` reports no error and no warning on it.
- An `invalid/<RULE>-<what>/` case breaks one rule. Its `EXPECT` file says what stackledger does with it: `error RULE` (one error), `warning RULE` (one warning) or `unchecked RULE` (no problem, because the tool does not check that rule yet). Only the rule in the folder's name is broken, so each case shows one thing.

`scripts/check.sh` runs all of them (and one generated case for STR-5, the private key, which is not stored). A `.stackledgerignore` at the top of the repository keeps `invalid/` out of a check of the whole repository.

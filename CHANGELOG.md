# Changelog

All notable changes to the specification. The format follows [Keep a Changelog](https://keepachangelog.com/), and the version follows [SemVer](https://semver.org/).

## [0.2.0] - 2026-12-09

### Changed

- FM-4 allows one tool field, Claude Code's `disable-model-invocation`, which a set uses on purpose to keep a skill for a person to load. stackledger 0.18.0 no longer warns on it.

## [0.1.1] - 2026-12-09

### Changed

- Status lines of AGT-1, STR-4 and STR-5 now say exactly what stackledger reports: which ID an agent's missing field carries, how manifests over 1 MiB are reported, and that `.stackledgerignore` is scanned for secrets. No rule text changed.

## [0.1.0] - 2026-12-09

### Added

- The first draft of the specification (`SPEC.md`, version 0.1.0): eight rule families (FM, NAME, DESC, REL, RUL, AGT, MKT, STR), with the status of each rule against stackledger 0.16.
- Examples for each family and `scripts/check.sh`, which runs stackledger on them.
- Relation keys named `skill-standard-*`, with the legacy `stackledger-*` keys read by stackledger up to 0.16 described under Transition.

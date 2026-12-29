# Changelog

<!-- markdownlint-disable MD024 -->

All notable changes to this project will be documented in this file.

The format is based on **[Keep a Changelog](https://keepachangelog.com/en/1.1.0/)**
and this project adheres to **[Semantic Versioning](https://semver.org/spec/v2.0.0.html)**.

---

## [Unreleased]

### Changed

- Docs deployment calls one shared workflow in the organization's `.github`
  repository. It uses no caches, so that old files are never published.
- The release procedure links to the one that every theory shares. Releases no
  longer wait for the docs deployment.

---

## [0.6.0] - 2026-12-29

### Changed

- Updated Neutral Substrate to v0.15.0 and Persistence to v0.11.0.
- Updated Lean to v4.37.1 in the library and `lint/`, with Batteries v4.37.0
  in `lint/`. Batteries has no v4.37.1 tag.
- The lint driver imports `Batteries.Linter` in place of the deprecated
  `Batteries.Tactic.Lint`, and no longer has a `module` header, which hid
  theorem proofs from the linters. The list of linters is unchanged. One of
  them, `unusedHavesSuffices`, finds nothing at present, because Batteries has
  turned its test off.
- Updated the shared project files with `pup-up`.
- Docs deployment uses no caches, so that old files are never published.
- The release procedure no longer waits for the docs deployment before tagging.

---

## [0.5.0] - 2026-12-27

### Added

- Leanguish pages on the documentation site, one for each Lean file,
  updated after every push.
- Introduction and recommended starting points for the Leanguish pages,
  in `reference/leanguish.toml`.

### Changed

- Uses Neutral Substrate v0.14.0 and Persistence v0.10.0.

---

## [0.4.0] - 2026-12-22

### Added

- **Refinery models** (`src/se_theory_coreference/models/refinery/`): the
  smallest pooling conflict (k1: a~b; k2: b~c and a, c distinct) with the
  selection of carried judgments left unknown. Checked by
  se-formal-model-kit-java 0.2.0 or later; needs Java 25 or later.
  - **Theoretical finding:** joint consistency (`COREF.DEF.POOLED_CONSISTENT`)
    rules out carrying all three judgments but leaves three maximal selections,
    each dropping a different judgment, and forces no judgment in or out.
    So a transport criterion for UM-003 must add information the current
    theory does not supply, such as priority or warrant of judgments.
  - **Computational evidence:** all eight tasks observed as predicted, with
    expected outcomes written before the first run; the contradiction of full
    pooling is found by propagation alone, on a~c; 15 (selection, relation)
    pairs, as counted in advance. Bounded evidence on one three-reference case.
  - **Consequence:** UM-003 stays open, with a sharper statement of what an
    answer has to provide.

### Changed

- Depends on se-theory-persistence `v0.8.0` (was `v0.7.0`). No Lean source changes were needed.
- Updated support files with `uvx pup-up@latest`.

---

## [0.3.0] - 2026-12-19

### Highlights

- **Transport across contexts has a precise boundary.** Required and Forbidden
  carry from one context into the pooled commitments of all contexts, and
  consistency carries back, all proved in Lean. The converses fail: judgments
  consistent in every context, none contradicting another directly, can be
  jointly inconsistent once pooled, on as few as three references. Checking
  contexts one at a time, or judgments pair by pair, does not establish that
  carrying them together is consistent.

### Changed

- Update to persistence 0.7.0

### Added

- `SE.Coreference.Pooled`: `PooledCoReference`, `PooledDistinct`, and
  `PooledConsistent`, which carry every judgment from every context
  (unconditional transport, not a proposed criterion), with
  `required_pooled_of_required`, `forbidden_pooled_of_forbidden`, and
  `contextConsistent_of_pooledConsistent`.
- `SETest.Coreference.Pooled`: two contexts over three references, each
  consistent and with no direct contradiction, whose pooled commitments are
  inconsistent.
- **Alloy model** (`src/se_theory_coreference/models/alloy/`):
  `transport_across_contexts.als` checks what carries across two contexts and
  brackets the smallest carrier for each failure. Checked by
  `se-formal-model-kit-java`.
- `ci-formal-models.yml`: checks the Alloy scenarios on push and pull request.
- `DECISIONS.md`, for design rationale and standing rules, alongside
  `DOUBTS.md`, following the SE Research Doubts Standard. No standing rules
  are recorded yet.

### Fixed

- `docs/en/index.md`: a doubled list marker on the Research Doubts link.

---

## [0.2.1] - 2026-10-30

### Updated

- Updated the Lean toolchain (see `lean-toolchain`).
- `rel.ps1`: added `lake clean`, `CITATION.cff` validation, and Markdown lint.
- `ci-lean.yml`: added `CITATION.cff` validation, SE manifest validation,
  Markdown lint, and cancellation of superseded runs on the same branch.
- `leanchecker` and the axiom audit are skipped in this repo because it
  depends on other SE theory packages. A source scan for `axiom`
  declarations and `native_decide` runs instead.

---

## [0.2.0] - 2026-10-26

### Updated

- moved out lint/
- minor documentation updates
- partial uvx pup-up of supporting files
- clarifications
- Updated license notice.
- Added headers to Lean files.
- updated available GitHub action versions
- Clarified the distinction between generated co-reference and scientifically warranted referent identity.
- Recorded counterexamples and the evidence-limited DCS finding.
- Identified outstanding denotation, attribution, and cross-context warrant obligations.
- Corrected repository descriptions of generated equivalence.

---

## [0.1.0] - 2026-10-18

### Added

- Initial Lean 4 formalization of foundational coreference theory under `SE.Coreference`.
- Context-indexed reading of a Neutral Substrate co-reference account through the Persistence commitment calculus: generated co-reference, distinct-commitments, and contextual consistency.
- Reference artifacts: `theory-reference.toml` and the associated registries.

---

## Notes on versioning and releases

- We use **SemVer**:
  - **MAJOR** - breaking changes
  - **MINOR** - backward-compatible additions
  - **PATCH** - fixes, documentation, tooling
- Versions are driven by git tags.
- Tag `vX.Y.Z` to release.
- During `0.x` development, breaking formal-surface changes
  may occur in a **MINOR** release.

## Release Procedure (Required)

Every theory uses the same steps, so they are kept in one place:
[Release Procedure](https://github.com/structural-explainability/.github/blob/main/CONTRIBUTING.md#release-procedure-maintainers).

## Only As Needed (delete a tag)

```shell
git tag -d vX.Y.Z
git push origin :refs/tags/vX.Y.Z
```

## Links

[Unreleased]: https://github.com/structural-explainability/se-theory-coreference/compare/v0.6.0...HEAD
[0.6.0]: https://github.com/structural-explainability/se-theory-coreference/releases/tag/v0.6.0
[0.5.0]: https://github.com/structural-explainability/se-theory-coreference/releases/tag/v0.5.0
[0.4.0]: https://github.com/structural-explainability/se-theory-coreference/releases/tag/v0.4.0
[0.3.0]: https://github.com/structural-explainability/se-theory-coreference/releases/tag/v0.3.0
[0.2.1]: https://github.com/structural-explainability/se-theory-coreference/releases/tag/v0.2.1
[0.2.0]: https://github.com/structural-explainability/se-theory-coreference/releases/tag/v0.2.0
[0.1.0]: https://github.com/structural-explainability/se-theory-coreference/releases/tag/v0.1.0

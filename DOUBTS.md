# Research Doubts and Open Questions

This document records the current research assessment,
known limitations, and unresolved questions for this theory.
Standing rules against overclaiming are recorded in
[DECISIONS.md](./DECISIONS.md).

For the three research criteria, doubt classifications,
status definitions, and procedures, see the
[SE Research Doubts Standard](https://raw.githubusercontent.com/structural-explainability/.github/refs/heads/main/docs/en/research/doubts.md).

## Repository Summary

This assessment is a summary of the present evidence.

| Criterion                | Current assessment                                                                                                                                                                                                                                                                   |
| ------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Mathematical Correctness | Formal results are established under stated hypotheses. Reflexivity, symmetry, and transitivity of generated co-reference are properties of the closure.                                                                                                                             |
| Scientific Adequacy      | Not established. The theory does not establish successful denotation, warrant for co-reference judgments, soundness of generated links, or transport across contexts.                                                                                                                |
| Theoretical Contribution | The proposed contribution is a context-indexed reading of a Neutral Substrate co-reference account through the Persistence commitment calculus: generated co-reference, distinct-commitments, and contextual consistency. No related-work discussion is recorded in this repository. |

The doubts below identify specific issues affecting these assessments.

---

<!-- markdownlint-disable MD024 -->

## Register 1. Doubts About Assumptions (Undermining Doubts)

### UM-001. (OPEN) Successful Denotation

#### Research criterion

Scientific Adequacy

#### Concern

Does a reference denote one intended referent?

#### Current Knowledge

The theory has not established when a reference successfully denotes.
Even with no co-reference links asserted, the generated relation relates each reference to itself.
That does not establish that the reference denotes an existing or uniquely identified referent.

#### Remaining Work

Co-reference results with explicit denotation semantics.

### UM-002. (OPEN) Warrant for Co-Reference Judgments

#### Research criterion

Scientific Adequacy

#### Concern

When do separately produced records warrant a positive co-reference judgment, and when is a generated link sound?

#### Current Knowledge

Neither has been established.
Warrant requires independently justified conditions connecting references to intended referents, including reliable attribution and adequate evidence.
The generic commitment calculus does not supply them.

#### Remaining Work

Evidence and assumptions justifying the judgment for an intended referent kind.

### UM-003. (OPEN) Transport Across Contexts

#### Research criterion

Scientific Adequacy

#### Concern

When may a co-reference judgment carry from one context to another?

#### Current Knowledge

Not established.
What licenses continuation across contexts remains active research.

A boundary is established.
Pooling every judgment from every context carries Required and Forbidden
forward and consistency back (`SE.Coreference.Pooled`).
Judgments consistent in every context, none contradicting another directly,
can still be jointly inconsistent once pooled (`SETest.Coreference.Pooled`;
the Alloy model `transport_across_contexts.als` finds no smaller case).
A transport criterion must therefore account for the closure of the
judgments it carries, not only for each context or each pair of judgments.

#### Remaining Work

Criteria for transport, with their justification.

### UM-004. (OPEN) NIST Disk Chopper Spectrometer Investigation

#### Research criterion

Scientific Adequacy

#### Concern

Can two independently produced presentations be shown to identify one physical acquisition episode?

#### Current Knowledge

The October 2026 investigation did not establish this.
The accessible file-derived index record and its source file shared a production lineage, so their agreement did not independently establish occurrence identity.
The investigation was suspended because the necessary evidence could not be inspected, not because occurrence co-reference was shown to be impossible.

#### Remaining Work

Reconsideration requires run-specific evidence, documented record-production and attribution rules, and a test that discriminates competing acquisition histories.

<!-- markdownlint-enable MD024 -->

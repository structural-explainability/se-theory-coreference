# Refinery Models

Partial models for exploring co-reference across contexts
using [Refinery](https://refinery.tools/).

The models are run and checked by
[se-formal-model-kit-java](https://github.com/structural-explainability/se-formal-model-kit-java)
(0.2.0 or later). This folder holds only problems, scenarios, and expected outcomes;
it contains no runner or fetch code.

## Purpose

`DOUBTS.md` records transport across contexts as open (UM-003):
when may a co-reference judgment carry from one context to another?
The Alloy model pools every judgment, which is unconditional transport,
and finds the smallest conflict: each context consistent, no direct contradiction,
pooled judgments inconsistent.

Refinery can leave the **selection** of carried judgments unknown
and complete it together with a co-reference relation.
That asks what joint consistency alone decides about which judgments may travel,
which is the part of a transport criterion the existing theory already determines.

## Getting Started

From the repository root, with Java 25 or later (the Alloy model needs only Java 21):

```shell
curl -fsSL -o se-formal-model-kit-java.jar https://github.com/structural-explainability/se-formal-model-kit-java/releases/latest/download/se-formal-model-kit-java.jar
java -jar se-formal-model-kit-java.jar check
```

## Files

| File | Purpose |
| ---- | ------- |
| [transport_selection.problem](transport_selection.problem) | Context k1 judges a~b; context k2 judges b~c and a, c distinct; which judgments are carried is unknown. |

## Interpretation

| Class or relation | Meaning |
| ----------------- | ------- |
| `Reference`, `Context` | References and the contexts that judge them. |
| `sameIn`, `distinctIn` | Judgments recorded in each context. |
| `carriedSame`, `carriedDistinct` | The judgments carried into the pooled commitments; only recorded judgments can be carried. |
| `E` | A co-reference relation admissible for the carried judgments. |

## Findings

**Theoretical finding.**
Joint consistency (`COREF.DEF.POOLED_CONSISTENT`) rules out carrying all three judgments,
but it leaves three maximal selections, each dropping a different judgment:
the distinctness of a and c, k1's a~b, or k2's b~c.
It forces no judgment in and no judgment out.
Carrying exactly one context's judgments is among the consistent selections,
because each context is consistent (`COREF.DEF.CONTEXT_CONSISTENT`), but so are mixed ones.
So consistency does not determine a transport criterion:
choosing among the maximal selections needs information the theory does not supply,
such as a priority among contexts or the warrant of each judgment.

**Computational evidence.**
All eight tasks were observed as predicted, with expected outcomes written before the first run.

| Question | Result |
| -------- | ------ |
| With the selection open, is anything decided? | No. Propagation leaves every carried judgment and a~c `unknown`, and that alone would not show it; the drop tasks below supply completions with each judgment carried and with it dropped, and with a~c identified and separated. |
| Carry everything | `unsatisfiable`; by propagation alone, `inconsistent` with `error` on a~c. |
| Drop the distinctness, or a~b, or b~c | each `success` |
| Consistent (selection, relation) pairs | 15, as counted in advance |

Bounded evidence on the smallest conflicting case (three references, two contexts), not proof.

**Consequence.**
UM-003 stays open, with a sharper statement:
an answer must say how to choose among maximal consistent selections,
because the existing definitions leave that choice open even in the smallest case.

## Retrospective and Prospective Readings

Retrospectively, the contexts' judgments are records, and the question is which of them
an analysis may combine. Prospectively, the question is which judgments a proposed merge
of contexts should carry. Both are decided by the same `PooledConsistent` over the selection;
the judgments transfer unchanged, and so does the indeterminacy.

## Limitations

- One case: three references, two contexts. Results are the generator's report, not proofs.
  Lean remains authoritative; the carry results are proved in `SE.Coreference.Pooled`.
- Selections are of whole judgments; partial or weighted transport is not modeled.
- The admissibility errors and propagation rules are written from the Persistence definitions,
  with references as the carrier. A misreading shared with the Persistence models would not
  appear as a disagreement.

## Open Questions

1. **What a transport criterion must add.** Priority among contexts, warrant of judgments,
   or a rule such as "never carry a distinctness across contexts" would each pick one maximal
   selection here. Which of these is scientifically justified is UM-003 itself.

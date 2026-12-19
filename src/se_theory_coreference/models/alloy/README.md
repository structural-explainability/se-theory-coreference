# Alloy Models

Executable models for exploring the formal theory of co-reference,
using the [Alloy Analyzer](https://alloytools.org/).

The models are run and checked by
[se-formal-model-kit-java](https://github.com/structural-explainability/se-formal-model-kit-java).
This folder holds only models, scenarios, and expected outcomes;
it contains no runner or fetch code.
For a general introduction to Alloy,
see the [SE Alloy guide](https://github.com/structural-explainability/.github/blob/main/docs/en/tools/models/alloy.md).

## Getting Started

From the repository root, with Java 21 or later:

```shell
curl -fsSL -o se-formal-model-kit-java.jar https://github.com/structural-explainability/se-formal-model-kit-java/releases/latest/download/se-formal-model-kit-java.jar
java -jar se-formal-model-kit-java.jar check
```

The jar is git-ignored.

## Models

| File | Purpose |
| ---- | ------- |
| [transport_across_contexts.als](transport_across_contexts.als) | Co-reference judgments carried across contexts without a transport criterion (UM-003). |

| Scenario | Model | Expected |
| -------- | ----- | -------- |
| [transport_across_contexts.toml](scenarios/transport_across_contexts.toml) | `transport_across_contexts.als` | Required and Forbidden carry into pooled commitments and consistency carries back; each converse fails on a stated smallest carrier. |

## Transport Across Contexts

`DOUBTS.md` records transport across contexts as open (UM-003):
when may a co-reference judgment carry from one context to another?
The model studies the boundary any answer must respect.
It pools every judgment from every context,
which is unconditional transport, not a proposed criterion.

Results with two contexts
(expected outcomes predicted before the model was written; all observed as predicted):

| Question | Result |
| -------- | ------ |
| Do Required and Forbidden in one context carry into the pooled commitments? | Yes, within 5 references; proved in Lean. |
| Does consistency of the pooled commitments carry back to each context? | Yes, within 5 references; proved in Lean. |
| Are commitments consistent in every context jointly consistent? | No: fails on 2 references, by direct contradiction. |
| With no direct contradiction, are they jointly consistent? | No: fails on 3 references, not fewer. |
| Does pooling generate only pairs some context generates? | No: fails on 3 references, not fewer. |
| Can a pair undetermined in every context be required once pooled? | Yes, on 3 references, not fewer. |
| Can a pair undetermined in every context be forbidden once pooled? | Yes, on 3 references, not fewer. |

The three-reference failure:
one context judges a and b co-referent;
another judges b and c co-referent and asserts a and c distinct.
Each context is consistent, and no judgment contradicts another directly.
Pooled, the judgments generate a ~ c, which is asserted distinct.
`SETest/Coreference/Pooled.lean` proves this example in Lean.

So checking each context, and checking every pair of judgments against each other,
does not establish that carrying judgments together is consistent.
A transport criterion must account for the closure of the pooled judgments.
This parallels two Persistence findings:
individually permissible identity decisions need not be jointly permissible,
and a relation that passes every step can fail once generated.

## Limitations

- Results hold for the stated carrier sizes, with exactly two contexts;
  they are bounded evidence, not proof.
  Lean remains authoritative; the carry results are proved in `SE.Coreference.Pooled`.
- Pooling is unconditional transport.
  The results bound what a transport criterion can achieve;
  they do not propose one.
- The model writes the Persistence definitions directly, with references as the carrier;
  it does not open the Persistence models.
  A misreading shared by this model and the Persistence models
  would not appear as a disagreement.

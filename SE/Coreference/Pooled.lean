/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module

public import SE.Coreference.ContextualCommitments

set_option autoImplicit false

/-!
# Pooled Commitments

SE.Coreference.Pooled

Carries every co-reference judgment and every distinct-commitment of an account
from all contexts together. Pooling is unconditional transport: it adopts no
criterion for when a judgment may carry from one context to another (UM-003).
It marks the boundary that any transport criterion must respect.

What carries, and in which direction:

- a pair required in one context is required once pooled
  (`required_pooled_of_required`);
- a pair forbidden in one context is forbidden once pooled
  (`forbidden_pooled_of_forbidden`);
- consistency carries the other way, from the pooled commitments to each
  context (`contextConsistent_of_pooledConsistent`).

The converses fail. Judgments that are consistent in every context, and of which
none contradicts another directly, can be jointly inconsistent once pooled;
`SETest.Coreference.Pooled` gives a three-reference example. A pair can be
undetermined in every context and required, or forbidden, once pooled.
-/

namespace SE.Coreference

open SE.Substrate SE.Persistence

@[expose] public section

variable {Referent : Type}

-- RR.DEFINES: COREF.DEF.POOLED_CO_REFERENCE
/-- Two references are pooled co-referent when the account judges them co-referent in some context. -/
def PooledCoReference (A : CoReferenceAccount.{0} Referent) (x y : A.Reference) : Prop :=
  ∃ c, A.coReference c x y

-- RR.DEFINES: COREF.DEF.POOLED_DISTINCT
/-- Two references are pooled distinct when they are asserted distinct in some context. -/
def PooledDistinct {A : CoReferenceAccount.{0} Referent} (D : DistinctCommitments A)
    (x y : A.Reference) : Prop :=
  ∃ c, D.distinct c x y

-- RR.DEFINES: COREF.DEF.POOLED_CONSISTENT
/-- The pooled co-reference and pooled distinct-commitments are consistent in the sense of Persistence. -/
def PooledConsistent (A : CoReferenceAccount.{0} Referent) (D : DistinctCommitments A) : Prop :=
  Consistent (PooledCoReference A) (PooledDistinct D)

-- RR.DEFINES: COREF.THM.REQUIRED_POOLED_OF_REQUIRED
/-- A pair required in one context is required once all contexts are pooled. -/
theorem required_pooled_of_required (A : CoReferenceAccount.{0} Referent)
    (c : A.Context) {x y : A.Reference} (h : Required (A.coReference c) x y) :
    Required (PooledCoReference A) x y :=
  Generated.mono (fun _ _ hp => ⟨c, hp⟩) h

-- RR.DEFINES: COREF.THM.FORBIDDEN_POOLED_OF_FORBIDDEN
/-- A pair forbidden in one context is forbidden once all contexts are pooled. -/
theorem forbidden_pooled_of_forbidden (A : CoReferenceAccount.{0} Referent)
    (D : DistinctCommitments A) (c : A.Context) {x y : A.Reference}
    (h : Forbidden (A.coReference c) (D.distinct c) x y) :
    Forbidden (PooledCoReference A) (PooledDistinct D) x y := by
  obtain ⟨u, v, hD, hg⟩ := h
  refine ⟨u, v, ⟨c, hD⟩, Generated.mono ?_ hg⟩
  rintro a b (hp | hab)
  · exact Or.inl ⟨c, hp⟩
  · exact Or.inr hab

-- RR.DEFINES: COREF.THM.CONTEXT_CONSISTENT_OF_POOLED_CONSISTENT
/-- If the pooled commitments are consistent, so are the commitments of each context. -/
theorem contextConsistent_of_pooledConsistent (A : CoReferenceAccount.{0} Referent)
    (D : DistinctCommitments A) (h : PooledConsistent A D) (c : A.Context) :
    ContextConsistent A D c :=
  Consistent.mono h (fun _ _ hp => ⟨c, hp⟩) (fun _ _ hd => ⟨c, hd⟩)

end

end SE.Coreference

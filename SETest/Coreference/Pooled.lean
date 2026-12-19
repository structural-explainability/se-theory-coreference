/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module -- shake: keep-all

import SE.Coreference.Pooled

/-!
# Pooled Commitments Tests

Two contexts over three references. The first context judges `0` and `1`
co-referent. The second judges `1` and `2` co-referent and asserts `0` and `2`
distinct. Each context is consistent, and no judgment contradicts another
directly, yet the pooled commitments are inconsistent: pooling generates
`0 ~ 2`, which the second context asserts distinct.

This is the smallest case found by the Alloy model
`transport_across_contexts.als` (three references, two contexts).
-/

namespace SETest.Coreference.Pooled

open SE.Substrate SE.Persistence SE.Coreference

abbrev account : CoReferenceAccount.{0} Unit where
  Context := Bool
  Reference := Fin 3
  coReference := fun c a b => (c = true ∧ a = 0 ∧ b = 1) ∨ (c = false ∧ a = 1 ∧ b = 2)

def distinct : DistinctCommitments account where
  distinct := fun c a b => c = false ∧ a = 0 ∧ b = 2

/-- Each context, taken alone, is consistent. -/
theorem each_context_consistent (c : Bool) : ContextConsistent account distinct c := by
  intro x y hd hg
  obtain ⟨rfl, rfl, rfl⟩ := hd
  have hs : Equivalence (fun a b : Fin 3 => (a = 0 ↔ b = 0)) :=
    ⟨fun _ => Iff.rfl, fun h => h.symm, fun h₁ h₂ => h₁.trans h₂⟩
  have hsub : ∀ a b : Fin 3, account.coReference false a b → (a = 0 ↔ b = 0) := by
    rintro a b (⟨h, _⟩ | ⟨_, rfl, rfl⟩)
    · exact absurd h (by decide)
    · decide
  exact absurd ((Generated.le_of_equivalence hs hsub hg).mp rfl) (by decide)

/-- No co-reference judgment is directly contradicted by a distinct-commitment. -/
theorem no_direct_conflict (c c' : Bool) (a b : Fin 3) (h : account.coReference c a b) :
    ¬ distinct.distinct c' a b ∧ ¬ distinct.distinct c' b a := by
  simp only [distinct]
  rcases h with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;> cases c' <;> decide

/-- Pooled together, the commitments are inconsistent. -/
theorem not_pooledConsistent : ¬ PooledConsistent account distinct := by
  intro h
  exact h 0 2 ⟨false, rfl, rfl, rfl⟩
    (Generated.trans (Generated.rel ⟨true, Or.inl ⟨rfl, rfl, rfl⟩⟩)
      (Generated.rel ⟨false, Or.inr ⟨rfl, rfl, rfl⟩⟩))

end SETest.Coreference.Pooled

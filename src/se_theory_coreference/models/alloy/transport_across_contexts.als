-- transport_across_contexts.als
--
-- Co-reference judgments carried across contexts (UM-003).
--
-- Lean definitions (reference/*.toml):
--   COREF.TYPE.DISTINCT_COMMITMENTS, COREF.DEF.GENERATED_CO_REFERENCE,
--   COREF.DEF.CONTEXT_CONSISTENT
-- Persistence (se-theory-persistence):
--   PS.DEF.CONSISTENT, PS.DEF.REQUIRED, PS.DEF.FORBIDDEN, PS.DEF.UNDETERMINED
--
-- Interpretation:
--   Ref        a reference eligible for co-reference judgments.
--   Ctx        a context in which co-reference is evaluated.
--   co         c.co is the account's co-reference in context c (P).
--   dist       c.dist is the distinct-commitments in context c (D).
--   pooled     every judgment from every context carried together:
--              unconditional transport, the boundary any transport
--              criterion must respect. Not a proposed criterion.
--
-- The Persistence definitions are written directly here, with Ref as the
-- carrier; they mirror se-theory-persistence's commitments.als.
-- Lean source is authoritative.

sig Ref {}

sig Ctx {
  co: Ref -> Ref,
  dist: Ref -> Ref
}

fun generated[P: Ref -> Ref]: Ref -> Ref {
  *(P + ~P) & Ref -> Ref
}

pred Consistent[P, D: Ref -> Ref] { no D & generated[P] }

pred Required[P: Ref -> Ref, x, y: Ref] { x -> y in generated[P] }

pred Forbidden[P, D: Ref -> Ref, x, y: Ref] { not Consistent[P + x -> y, D] }

pred Undetermined[P, D: Ref -> Ref, x, y: Ref] {
  not Required[P, x, y]
  not Forbidden[P, D, x, y]
}

fun pooledCo: Ref -> Ref { Ctx.co }

fun pooledDist: Ref -> Ref { Ctx.dist }

-- COREF.DEF.CONTEXT_CONSISTENT
pred ContextConsistent[c: Ctx] { Consistent[c.co, c.dist] }

pred EachContextConsistent { all c: Ctx | ContextConsistent[c] }

pred PooledConsistent { Consistent[pooledCo, pooledDist] }

-- Some pair asserted same in one context is asserted distinct in another
-- (in either order).
pred DirectConflict { some (pooledCo + ~pooledCo) & pooledDist }

-- === Joint consistency ===

assert EachConsistentImpliesPooled {
  EachContextConsistent implies PooledConsistent
}
EachConsistentImpliesPooled_1: check EachConsistentImpliesPooled for exactly 1 Ref, exactly 2 Ctx
EachConsistentImpliesPooled_2: check EachConsistentImpliesPooled for exactly 2 Ref, exactly 2 Ctx

assert NoDirectConflictImpliesPooled {
  (EachContextConsistent and not DirectConflict) implies PooledConsistent
}
NoDirectConflictImpliesPooled_2: check NoDirectConflictImpliesPooled for exactly 2 Ref, exactly 2 Ctx
NoDirectConflictImpliesPooled_3: check NoDirectConflictImpliesPooled for exactly 3 Ref, exactly 2 Ctx

-- === Generated co-reference across contexts ===

assert PooledGeneratedWithinContexts {
  all x, y: Ref | x -> y in generated[pooledCo] implies
    (some c: Ctx | x -> y in generated[c.co])
}
PooledGeneratedWithinContexts_2: check PooledGeneratedWithinContexts for exactly 2 Ref, exactly 2 Ctx
PooledGeneratedWithinContexts_3: check PooledGeneratedWithinContexts for exactly 3 Ref, exactly 2 Ctx

-- === What carries from one context to the pooled judgments ===

assert RequiredCarries {
  all c: Ctx, x, y: Ref | Required[c.co, x, y] implies Required[pooledCo, x, y]
}
RequiredCarries_5: check RequiredCarries for 5 Ref, exactly 2 Ctx

assert ForbiddenCarries {
  all c: Ctx, x, y: Ref |
    Forbidden[c.co, c.dist, x, y] implies Forbidden[pooledCo, pooledDist, x, y]
}
ForbiddenCarries_5: check ForbiddenCarries for 5 Ref, exactly 2 Ctx

assert PooledConsistentRestricts {
  PooledConsistent implies EachContextConsistent
}
PooledConsistentRestricts_5: check PooledConsistentRestricts for 5 Ref, exactly 2 Ctx

-- === What no single context determines ===
-- Each context and the pooled judgments are consistent, so the statuses
-- are not artifacts of inconsistency.

pred UndeterminedEverywhereRequiredPooled {
  EachContextConsistent and PooledConsistent
  some x, y: Ref |
    (all c: Ctx | Undetermined[c.co, c.dist, x, y]) and Required[pooledCo, x, y]
}
UndeterminedEverywhereRequiredPooled_2: run UndeterminedEverywhereRequiredPooled for exactly 2 Ref, exactly 2 Ctx
UndeterminedEverywhereRequiredPooled_3: run UndeterminedEverywhereRequiredPooled for exactly 3 Ref, exactly 2 Ctx

pred UndeterminedEverywhereForbiddenPooled {
  EachContextConsistent and PooledConsistent
  some x, y: Ref |
    (all c: Ctx | Undetermined[c.co, c.dist, x, y]) and Forbidden[pooledCo, pooledDist, x, y]
}
UndeterminedEverywhereForbiddenPooled_2: run UndeterminedEverywhereForbiddenPooled for exactly 2 Ref, exactly 2 Ctx
UndeterminedEverywhereForbiddenPooled_3: run UndeterminedEverywhereForbiddenPooled for exactly 3 Ref, exactly 2 Ctx

-- Negative control: expected to fail.
assert ForbiddenPooledComesFromSomeContext {
  all x, y: Ref | Forbidden[pooledCo, pooledDist, x, y] implies
    (some c: Ctx | Forbidden[c.co, c.dist, x, y])
}
ForbiddenPooledComesFromSomeContext_3: check ForbiddenPooledComesFromSomeContext for exactly 3 Ref, exactly 2 Ctx

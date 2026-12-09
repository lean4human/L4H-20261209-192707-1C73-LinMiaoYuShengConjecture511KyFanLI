import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.SingularValues
import Mathlib.Combinatorics.SimpleGraph.LapMatrix

open scoped BigOperators

/-- The graph Laplacian shifted by the mean vertex degree. -/
noncomputable def linMiaoYuShengLI {n : ℕ} (G : SimpleGraph (Fin n)) :
    Matrix (Fin n) (Fin n) ℝ :=
  letI : DecidableRel G.Adj := Classical.decRel _
  G.lapMatrix ℝ - ((2 * (Nat.card G.edgeSet : ℝ)) / (n : ℝ)) •
    (1 : Matrix (Fin n) (Fin n) ℝ)

/-- Figure 2.1's graph, with vertex 0 universal and `m - n + 1` extra edges
incident to vertex 1. The arguments are the vertex count and edge count. -/
def linMiaoYuShengGmn (n m : ℕ) : SimpleGraph (Fin n) :=
  SimpleGraph.fromRel fun u v =>
    u.val = 0 ∨ (u.val = 1 ∧ 2 ≤ v.val ∧ v.val < m - n + 3)

/-- The sum of the largest `k` singular values, counted with multiplicity. -/
noncomputable def linMiaoYuShengKyFan (k : ℕ) {n : ℕ}
    (M : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  ∑ i : Fin k, (Matrix.toEuclideanLin M).singularValues (i : ℕ)

/-- Conjecture 5.11 in arXiv:2012.11162v2, asserting a unique maximizer
up to isomorphism for each of the two norm indices. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (m : ℕ), n ≤ m → m + 3 ≤ 2 * n →
    ∀ G : SimpleGraph (Fin n), G.Connected → Nat.card G.edgeSet = m →
      ∀ k : ℕ, (k = 2 ∨ k = 3) →
        linMiaoYuShengKyFan k (linMiaoYuShengLI G) ≤
          linMiaoYuShengKyFan k (linMiaoYuShengLI (linMiaoYuShengGmn n m)) ∧
        (linMiaoYuShengKyFan k (linMiaoYuShengLI G) =
          linMiaoYuShengKyFan k (linMiaoYuShengLI (linMiaoYuShengGmn n m)) ↔
          Nonempty (G ≃g linMiaoYuShengGmn n m))

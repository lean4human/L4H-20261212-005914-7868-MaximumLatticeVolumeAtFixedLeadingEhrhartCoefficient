import Mathlib

open MeasureTheory PowerSeries
open scoped Pointwise

def wishpool_target_prop : Prop :=
  let realPoint (d : ℕ) (z : Fin d → ℤ) : Fin d → ℝ :=
    fun i => (z i : ℝ)
  let ehrhartCount (d : ℕ) (P : Set (Fin d → ℝ)) (m : ℕ) : ℕ :=
    Nat.card {z : Fin d → ℤ // realPoint d z ∈ (m : ℝ) • P}
  let hStar (d : ℕ) (P : Set (Fin d → ℝ)) : PowerSeries ℤ :=
    (PowerSeries.mk fun m => (ehrhartCount d P m : ℤ)) * (1 - X) ^ (d + 1)
  let standardPoints (d : ℕ) : Fin (d + 1) → (Fin d → ℝ) :=
    Fin.cases 0 (fun i => Pi.single i 1)
  let standardSimplex (d : ℕ) : Set (Fin d → ℝ) :=
    convexHull ℝ (Set.range (standardPoints d))
  let normalizedVolume (d : ℕ) (P : Set (Fin d → ℝ)) : ℝ :=
    (volume P).toReal / (volume (standardSimplex d)).toReal
  let admissibleVolume (b : ℕ) (v : ℝ) : Prop :=
    ∃ (d : ℕ) (vertices : Finset (Fin d → ℤ)) (a k : ℕ),
      let generators := realPoint d '' (vertices : Set (Fin d → ℤ))
      let P := convexHull ℝ generators
      affineSpan ℝ generators = ⊤ ∧
        1 ≤ a ∧ 2 ≤ k ∧
        hStar d P = 1 + C (a : ℤ) * X ^ k + C (b : ℤ) * X ^ (2 * k) ∧
        normalizedVolume d P = v
  ∀ b : ℕ, 2 ≤ b →
    ∃ M : ℕ,
      admissibleVolume b (M : ℝ) ∧
        ∀ v : ℝ, admissibleVolume b v → v ≤ (M : ℝ)

import Mathlib

private def erdos901Colorable {v : ℕ} (k : ℕ) (edges : Finset (Finset (Fin v))) : Prop :=
  ∃ color : Fin v → Fin k,
    ∀ edge ∈ edges, ∃ x ∈ edge, ∃ y ∈ edge, color x ≠ color y

private def erdos901UniformObstruction {v : ℕ} (n : ℕ)
    (edges : Finset (Finset (Fin v))) : Prop :=
  (∀ edge ∈ edges, edge.card = n) ∧ ¬ erdos901Colorable 2 edges

private def erdos901UniformMinimum (n m : ℕ) : Prop :=
  (∃ (v : ℕ) (edges : Finset (Finset (Fin v))),
    erdos901UniformObstruction n edges ∧ edges.card = m) ∧
  ∀ (v : ℕ) (edges : Finset (Finset (Fin v))),
    erdos901UniformObstruction n edges → m ≤ edges.card

def wishpool_target_prop : Prop :=
  ∃ m : ℕ → ℕ,
    (∀ n : ℕ, 2 ≤ n → erdos901UniformMinimum n (m n)) ∧
    Filter.Tendsto (fun n : ℕ => Real.rpow (m n : ℝ) (1 / (n : ℝ)))
      Filter.atTop (nhds (2 : ℝ))

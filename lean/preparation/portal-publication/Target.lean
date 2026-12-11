import Mathlib

def wishpool_target_prop : Prop :=
  let moves : List ℕ → List (List ℕ) := fun rows =>
    let rowMoves := (List.range rows.length).map fun i =>
      rows.take i ++ rows.drop (i + 1)
    let columnMoves := (List.range (rows.headD 0)).map fun j =>
      (rows.map fun width => if j < width then width - 1 else width).filter
        (fun width => decide (0 < width))
    rowMoves ++ columnMoves
  let losingAt : ℕ → List ℕ → Bool := fun fuel =>
    Nat.rec (motive := fun _ => List ℕ → Bool)
      (fun _ => true)
      (fun _ previous rows => (moves rows).all (fun next => Bool.not (previous next)))
      fuel
  let losing : List ℕ → Prop := fun rows => losingAt rows.sum rows = true
  let hook : ℕ → ℕ → List ℕ := fun r c => c :: List.replicate (r - 1) 1
  let stack : ℕ → ℕ → List ℕ → List ℕ := fun r c rows =>
    c :: (rows.map (fun width => width + 1) ++ List.replicate (r - 1 - rows.length) 1)
  ∀ (r c : ℕ) (rows : List ℕ),
    0 < r → 0 < c →
    rows ≠ [] → rows.Pairwise (fun a b => b ≤ a) → (∀ width ∈ rows, 0 < width) →
    rows.length ≤ r - 1 → 1 + rows.headD 0 ≤ c →
    losing (hook r c) → losing rows → losing (stack r c rows)

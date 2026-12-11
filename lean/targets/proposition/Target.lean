import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d l : ℕ), 0 < d → 0 < l → ∀ t ∈ Set.Icc (0 : ℝ) 1,
    let ambientRatio : ℝ → ℝ := fun a =>
      Finset.sum (Finset.Icc d (d + l)) (fun j =>
        (Nat.choose (d + l) j : ℝ) * a ^ j * (1 - a) ^ (d + l - j))
    ∃ a ∈ Set.Icc (0 : ℝ) 1, ambientRatio a = t ∧
      IsLeast
        {r : ℝ |
          ∃ (K L : Set (Fin (d + l) → ℝ)) (u : Fin d → Fin (d + l) → ℝ),
            let project : (Fin (d + l) → ℝ) → (Fin d → ℝ) := fun x i =>
              Finset.sum Finset.univ (fun j : Fin (d + l) => u i j * x j)
            let outerVolume := (MeasureTheory.volume L).toReal
            let projectedOuterVolume := (MeasureTheory.volume (project '' L)).toReal
            IsCompact K ∧ IsCompact L ∧ Convex ℝ K ∧ Convex ℝ L ∧ K ⊆ L ∧
              (∀ i j : Fin d,
                Finset.sum Finset.univ (fun m : Fin (d + l) => u i m * u j m) =
                  if i = j then 1 else 0) ∧
              0 < outerVolume ∧ (MeasureTheory.volume K).toReal / outerVolume = t ∧
              0 < projectedOuterVolume ∧
              r = (MeasureTheory.volume (project '' K)).toReal / projectedOuterVolume}
        (a ^ d)

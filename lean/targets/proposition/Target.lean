import Mathlib

open scoped Pointwise

def NathansonP3.integerRange (h k : ℕ) : Set ℕ :=
  {t | ∃ A : Finset ℤ, A.card = k ∧ (nsmulRec h A).card = t}

def NathansonP3.cube (n D : ℕ) : Finset (Fin n → ℤ) :=
  Fintype.piFinset (fun _ : Fin n => Finset.Icc (0 : ℤ) (D : ℤ))

def NathansonP3.intervalCovers (h k D : ℕ) : Prop :=
  0 < D ∧ NathansonP3.integerRange h k =
    {t | ∃ A : Finset ℤ, A.card = k ∧ A ⊆ Finset.Icc 0 (D : ℤ) ∧
      (nsmulRec h A).card = t}

def NathansonP3.cubeCovers (h k n D : ℕ) : Prop :=
  0 < D ∧ NathansonP3.integerRange h k =
    {t | ∃ A : Finset (Fin n → ℤ), A.card = k ∧ A ⊆ NathansonP3.cube n D ∧
      (nsmulRec h A).card = t}

noncomputable def NathansonP3.N (h k : ℕ) (H : ∃ D, NathansonP3.intervalCovers h k D) : ℕ := by
  classical
  exact Nat.find H

noncomputable def NathansonP3.Nn (h k n : ℕ) (H : ∃ D, NathansonP3.cubeCovers h k n D) : ℕ := by
  classical
  exact Nat.find H

def wishpool_target_prop : Prop :=
  ∀ h k n : ℕ, 2 ≤ h → 2 ≤ k → 1 ≤ n →
    ∃ (H : ∃ D, NathansonP3.intervalCovers h k D) (Hn : ∃ D, NathansonP3.cubeCovers h k n D),
      (NathansonP3.Nn h k n Hn : ℝ) ≤ (NathansonP3.N h k H : ℝ) ^ (1 / (n : ℝ))

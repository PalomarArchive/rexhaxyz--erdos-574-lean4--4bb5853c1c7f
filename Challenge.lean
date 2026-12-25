/-
Copyright 2026 Rafif Abiyu Nofliza. All Rights Reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Rafif Abiyu Nofliza
-/

module

public import Mathlib

open Filter Topology SimpleGraph Classical

namespace Erdos574

public section Definitions

variable {V : Type*}

def HasCyc (ℓ : ℕ) (G : SimpleGraph V) : Prop :=
  ∃ f : ℕ → V, Set.InjOn f (Finset.range ℓ) ∧
    ∀ i < ℓ, G.Adj (f i) (f ((i + 1) % ℓ))

def CycFree (F : Set ℕ) (G : SimpleGraph V) : Prop :=
  ∀ ℓ ∈ F, 3 ≤ ℓ → ¬ HasCyc ℓ G

noncomputable def ex (n : ℕ) (F : Set ℕ) : ℕ :=
  sSup {m : ℕ | ∃ G : SimpleGraph (Fin n), CycFree F G ∧ Fintype.card G.edgeSet = m}

def Fk (k : ℕ) : Set ℕ := {2 * k - 1, 2 * k}

end Definitions

public theorem erdos574_false :
    ¬ ∀ k ≥ 2, Tendsto (fun n => (ex n (Fk k) : ℝ) / ((n : ℝ) / 2) ^ (1 + 1 / (k : ℝ)))
      atTop (𝓝 1) := by
  sorry

end Erdos574

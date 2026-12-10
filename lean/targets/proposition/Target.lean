import Mathlib

def HardinA233259Target.normal {n : ℕ} (A : Fin 4 × Fin n → Fin 6) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4) →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 1) ∧
    (A p = 3 →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 2)

def HardinA233259Target.Legal {n : ℕ} (A : Fin 4 × Fin n → Fin 6) : Prop :=
  (∃ j : Fin n, j.val = 0 ∧ A (0, j) = 0) ∧
    (∀ (j : Fin n) (h : j.val + 1 < n) (r s : Fin 4),
      (r = s ∨ r.val + 1 = s.val) →
      A (s, j) ≠ A (r, ⟨j.val + 1, h⟩) ∧
        (A (s, j)).val + (A (r, ⟨j.val + 1, h⟩)).val ≠ 5) ∧
    HardinA233259Target.normal A

instance HardinA233259Target.instDecidableNormal {n : ℕ}
    (A : Fin 4 × Fin n → Fin 6) :
    Decidable (HardinA233259Target.normal A) :=
  inferInstanceAs (Decidable (∀ _, _ ∧ _))

private instance HardinA233259Target.instDecidableLegal {n : ℕ}
    (A : Fin 4 × Fin n → Fin 6) :
    Decidable (HardinA233259Target.Legal A) := by
  letI := HardinA233259Target.instDecidableNormal A
  exact inferInstanceAs (Decidable (_ ∧ _ ∧ _))

def HardinA233259Target.a (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin 4 × Fin n → Fin 6 =>
    HardinA233259Target.Legal A)).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (HardinA233259Target.a (n + 9) : ℤ) =
      160 * (HardinA233259Target.a (n + 8) : ℤ) -
      6144 * (HardinA233259Target.a (n + 7) : ℤ) +
      86016 * (HardinA233259Target.a (n + 6) : ℤ) -
      393216 * (HardinA233259Target.a (n + 5) : ℤ)

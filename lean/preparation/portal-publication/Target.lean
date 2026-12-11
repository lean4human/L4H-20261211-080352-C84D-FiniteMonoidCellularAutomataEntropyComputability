import Mathlib

def wishpool_target_prop : Prop :=
  ∀ D : ℕ, 1 ≤ D →
    ∃ algorithm :
        ℕ × List (List ℕ) × List (List (ℕ × ℕ)) × List (List ℕ) × ℕ →
          Option ℕ,
      Computable algorithm ∧
        ∀ N : ℕ, 1 ≤ N →
          ∀ M : Monoid (Fin N),
            letI : Monoid (Fin N) := M
            letI : UniformSpace (Fin N) := ⊥
            ∀ (k : ℕ) (v : Fin k → Fin D → ℤ),
              Function.Injective v →
              ∀ f : (Fin k → Fin N) →* Fin N,
                let multiplicationTable :=
                  List.ofFn fun a : Fin N => List.ofFn fun b : Fin N => (a * b).val
                let neighbors :=
                  List.ofFn fun j : Fin k =>
                    List.ofFn fun i : Fin D => ((v j i).toNat, (-(v j i)).toNat)
                let factorTables :=
                  List.ofFn fun j : Fin k =>
                    List.ofFn fun a : Fin N =>
                      (f (fun i => if i = j then a else 1)).val
                let F : ((Fin D → ℤ) → Fin N) → ((Fin D → ℤ) → Fin N) :=
                  fun x z => f (fun j => x (z + v j))
                let h : EReal := Dynamics.coverEntropy F Set.univ
                ∀ p : ℕ,
                  match algorithm (N, multiplicationTable, neighbors, factorTables, p) with
                  | none => h = ⊤
                  | some m =>
                    let q : ℝ := (m : ℝ) / (2 : ℝ) ^ p
                    let error : ℝ := 1 / (2 : ℝ) ^ p
                    h < ⊤ ∧
                      ((q - error : ℝ) : EReal) ≤ h ∧
                      h ≤ ((q + error : ℝ) : EReal)

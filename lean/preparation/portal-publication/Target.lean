import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-- One positive product length works for all choices of factors.
A list of length `k` is folded onto the final factor `z`. -/
def bergmanCommonNilpotent {F R : Type*} [Field F] [AddCommGroup R] [Module F R]
    (μ : R →ₗ[F] R →ₗ[F] R) : Prop :=
  ∃ k : ℕ, ∀ (xs : List R) (z : R), xs.length = k →
    xs.foldr (fun x y => μ x y) z = 0

/-- Bergman's Question 19, with the infinite-field hypothesis in Question 16. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [Infinite F]
    (R : Type) [AddCommGroup R] [Module F R] [FiniteDimensional F R]
    (μ : R →ₗ[F] R →ₗ[F] R),
    (∀ x y z : R, μ (μ x y) z = μ x (μ y z)) →
    (∀ x y : R, μ x y = μ y x) →
    bergmanCommonNilpotent μ →
    ∀ (V : Submodule F R) (n : ℕ), 0 < n →
      (∀ v ∈ V, v ≠ 0 →
        (List.replicate (n - 1) v).foldr (fun x y => μ x y) v ≠ 0) →
      n * Module.finrank F V ≤ Module.finrank F R

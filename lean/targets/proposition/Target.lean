import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.StdBasis

/-- The square of an algebra is the linear span of all its products. -/
def CFVQuestion37.productSpan {K W : Type} [Field K] [AddCommGroup W] [Module K W]
    (ν : W →ₗ[K] W →ₗ[K] W) : Submodule K W :=
  Submodule.span K {z | ∃ x y, ν x y = z}

/-- The dimension-three case of the evolution envelope bound over fields of
characteristic different from two with at least four elements. -/
def wishpool_target_prop : Prop :=
  ∀ (K V : Type) [Field K] [AddCommGroup V] [Module K V],
    (2 : K) ≠ 0 → (4 : Cardinal) ≤ Cardinal.mk K → Module.finrank K V = 3 →
    ∀ (μ : V →ₗ[K] V →ₗ[K] V), (∀ x y, μ x y = μ y x) →
      ∃ (ν : (Fin 5 → K) →ₗ[K] (Fin 5 → K) →ₗ[K] (Fin 5 → K))
        (f : V →ₗ[K] (Fin 5 → K)),
        Module.finrank K (Fin 5 → K) = 5 ∧
        (∀ x y, ν x y = ν y x) ∧
        (∀ i j : Fin 5, i ≠ j →
          ν (Pi.basisFun K (Fin 5) i) (Pi.basisFun K (Fin 5) j) = 0) ∧
        Function.Injective f ∧
        (∀ x y, f (μ x y) = ν (f x) (f y)) ∧
        CFVQuestion37.productSpan ν ≤ LinearMap.range f

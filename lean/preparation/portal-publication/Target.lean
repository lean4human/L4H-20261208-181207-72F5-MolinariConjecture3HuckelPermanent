import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Permanent

universe u

/-- Sites in source rows `k, …, n`. The local row `m` has source index `m.val + k`. -/
abbrev MolinariC3.Site (k n : ℕ) := Σ m : Fin (n + 1 - k), Fin (2 * (m.val + k) + 1)

/-- The row block `T_m` in §3 of arXiv:2206.14428v2. -/
def MolinariC3.rowEntry {R : Type u} [CommRing R]
    (x y : ℕ → R) (m i j : ℕ) : R :=
  if m = 0 then x 0 + y 0
  else if i + 1 = j ∨ j + 1 = i then 1
  else if i = 0 ∧ j = 2 * m then y m
  else if i = 2 * m ∧ j = 0 then x m
  else 0

/-- The vertical block from a lower source row to the row immediately above it. -/
def MolinariC3.verticalEntry {R : Type u} [CommRing R] (i j : ℕ) : R :=
  if i % 2 = 1 ∧ i = j + 1 then 1 else 0

/-- The Hückel matrix `H_n` on all source rows. -/
def MolinariC3.triangle {R : Type u} [CommRing R] (n : ℕ) (x y : ℕ → R) :
    Matrix (MolinariC3.Site 0 n) (MolinariC3.Site 0 n) R := fun a b =>
  if a.1 = b.1 then MolinariC3.rowEntry x y a.1.val a.2.val b.2.val
  else if a.1.val = b.1.val + 1 then MolinariC3.verticalEntry a.2.val b.2.val
  else if b.1.val = a.1.val + 1 then MolinariC3.verticalEntry b.2.val a.2.val
  else 0

/-- Embed the retained sites into the triangle, keeping their source row and column. -/
def MolinariC3.retainedSite {k n : ℕ} (a : MolinariC3.Site k n) :
    MolinariC3.Site 0 n :=
  ⟨⟨a.1.val + k, by have := a.1.isLt; omega⟩,
    ⟨a.2.val, by simpa using a.2.isLt⟩⟩

/-- The Hückel matrix `H_{k,n}` of §5, obtained by taking the principal submatrix
on rows `k, …, n`. At `k = 0` it is the triangle. -/
def MolinariC3.trapezium {R : Type u} [CommRing R] (k n : ℕ) (x y : ℕ → R) :
    Matrix (MolinariC3.Site k n) (MolinariC3.Site k n) R :=
  (MolinariC3.triangle n x y).submatrix MolinariC3.retainedSite MolinariC3.retainedSite

/-- Luca Guido Molinari, arXiv:2206.14428v2, §6, Conjecture 3.
Both assertions are stated in their commutative-ring form. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type u) [CommRing R],
    (∀ (n : ℕ) (x y : ℕ → R),
      (MolinariC3.triangle n x y).permanent = (MolinariC3.triangle n x y).det) ∧
    (∀ (k n : ℕ), k ≤ n → ∀ (x y : ℕ → R),
      (MolinariC3.trapezium k n x y).permanent = (MolinariC3.trapezium k n x y).det)

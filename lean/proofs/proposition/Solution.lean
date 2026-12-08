-- trureturing-ref: 9bab5c7c2519d9d1788252cc833805f4da5c33fa
import Target
import D5.S3.Combinatorics.Permanental.HoneycombTrapeziumHuckelPermanent

theorem wishpool_solution : wishpool_target_prop := by
  intro R _
  have trapezium (k n : ℕ) (x y : ℕ → R) :
      (MolinariC3.trapezium k n x y).permanent = (MolinariC3.trapezium k n x y).det :=
    D5.S3.Combinatorics.Permanental.HoneycombTrapeziumHuckelPermanent.result k n x y
  exact ⟨fun n x y => trapezium 0 n x y, fun k n _ x y => trapezium k n x y⟩

import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Module.Prod

abbrev Point60 := ℝ × ℝ

def orient60 (A B C : Point60) : ℝ :=
  (B.1 - A.1) * (C.2 - A.2) - (B.2 - A.2) * (C.1 - A.1)

def convex60 (A B C D : Point60) : Prop :=
  0 < orient60 A B C ∧ 0 < orient60 B C D ∧
  0 < orient60 C D A ∧ 0 < orient60 D A B

noncomputable def areaCenter60 (A B C D : Point60) : Point60 :=
  let u := orient60 A B D
  let v := orient60 B C D
  (3 * (u + v))⁻¹ • (u • (A + B + D) + v • (B + C + D))

def wishpool_target_prop : Prop :=
  ∃ A B C D : Point60,
    let M := areaCenter60 A B C D
    A ≠ M ∧
    (∀ t : ℝ, 0 ≤ t → t ≤ 1 → convex60 (A + t • (M - A)) B C D) ∧
    orient60 A M (areaCenter60 M B C D) ≠ 0

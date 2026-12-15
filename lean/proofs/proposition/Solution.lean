import Target
import Mathlib.Tactic

/-- The area centroid of the example. -/
theorem center_start :
    areaCenter60 ((0, 0) : Point60) (0, -2) (1, -1) (1, 0) = (4 / 9, -7 / 9) := by
  apply Prod.ext <;> norm_num [areaCenter60, orient60]

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨((0, 0) : Point60), ((0, -2) : Point60), ((1, -1) : Point60), ((1, 0) : Point60), ?_⟩
  simp only [center_start]
  refine ⟨?_, ?_, ?_⟩
  · intro h
    have := congrArg Prod.fst h
    norm_num at this
  · intro t h0 h1
    refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [orient60] <;> nlinarith
  · norm_num [areaCenter60, orient60]

import GapCertificate.CoverCounting
import GapCertificate.LowerWitness

theorem GapCover.solve_from_certificate {rows bins : List (List (List Slot))}
    (rcheck : rowBlocksOK bins rows 0 = true) (bcheck : binsOK bins = true) : wishpool_target_prop := by
  classical
  intro n positive nBound
  unfold gapMaximumTwo
  apply le_antisymm
  · refine Finset.sup_le ?_
    intro S member
    obtain ⟨inside, safe⟩ := Finset.mem_filter.mp member
    exact bound_of_cover rcheck bcheck nBound (Finset.mem_powerset.mp inside) safe
  · obtain ⟨S, inside, safe, card⟩ := lower_witness positive
    rw [← card]
    exact Finset.le_sup (Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr inside, safe⟩)

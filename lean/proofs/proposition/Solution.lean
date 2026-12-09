-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.Partitions.HemmerStraubWestremWeightedAverage

open D5.S3.Combinatorics.Partitions

private theorem hsw17_evTypes_eq (parts : List ℕ) :
    HSW17.evTypes parts = HemmerStraubWestrem.evTypes parts := by
  induction parts with
  | nil => rfl
  | cons a parts ih => simp only [HSW17.evTypes, HemmerStraubWestrem.evTypes, ih]

private theorem hsw17_leftAverage_eq (n : ℕ) :
    HSW17.leftAverage n = HemmerStraubWestremWeightedAverage.leftAverage n := by
  simp only [HSW17.leftAverage, HemmerStraubWestremWeightedAverage.leftAverage,
    hsw17_evTypes_eq] <;> rfl

private theorem hsw17_rightAverage_eq (n : ℕ) :
    HSW17.rightAverage n = HemmerStraubWestremWeightedAverage.rightAverage n := by
  simp only [HSW17.rightAverage, HemmerStraubWestremWeightedAverage.rightAverage,
    hsw17_evTypes_eq] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, HemmerStraubWestremWeightedAverage.claim,
    hsw17_leftAverage_eq, hsw17_rightAverage_eq] using
    HemmerStraubWestremWeightedAverage.result

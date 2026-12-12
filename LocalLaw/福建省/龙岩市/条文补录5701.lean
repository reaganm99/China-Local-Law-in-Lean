import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第十三条（节选）　市、县（市、区）、乡镇（街道）林长每年应当至少主持召开一次会议，
分期最低次数核对
-/
def check_76674ea6bbe2_13 : Rule := ⟨"市、县（市、区）、乡镇（街道）林长", .year, 1, "应当至少主持召开一次会议"⟩
theorem rule_76674ea6bbe2_13 (x : Record) :
    review check_76674ea6bbe2_13 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_76674ea6bbe2_13 x
example : tests check_76674ea6bbe2_13 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第十四条（节选）　市、县（市、区）、乡镇（街道）林长每年应当至少开展一次巡林工作，
分期最低次数核对
-/
def check_76674ea6bbe2_14 : Rule := ⟨"市、县（市、区）、乡镇（街道）林长", .year, 1, "应当至少开展一次巡林工作"⟩
theorem rule_76674ea6bbe2_14 (x : Record) :
    review check_76674ea6bbe2_14 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_76674ea6bbe2_14 x
example : tests check_76674ea6bbe2_14 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

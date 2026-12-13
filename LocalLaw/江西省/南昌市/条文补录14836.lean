import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三条（节选）　市人民代表大会会议每年至少举行一次。
分期最低次数核对
-/
def check_04048ecbfdd0_3 : Rule := ⟨"市人民代表大会会议", .year, 1, "至少举行一次"⟩
theorem rule_04048ecbfdd0_3 (x : Record) :
    review check_04048ecbfdd0_3 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_04048ecbfdd0_3 x
example : tests check_04048ecbfdd0_3 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

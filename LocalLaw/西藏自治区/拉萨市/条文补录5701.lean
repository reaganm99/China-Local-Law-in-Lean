import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第十六条（节选）　城镇代表小组每个季度至少活动一次，
分期最低次数核对
-/
def check_fc288d91b5cd_16 : Rule := ⟨"城镇代表小组", .quarter, 1, "至少活动一次"⟩
theorem rule_fc288d91b5cd_16 (x : Record) :
    review check_fc288d91b5cd_16 x = .met ↔ x.period = .quarter ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_fc288d91b5cd_16 x
example : tests check_fc288d91b5cd_16 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

end LocalLaw.Supplement

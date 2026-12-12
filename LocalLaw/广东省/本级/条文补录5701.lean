import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第二十六条（节选）　4.联系本级人民代表大会代表，受上级人民代表大会常务委员会委托，联系在本行政区域居住、工作的上级人民代表大会代表，协助代表组成代表小组并每半年至少开展一次活动，
分期最低次数核对
-/
def check_771f7932214d_26 : Rule := ⟨"4.联系本级人民代表大会代表，受上级人民代表大会常务委员会委托，联系在本行政区域居住、工作的上级人民代表大会代表，协助代表组成代表小组并", .halfYear, 1, "至少开展一次活动"⟩
theorem rule_771f7932214d_26 (x : Record) :
    review check_771f7932214d_26 x = .met ↔ x.period = .halfYear ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_771f7932214d_26 x
example : tests check_771f7932214d_26 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第二十四条（节选）　理事会会议每半年至少召开一次。
分期最低次数核对
-/
def check_1ed78d4841c5_24 : Rule := ⟨"理事会会议", .halfYear, 1, "至少召开一次"⟩
theorem rule_1ed78d4841c5_24 (x : Record) :
    review check_1ed78d4841c5_24 x = .met ↔ x.period = .halfYear ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_1ed78d4841c5_24 x
example : tests check_1ed78d4841c5_24 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

end LocalLaw.Supplement

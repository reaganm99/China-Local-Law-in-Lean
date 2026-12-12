import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第四条（节选）　主任会议每月至少举行一次，
分期最低次数核对
-/
def check_08620a7be872_4 : Rule := ⟨"主任会议", .month, 1, "至少举行一次"⟩
theorem rule_08620a7be872_4 (x : Record) :
    review check_08620a7be872_4 x = .met ↔ x.period = .month ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_08620a7be872_4 x
example : tests check_08620a7be872_4 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .met] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第三十一条（节选）　民主评议每年至少进行一次，
分期最低次数核对
-/
def check_e013f4ca8f2e_31 : Rule := ⟨"民主评议", .year, 1, "至少进行一次"⟩
theorem rule_e013f4ca8f2e_31 (x : Record) :
    review check_e013f4ca8f2e_31 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_e013f4ca8f2e_31 x
example : tests check_e013f4ca8f2e_31 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

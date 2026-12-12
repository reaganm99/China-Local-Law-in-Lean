import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第二十二条（节选）　双方首席代表应至少每年一次向职工代表大会或全体职工报告集体合同的履行情况。
分期最低次数核对
-/
def check_2c095083ca06_22 : Rule := ⟨"双方首席代表应", .year, 1, "一次向职工代表大会或全体职工报告集体合同的履行情况"⟩
theorem rule_2c095083ca06_22 (x : Record) :
    review check_2c095083ca06_22 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_2c095083ca06_22 x
example : tests check_2c095083ca06_22 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第五条（节选）　村民会议每年至少召开1次，
分期最低次数核对
-/
def check_4fa1d4f2493f_5 : Rule := ⟨"村民会议", .year, 1, "至少召开1次"⟩
theorem rule_4fa1d4f2493f_5 (x : Record) :
    review check_4fa1d4f2493f_5 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_4fa1d4f2493f_5 x
example : tests check_4fa1d4f2493f_5 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

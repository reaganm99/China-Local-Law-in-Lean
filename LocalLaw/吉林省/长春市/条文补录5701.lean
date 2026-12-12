import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第二十二条（节选）　市中学生运动会（含中等职业技术学校）每年至少举办一次，
分期最低次数核对
-/
def check_a12901c45cbf_22 : Rule := ⟨"市中学生运动会（含中等职业技术学校）", .year, 1, "至少举办一次"⟩
theorem rule_a12901c45cbf_22 (x : Record) :
    review check_a12901c45cbf_22 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_a12901c45cbf_22 x
example : tests check_a12901c45cbf_22 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

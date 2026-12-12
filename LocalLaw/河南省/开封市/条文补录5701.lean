import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第二十三条（节选）　城市供水单位应当为其建立健康档案，每年至少组织一次健康检查。
分期最低次数核对
-/
def check_d585e90fe0a9_23 : Rule := ⟨"城市供水单位应当为其建立健康档案，", .year, 1, "至少组织一次健康检查"⟩
theorem rule_d585e90fe0a9_23 (x : Record) :
    review check_d585e90fe0a9_23 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_d585e90fe0a9_23 x
example : tests check_d585e90fe0a9_23 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

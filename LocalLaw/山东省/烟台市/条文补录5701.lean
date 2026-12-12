import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第三十三条（节选）　供水单位应当为其建立健康档案，每年至少组织一次健康检查。
分期最低次数核对
-/
def check_331ac3496683_33 : Rule := ⟨"供水单位应当为其建立健康档案，", .year, 1, "至少组织一次健康检查"⟩
theorem rule_331ac3496683_33 (x : Record) :
    review check_331ac3496683_33 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_331ac3496683_33 x
example : tests check_331ac3496683_33 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

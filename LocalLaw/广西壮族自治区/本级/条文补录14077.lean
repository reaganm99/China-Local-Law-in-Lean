import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三十九条（节选）　对其执法人员每年至少开展一次安全生产技术、管理、法律、法规等方面的培训和考核，
分期最低次数核对
-/
def check_5a84430c13b4_39 : Rule := ⟨"对其执法人员", .year, 1, "至少开展一次安全生产技术、管理、法律、法规等方面的培训和考核"⟩
theorem rule_5a84430c13b4_39 (x : Record) :
    review check_5a84430c13b4_39 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_5a84430c13b4_39 x
example : tests check_5a84430c13b4_39 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

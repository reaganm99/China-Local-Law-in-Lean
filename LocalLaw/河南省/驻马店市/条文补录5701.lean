import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第二十九条（节选）　城市公共供水企业应当为其建立健康档案，每年至少组织一次健康检查。
分期最低次数核对
-/
def check_065526bfbc6a_29 : Rule := ⟨"城市公共供水企业应当为其建立健康档案，", .year, 1, "至少组织一次健康检查"⟩
theorem rule_065526bfbc6a_29 (x : Record) :
    review check_065526bfbc6a_29 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_065526bfbc6a_29 x
example : tests check_065526bfbc6a_29 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第十九条（节选）　企业工会每年至少向上一级工会报告一次企业民主管理工作情况。
分期最低次数核对
-/
def check_b9e68fa0a43b_19 : Rule := ⟨"企业工会", .year, 1, "至少向上一级工会报告一次企业民主管理工作情况"⟩
theorem rule_b9e68fa0a43b_19 (x : Record) :
    review check_b9e68fa0a43b_19 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_b9e68fa0a43b_19 x
example : tests check_b9e68fa0a43b_19 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

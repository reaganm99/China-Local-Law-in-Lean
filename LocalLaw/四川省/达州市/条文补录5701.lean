import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第十二条（节选）　业主大会每年至少召开一次定期会议。
分期最低次数核对
-/
def check_098003c0081d_12 : Rule := ⟨"业主大会", .year, 1, "至少召开一次定期会议"⟩
theorem rule_098003c0081d_12 (x : Record) :
    review check_098003c0081d_12 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_098003c0081d_12 x
example : tests check_098003c0081d_12 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

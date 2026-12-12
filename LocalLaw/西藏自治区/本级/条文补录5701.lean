import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第九条（节选）　各级总工会委员会在工会代表大会闭会期间，每年至少举行一次全体会议，
分期最低次数核对
-/
def check_6b3e1c481ee2_9 : Rule := ⟨"各级总工会委员会在工会代表大会闭会期间，", .year, 1, "至少举行一次全体会议"⟩
theorem rule_6b3e1c481ee2_9 (x : Record) :
    review check_6b3e1c481ee2_9 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_6b3e1c481ee2_9 x
example : tests check_6b3e1c481ee2_9 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

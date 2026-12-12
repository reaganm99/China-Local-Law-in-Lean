import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第十四条（节选）　省、市、县级林长每年应当至少组织召开一次林长会议。
分期最低次数核对
-/
def check_08e2b34a6958_14 : Rule := ⟨"省、市、县级林长", .year, 1, "应当至少组织召开一次林长会议"⟩
theorem rule_08e2b34a6958_14 (x : Record) :
    review check_08e2b34a6958_14 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_08e2b34a6958_14 x
example : tests check_08e2b34a6958_14 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

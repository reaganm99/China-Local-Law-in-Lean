import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第四十四条（节选）　村民委员会会议每月至少召开一次。
分期最低次数核对
-/
def check_6b19ac689f38_44 : Rule := ⟨"村民委员会会议", .month, 1, "至少召开一次"⟩
theorem rule_6b19ac689f38_44 (x : Record) :
    review check_6b19ac689f38_44 x = .met ↔ x.period = .month ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_6b19ac689f38_44 x
example : tests check_6b19ac689f38_44 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .met] := by rfl

end LocalLaw.Supplement

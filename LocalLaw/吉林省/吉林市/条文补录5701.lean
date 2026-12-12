import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第二十七条（节选）　办公会议，每月至少召开一次。
分期最低次数核对
-/
def check_64dc60b689b6_27 : Rule := ⟨"办公会议，", .month, 1, "至少召开一次"⟩
theorem rule_64dc60b689b6_27 (x : Record) :
    review check_64dc60b689b6_27 x = .met ↔ x.period = .month ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_64dc60b689b6_27 x
example : tests check_64dc60b689b6_27 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .met] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第四条（节选）　市人民代表大会会议，每年至少举行一次。
分期最低次数核对
-/
def check_f5f90def05f0_4 : Rule := ⟨"市人民代表大会会议，", .year, 1, "至少举行一次"⟩
theorem rule_f5f90def05f0_4 (x : Record) :
    review check_f5f90def05f0_4 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_f5f90def05f0_4 x
example : tests check_f5f90def05f0_4 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

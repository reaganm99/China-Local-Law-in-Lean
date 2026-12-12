import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第十九条（节选）　居民委员会会议由居民委员会主任负责召集和主持，每月至少召开一次。
分期最低次数核对
-/
def check_39e9a4982da2_19 : Rule := ⟨"居民委员会会议由居民委员会主任负责召集和主持，", .month, 1, "至少召开一次"⟩
theorem rule_39e9a4982da2_19 (x : Record) :
    review check_39e9a4982da2_19 x = .met ↔ x.period = .month ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_39e9a4982da2_19 x
example : tests check_39e9a4982da2_19 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .met] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第二十二条（节选）　村民委员会会议由村民委员会主任负责召集和主持，每月至少召开一次。
分期最低次数核对
-/
def check_9c33de8baf07_22 : Rule := ⟨"村民委员会会议由村民委员会主任负责召集和主持，", .month, 1, "至少召开一次"⟩
theorem rule_9c33de8baf07_22 (x : Record) :
    review check_9c33de8baf07_22 x = .met ↔ x.period = .month ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_9c33de8baf07_22 x
example : tests check_9c33de8baf07_22 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .met] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第二十五条（节选）　民主评议每年至少进行一次，
分期最低次数核对
-/
def check_9c33de8baf07_25 : Rule := ⟨"民主评议", .year, 1, "至少进行一次"⟩
theorem rule_9c33de8baf07_25 (x : Record) :
    review check_9c33de8baf07_25 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_9c33de8baf07_25 x
example : tests check_9c33de8baf07_25 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

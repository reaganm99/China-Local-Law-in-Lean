import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第十七条（节选）　街道居民议事组织会议由人大街道工委组织召开，每年至少召开一次。
分期最低次数核对
-/
def check_ce53aa3e66e1_17 : Rule := ⟨"街道居民议事组织会议由人大街道工委组织召开，", .year, 1, "至少召开一次"⟩
theorem rule_ce53aa3e66e1_17 (x : Record) :
    review check_ce53aa3e66e1_17 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_ce53aa3e66e1_17 x
example : tests check_ce53aa3e66e1_17 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第十一条（节选）　农村留守儿童的父母应当经常和农村留守儿童所在学校、幼儿园沟通，与农村留守儿童、被委托照护人每周至少联系和交流一次，
分期最低次数核对
-/
def check_7e40c4a6a930_11 : Rule := ⟨"农村留守儿童的父母应当经常和农村留守儿童所在学校、幼儿园沟通，与农村留守儿童、被委托照护人", .week, 1, "至少联系和交流一次"⟩
theorem rule_7e40c4a6a930_11 (x : Record) :
    review check_7e40c4a6a930_11 x = .met ↔ x.period = .week ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_7e40c4a6a930_11 x
example : tests check_7e40c4a6a930_11 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

end LocalLaw.Supplement

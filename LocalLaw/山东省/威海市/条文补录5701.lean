import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第三十二条（节选）　城乡供水单位应当至少每年对其直接从事城乡供水作业的人员组织一次健康检查。
分期最低次数核对
-/
def check_0aad0ee87cbc_32 : Rule := ⟨"城乡供水单位应当", .year, 1, "对其直接从事城乡供水作业的人员组织一次健康检查"⟩
theorem rule_0aad0ee87cbc_32 (x : Record) :
    review check_0aad0ee87cbc_32 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_0aad0ee87cbc_32 x
example : tests check_0aad0ee87cbc_32 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

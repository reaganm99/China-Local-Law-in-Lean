import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二十七条（节选）　矿长每年不少于两次向职工代表大会或职工大会报告本企业安全生产重大决策、安全措施计划和执行情况，
分期最低次数核对
-/
def check_0e915245e41b_27 : Rule := ⟨"矿长", .year, 2, "不少于两次向职工代表大会或职工大会报告本企业安全生产重大决策、安全措施计划和执行情况"⟩
theorem rule_0e915245e41b_27 (x : Record) :
    review check_0e915245e41b_27 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 2 k := met_iff check_0e915245e41b_27 x
example : tests check_0e915245e41b_27 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

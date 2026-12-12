import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文节选
第十二条（节选）　企业事业单位和民办非企业单位的厂务公开责任人和工会，每年至少召开一次联系会议对本单位执行厂务公开制度的情况进行总结、交换意见，
分期最低次数核对
-/
def check_1a19c28aa345_12 : Rule := ⟨"企业事业单位和民办非企业单位的厂务公开责任人和工会，", .year, 1, "至少召开一次联系会议对本单位执行厂务公开制度的情况进行总结、交换意见"⟩
theorem rule_1a19c28aa345_12 (x : Record) :
    review check_1a19c28aa345_12 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_1a19c28aa345_12 x
example : tests check_1a19c28aa345_12 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第十二条（节选）　企业每年至少召开一次职工代表大会。
分期最低次数核对
-/
def check_441b8cf717e2_12 : Rule := ⟨"企业", .year, 1, "至少召开一次职工代表大会"⟩
theorem rule_441b8cf717e2_12 (x : Record) :
    review check_441b8cf717e2_12 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_441b8cf717e2_12 x
example : tests check_441b8cf717e2_12 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第三十条（节选）　供水企业、自建设施供水单位、二次供水单位应当为其建立健康档案，每年至少组织一次健康检查。
分期最低次数核对
-/
def check_9af1d8333214_30 : Rule := ⟨"供水企业、自建设施供水单位、二次供水单位应当为其建立健康档案，", .year, 1, "至少组织一次健康检查"⟩
theorem rule_9af1d8333214_30 (x : Record) :
    review check_9af1d8333214_30 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_9af1d8333214_30 x
example : tests check_9af1d8333214_30 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第三十五条（节选）　经管机构应当对民主理财小组进行业务指导，定期对集体财务进行审计，每年至少全面审计一次，
分期最低次数核对
-/
def check_d3bbc6e4d1fc_35 : Rule := ⟨"经管机构应当对民主理财小组进行业务指导，定期对集体财务进行审计，", .year, 1, "至少全面审计一次"⟩
theorem rule_d3bbc6e4d1fc_35 (x : Record) :
    review check_d3bbc6e4d1fc_35 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_d3bbc6e4d1fc_35 x
example : tests check_d3bbc6e4d1fc_35 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

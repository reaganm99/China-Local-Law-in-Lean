import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第三条（节选）　省人民代表大会会议每年至少举行一次，
分期最低次数核对
-/
def check_c00bf9c04d49_3 : Rule := ⟨"省人民代表大会会议", .year, 1, "至少举行一次"⟩
theorem rule_c00bf9c04d49_3 (x : Record) :
    review check_c00bf9c04d49_3 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_c00bf9c04d49_3 x
example : tests check_c00bf9c04d49_3 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第十四条（节选）　企业、事业单位和民办非企业单位的厂务公开责任人和工会，每年至少召开一次联席会议，
分期最低次数核对
-/
def check_414b86f3c3b1_14 : Rule := ⟨"企业、事业单位和民办非企业单位的厂务公开责任人和工会，", .year, 1, "至少召开一次联席会议"⟩
theorem rule_414b86f3c3b1_14 (x : Record) :
    review check_414b86f3c3b1_14 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_414b86f3c3b1_14 x
example : tests check_414b86f3c3b1_14 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第十七条（节选）　职工(股东)大会每年至少举行一次，
分期最低次数核对
-/
def check_05dc7d1961b0_17 : Rule := ⟨"职工(股东)大会", .year, 1, "至少举行一次"⟩
theorem rule_05dc7d1961b0_17 (x : Record) :
    review check_05dc7d1961b0_17 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_05dc7d1961b0_17 x
example : tests check_05dc7d1961b0_17 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement

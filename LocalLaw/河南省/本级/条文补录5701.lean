import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《河南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0eb47838b2
原文节选
第六条（节选）　驻省直单位的代表，每年至少回原选举单位参加活动一次。
分期最低次数核对
-/
def check_8d91c0076f87_6 : Rule := ⟨"驻省直单位的代表，", .year, 1, "至少回原选举单位参加活动一次"⟩
theorem rule_8d91c0076f87_6 (x : Record) :
    review check_8d91c0076f87_6 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_8d91c0076f87_6 x
example : tests check_8d91c0076f87_6 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第二十九条（节选）　集体合同双方首席代表每年至少向职工代表大会或全体职工大会报告一次集体合同的履行情况。
分期最低次数核对
-/
def check_7badb2e6bccf_29 : Rule := ⟨"集体合同双方首席代表", .year, 1, "至少向职工代表大会或全体职工大会报告一次集体合同的履行情况"⟩
theorem rule_7badb2e6bccf_29 (x : Record) :
    review check_7badb2e6bccf_29 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_7badb2e6bccf_29 x
example : tests check_7badb2e6bccf_29 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第三十七条（节选）　学校、福利院、幼儿园、养老院、医院等单位应当落实消防安全管理制度，制定灭火和应急疏散预案，每年至少组织一次消防演练。
分期最低次数核对
-/
def check_c61207ddad50_37 : Rule := ⟨"学校、福利院、幼儿园、养老院、医院等单位应当落实消防安全管理制度，制定灭火和应急疏散预案，", .year, 1, "至少组织一次消防演练"⟩
theorem rule_c61207ddad50_37 (x : Record) :
    review check_c61207ddad50_37 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_c61207ddad50_37 x
example : tests check_c61207ddad50_37 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第三十八条（节选）　中小学校、幼儿园应当结合不同年龄阶段学生认知能力和特点，采取相应的方式，每学期至少对学生开展一次消防安全教育。
分期最低次数核对
-/
def check_c61207ddad50_38 : Rule := ⟨"中小学校、幼儿园应当结合不同年龄阶段学生认知能力和特点，采取相应的方式，", .semester, 1, "至少对学生开展一次消防安全教育"⟩
theorem rule_c61207ddad50_38 (x : Record) :
    review check_c61207ddad50_38 x = .met ↔ x.period = .semester ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_c61207ddad50_38 x
example : tests check_c61207ddad50_38 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

end LocalLaw.Supplement

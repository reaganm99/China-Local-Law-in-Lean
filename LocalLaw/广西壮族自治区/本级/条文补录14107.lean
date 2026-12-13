import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第四十八条（节选）　县级以上人民政府有关部门应当按照教育与处罚相结合原则，
协同原则与两端核对
-/
def check_1d5c2d7c2c8b_48 : Rule :=
  ⟨"县级以上人民政府有关部门应当按照", "教育", "处罚", .combine⟩
theorem rule_1d5c2d7c2c8b_48 (e : Evidence) :
    review check_1d5c2d7c2c8b_48 e = .matched ↔ confirmed check_1d5c2d7c2c8b_48 e :=
  matched_iff check_1d5c2d7c2c8b_48 e
example : tests check_1d5c2d7c2c8b_48 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第五条（节选）　土地监察实行预防为主、预防和查处土地违法案件相结合的方针，
协同原则与两端核对
-/
def check_0955e979829f_5 : Rule :=
  ⟨"土地监察实行", "预防", "查处土地违法案件", .combine⟩
theorem rule_0955e979829f_5 (e : Evidence) :
    review check_0955e979829f_5 e = .matched ↔ confirmed check_0955e979829f_5 e :=
  matched_iff check_0955e979829f_5 e
example : tests check_0955e979829f_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第三条（节选）　发展新型墙体材料应当坚持扶持生产开发与引导市场消费相结合，
协同原则与两端核对
-/
def check_e11178799758_3 : Rule :=
  ⟨"发展新型墙体材料应当坚持", "扶持生产开发", "引导市场消费", .combine⟩
theorem rule_e11178799758_3 (e : Evidence) :
    review check_e11178799758_3 e = .matched ↔ confirmed check_e11178799758_3 e :=
  matched_iff check_e11178799758_3 e
example : tests check_e11178799758_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三条（节选）　矿产资源勘查、开采坚持开发利用与保护并重的原则。
并重原则与两端核对
-/
def check_965f39e06827_3 : Rule :=
  ⟨"矿产资源勘查、开采坚持", "开发利用", "保护", .equalWeight⟩
theorem rule_965f39e06827_3 (e : Evidence) :
    review check_965f39e06827_3 e = .matched ↔ confirmed check_965f39e06827_3 e :=
  matched_iff check_965f39e06827_3 e
example : tests check_965f39e06827_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第三条（节选）　防震减灾工作，实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_1bc0869c33b6_3 : Rule :=
  ⟨"防震减灾工作，实行", "防御", "救助", .combine⟩
theorem rule_1bc0869c33b6_3 (e : Evidence) :
    review check_1bc0869c33b6_3 e = .matched ↔ confirmed check_1bc0869c33b6_3 e :=
  matched_iff check_1bc0869c33b6_3 e
example : tests check_1bc0869c33b6_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

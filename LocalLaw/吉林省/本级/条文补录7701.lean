import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第二十一条（节选）　乡镇人民政府和街道办事处在行政执法活动中，应当坚持处罚与教育相结合，
协同原则与两端核对
-/
def check_d04c90d55be5_21 : Rule :=
  ⟨"乡镇人民政府和街道办事处在行政执法活动中，应当坚持", "处罚", "教育", .combine⟩
theorem rule_d04c90d55be5_21 (e : Evidence) :
    review check_d04c90d55be5_21 e = .matched ↔ confirmed check_d04c90d55be5_21 e :=
  matched_iff check_d04c90d55be5_21 e
example : tests check_d04c90d55be5_21 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第八条（节选）　坚持备案审查工作与代表工作相结合，
协同原则与两端核对
-/
def check_cb0b626188a9_8 : Rule :=
  ⟨"坚持", "备案审查工作", "代表工作", .combine⟩
theorem rule_cb0b626188a9_8 (e : Evidence) :
    review check_cb0b626188a9_8 e = .matched ↔ confirmed check_cb0b626188a9_8 e :=
  matched_iff check_cb0b626188a9_8 e
example : tests check_cb0b626188a9_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第四条（节选）　学前教育应当坚持保育与教育相结合，
协同原则与两端核对
-/
def check_fa9cb7ce2361_4 : Rule :=
  ⟨"学前教育应当坚持", "保育", "教育", .combine⟩
theorem rule_fa9cb7ce2361_4 (e : Evidence) :
    review check_fa9cb7ce2361_4 e = .matched ↔ confirmed check_fa9cb7ce2361_4 e :=
  matched_iff check_fa9cb7ce2361_4 e
example : tests check_fa9cb7ce2361_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第十六条（节选）　红色资源保护实行抢救性保护和预防性保护、本体保护和周边保护、单点保护和集群保护相结合的原则。
协同原则与两端核对
-/
def check_72d025b3457e_16 : Rule :=
  ⟨"红色资源保护实行", "单点保护", "集群保护", .combine⟩
theorem rule_72d025b3457e_16 (e : Evidence) :
    review check_72d025b3457e_16 e = .matched ↔ confirmed check_72d025b3457e_16 e :=
  matched_iff check_72d025b3457e_16 e
example : tests check_72d025b3457e_16 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第十七条（节选）　城市绿化应当以栽培植物为主，实行乔木和灌木、常绿树和落叶树、树木和花草相结合，
协同原则与两端核对
-/
def check_7d0bac280339_17 : Rule :=
  ⟨"城市绿化应当以栽培植物为主，实行", "树木", "花草", .combine⟩
theorem rule_7d0bac280339_17 (e : Evidence) :
    review check_7d0bac280339_17 e = .matched ↔ confirmed check_7d0bac280339_17 e :=
  matched_iff check_7d0bac280339_17 e
example : tests check_7d0bac280339_17 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第三条（节选）　防震减灾工作实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_2d817a16367d_3 : Rule :=
  ⟨"防震减灾工作实行", "防御", "救助", .combine⟩
theorem rule_2d817a16367d_3 (e : Evidence) :
    review check_2d817a16367d_3 e = .matched ↔ confirmed check_2d817a16367d_3 e :=
  matched_iff check_2d817a16367d_3 e
example : tests check_2d817a16367d_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

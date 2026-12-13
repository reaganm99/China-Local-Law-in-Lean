import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第三条（节选）　乡村环境保护和治理坚持政府主导、公众参与、预防为主、因地制宜、保护和治理并重的原则。
并重原则与两端核对
-/
def check_7b6cd4d00a7e_3 : Rule :=
  ⟨"乡村环境保护和治理坚持", "保护", "治理", .equalWeight⟩
theorem rule_7b6cd4d00a7e_3 (e : Evidence) :
    review check_7b6cd4d00a7e_3 e = .matched ↔ confirmed check_7b6cd4d00a7e_3 e :=
  matched_iff check_7b6cd4d00a7e_3 e
example : tests check_7b6cd4d00a7e_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第六条（节选）　坚持备案审查工作与代表工作相结合，
协同原则与两端核对
-/
def check_947ea75fd192_6 : Rule :=
  ⟨"坚持", "备案审查工作", "代表工作", .combine⟩
theorem rule_947ea75fd192_6 (e : Evidence) :
    review check_947ea75fd192_6 e = .matched ↔ confirmed check_947ea75fd192_6 e :=
  matched_iff check_947ea75fd192_6 e
example : tests check_947ea75fd192_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第四条（节选）　对见义勇为行为人的奖励和保护，实行政府主导与社会参与相结合、精神鼓励与物质奖励相结合、抚恤优待与社会保障相结合的原则。
协同原则与两端核对
-/
def check_98777e5c8912_4 : Rule :=
  ⟨"对见义勇为行为人的奖励和保护，实行", "抚恤优待", "社会保障", .combine⟩
theorem rule_98777e5c8912_4 (e : Evidence) :
    review check_98777e5c8912_4 e = .matched ↔ confirmed check_98777e5c8912_4 e :=
  matched_iff check_98777e5c8912_4 e
example : tests check_98777e5c8912_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

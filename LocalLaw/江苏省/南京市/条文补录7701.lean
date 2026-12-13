import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第三条（节选）　养犬管理实行管理和服务相结合，
协同原则与两端核对
-/
def check_7856588b0f28_3 : Rule :=
  ⟨"养犬管理实行", "管理", "服务", .combine⟩
theorem rule_7856588b0f28_3 (e : Evidence) :
    review check_7856588b0f28_3 e = .matched ↔ confirmed check_7856588b0f28_3 e :=
  matched_iff check_7856588b0f28_3 e
example : tests check_7856588b0f28_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第四条（节选）　见义勇为人员的权益保护，应当客观、公正、及时，遵循政府主导与社会参与相结合、精神奖励与物质奖励相结合、抚恤优待与社会保障相结合的原则。
协同原则与两端核对
-/
def check_7f7dfbdd987e_4 : Rule :=
  ⟨"见义勇为人员的权益保护，应当客观、公正、及时，遵循", "精神奖励", "物质奖励", .combine⟩
theorem rule_7f7dfbdd987e_4 (e : Evidence) :
    review check_7f7dfbdd987e_4 e = .matched ↔ confirmed check_7f7dfbdd987e_4 e :=
  matched_iff check_7f7dfbdd987e_4 e
example : tests check_7f7dfbdd987e_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

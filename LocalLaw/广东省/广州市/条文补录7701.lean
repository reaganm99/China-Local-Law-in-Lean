import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第四条（节选）　对见义勇为人员实行精神奖励与物质奖励相结合的原则。
协同原则与两端核对
-/
def check_c3c0c3cf606d_4 : Rule :=
  ⟨"对见义勇为人员实行", "精神奖励", "物质奖励", .combine⟩
theorem rule_c3c0c3cf606d_4 (e : Evidence) :
    review check_c3c0c3cf606d_4 e = .matched ↔ confirmed check_c3c0c3cf606d_4 e :=
  matched_iff check_c3c0c3cf606d_4 e
example : tests check_c3c0c3cf606d_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

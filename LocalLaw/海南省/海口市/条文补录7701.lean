import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第五条（节选）　古树名木及古树后续资源保护管理工作实行主管部门专业保护和责任人日常养护相结合的原则。
协同原则与两端核对
-/
def check_d1ddec3364b8_5 : Rule :=
  ⟨"古树名木及古树后续资源保护管理工作实行", "主管部门专业保护", "责任人日常养护", .combine⟩
theorem rule_d1ddec3364b8_5 (e : Evidence) :
    review check_d1ddec3364b8_5 e = .matched ↔ confirmed check_d1ddec3364b8_5 e :=
  matched_iff check_d1ddec3364b8_5 e
example : tests check_d1ddec3364b8_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

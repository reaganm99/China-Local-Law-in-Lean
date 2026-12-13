import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第三条（节选）　文明行为促进工作坚持规范、倡导、鼓励、教育与处罚相结合的原则，
协同原则与两端核对
-/
def check_268e43b731d9_3 : Rule :=
  ⟨"文明行为促进工作坚持", "教育", "处罚", .combine⟩
theorem rule_268e43b731d9_3 (e : Evidence) :
    review check_268e43b731d9_3 e = .matched ↔ confirmed check_268e43b731d9_3 e :=
  matched_iff check_268e43b731d9_3 e
example : tests check_268e43b731d9_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

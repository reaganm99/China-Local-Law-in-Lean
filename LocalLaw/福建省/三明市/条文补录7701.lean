import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第三条（节选）　公共文明行为促进工作应当坚持法治和德治相结合，
协同原则与两端核对
-/
def check_1ad5a704dfeb_3 : Rule :=
  ⟨"公共文明行为促进工作应当坚持", "法治", "德治", .combine⟩
theorem rule_1ad5a704dfeb_3 (e : Evidence) :
    review check_1ad5a704dfeb_3 e = .matched ↔ confirmed check_1ad5a704dfeb_3 e :=
  matched_iff check_1ad5a704dfeb_3 e
example : tests check_1ad5a704dfeb_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第四条（节选）　文明行为促进工作应当坚持法治与德治相结合、倡导与治理相结合、自律与他律相结合的原则，
协同原则与两端核对
-/
def check_dddb7f1c173c_4 : Rule :=
  ⟨"文明行为促进工作应当坚持", "法治", "德治", .combine⟩
theorem rule_dddb7f1c173c_4 (e : Evidence) :
    review check_dddb7f1c173c_4 e = .matched ↔ confirmed check_dddb7f1c173c_4 e :=
  matched_iff check_dddb7f1c173c_4 e
example : tests check_dddb7f1c173c_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

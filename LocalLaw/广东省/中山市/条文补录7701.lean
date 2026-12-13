import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第四条（节选）　文明行为促进工作应当坚持法治和德治相结合、倡导和治理相结合、自律和他律相结合，
协同原则与两端核对
-/
def check_26b1e29f03cf_4 : Rule :=
  ⟨"文明行为促进工作应当坚持", "法治", "德治", .combine⟩
theorem rule_26b1e29f03cf_4 (e : Evidence) :
    review check_26b1e29f03cf_4 e = .matched ↔ confirmed check_26b1e29f03cf_4 e :=
  matched_iff check_26b1e29f03cf_4 e
example : tests check_26b1e29f03cf_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第五条（节选）　学前教育应当坚持保育和教育相结合，
协同原则与两端核对
-/
def check_a2ace94286c2_5 : Rule :=
  ⟨"学前教育应当坚持", "保育", "教育", .combine⟩
theorem rule_a2ace94286c2_5 (e : Evidence) :
    review check_a2ace94286c2_5 e = .matched ↔ confirmed check_a2ace94286c2_5 e :=
  matched_iff check_a2ace94286c2_5 e
example : tests check_a2ace94286c2_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

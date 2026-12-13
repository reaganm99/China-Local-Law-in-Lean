import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第三条（节选）　古银杏树保护坚持政府主导、社会参与、原地保护和科学管护相结合的原则，
协同原则与两端核对
-/
def check_c530c4d65959_3 : Rule :=
  ⟨"古银杏树保护坚持", "原地保护", "科学管护", .combine⟩
theorem rule_c530c4d65959_3 (e : Evidence) :
    review check_c530c4d65959_3 e = .matched ↔ confirmed check_c530c4d65959_3 e :=
  matched_iff check_c530c4d65959_3 e
example : tests check_c530c4d65959_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第三条（节选）　文明行为促进工作应当坚持法治和德治相结合、自律与他律相结合、教育与惩戒相结合的原则，
协同原则与两端核对
-/
def check_33408a3b4faf_3 : Rule :=
  ⟨"文明行为促进工作应当坚持", "法治", "德治", .combine⟩
theorem rule_33408a3b4faf_3 (e : Evidence) :
    review check_33408a3b4faf_3 e = .matched ↔ confirmed check_33408a3b4faf_3 e :=
  matched_iff check_33408a3b4faf_3 e
example : tests check_33408a3b4faf_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

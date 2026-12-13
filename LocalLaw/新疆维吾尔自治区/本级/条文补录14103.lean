import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四条（节选）　预防未成年人犯罪工作应当坚持教育和保护未成年人相结合，
协同原则与两端核对
-/
def check_6ebf0ceac28a_4 : Rule :=
  ⟨"预防未成年人犯罪工作应当坚持", "教育", "保护未成年人", .combine⟩
theorem rule_6ebf0ceac28a_4 (e : Evidence) :
    review check_6ebf0ceac28a_4 e = .matched ↔ confirmed check_6ebf0ceac28a_4 e :=
  matched_iff check_6ebf0ceac28a_4 e
example : tests check_6ebf0ceac28a_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

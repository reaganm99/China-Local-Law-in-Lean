import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第二条（节选）　预防未成年人犯罪工作应当适应未成年人身心特点，遵循教育和保护相结合，
协同原则与两端核对
-/
def check_73080d1649fa_2 : Rule :=
  ⟨"预防未成年人犯罪工作应当适应未成年人身心特点，遵循", "教育", "保护", .combine⟩
theorem rule_73080d1649fa_2 (e : Evidence) :
    review check_73080d1649fa_2 e = .matched ↔ confirmed check_73080d1649fa_2 e :=
  matched_iff check_73080d1649fa_2 e
example : tests check_73080d1649fa_2 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

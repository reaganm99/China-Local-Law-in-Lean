import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第八条（节选）　森林生态效益补偿资金按照政府投入与受益者合理承担相结合的原则，
协同原则与两端核对
-/
def check_16e65e9f344c_8 : Rule :=
  ⟨"森林生态效益补偿资金按照", "政府投入", "受益者合理承担", .combine⟩
theorem rule_16e65e9f344c_8 (e : Evidence) :
    review check_16e65e9f344c_8 e = .matched ↔ confirmed check_16e65e9f344c_8 e :=
  matched_iff check_16e65e9f344c_8 e
example : tests check_16e65e9f344c_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

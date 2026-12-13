import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第三条（节选）　母婴保健实行国家指导与自我保健相结合的原则。
协同原则与两端核对
-/
def check_9d360930a176_3 : Rule :=
  ⟨"母婴保健实行", "国家指导", "自我保健", .combine⟩
theorem rule_9d360930a176_3 (e : Evidence) :
    review check_9d360930a176_3 e = .matched ↔ confirmed check_9d360930a176_3 e :=
  matched_iff check_9d360930a176_3 e
example : tests check_9d360930a176_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

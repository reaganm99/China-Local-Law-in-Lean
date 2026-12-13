import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第四条（节选）　城市管理综合执法工作秉承以人民为中心的理念，遵循依法行政、源头管理、客观公正、教育与处罚相结合的原则。
协同原则与两端核对
-/
def check_9a37abb5fb9a_4 : Rule :=
  ⟨"城市管理综合执法工作秉承以人民为中心的理念，遵循", "教育", "处罚", .combine⟩
theorem rule_9a37abb5fb9a_4 (e : Evidence) :
    review check_9a37abb5fb9a_4 e = .matched ↔ confirmed check_9a37abb5fb9a_4 e :=
  matched_iff check_9a37abb5fb9a_4 e
example : tests check_9a37abb5fb9a_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

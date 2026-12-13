import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第八条（节选）　轨道交通发展所需资金实行政府投资与多渠道筹集相结合。
协同原则与两端核对
-/
def check_b80a31a8a63a_8 : Rule :=
  ⟨"轨道交通发展所需资金实行", "政府投资", "多渠道筹集", .combine⟩
theorem rule_b80a31a8a63a_8 (e : Evidence) :
    review check_b80a31a8a63a_8 e = .matched ↔ confirmed check_b80a31a8a63a_8 e :=
  matched_iff check_b80a31a8a63a_8 e
example : tests check_b80a31a8a63a_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

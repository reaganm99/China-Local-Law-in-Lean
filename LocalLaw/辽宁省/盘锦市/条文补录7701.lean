import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第四条（节选）　文明行为促进工作遵循法治与德治相结合、他律与自律相结合、问题导向与奖惩适度相结合的原则，
协同原则与两端核对
-/
def check_94ed7415319b_4 : Rule :=
  ⟨"文明行为促进工作遵循", "法治", "德治", .combine⟩
theorem rule_94ed7415319b_4 (e : Evidence) :
    review check_94ed7415319b_4 e = .matched ↔ confirmed check_94ed7415319b_4 e :=
  matched_iff check_94ed7415319b_4 e
example : tests check_94ed7415319b_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

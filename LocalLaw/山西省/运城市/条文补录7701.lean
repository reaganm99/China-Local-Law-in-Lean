import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第十一条（节选）　涑水河流域生态修复应当坚持自然修复与人工修复相结合，
协同原则与两端核对
-/
def check_9e1b5bf1216a_11 : Rule :=
  ⟨"涑水河流域生态修复应当坚持", "自然修复", "人工修复", .combine⟩
theorem rule_9e1b5bf1216a_11 (e : Evidence) :
    review check_9e1b5bf1216a_11 e = .matched ↔ confirmed check_9e1b5bf1216a_11 e :=
  matched_iff check_9e1b5bf1216a_11 e
example : tests check_9e1b5bf1216a_11 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

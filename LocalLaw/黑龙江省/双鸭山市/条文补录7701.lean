import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第十七条（节选）　煤矸石综合利用应当坚持减少排放和扩大利用相结合，
协同原则与两端核对
-/
def check_b9de4df9ca9e_17 : Rule :=
  ⟨"煤矸石综合利用应当坚持", "减少排放", "扩大利用", .combine⟩
theorem rule_b9de4df9ca9e_17 (e : Evidence) :
    review check_b9de4df9ca9e_17 e = .matched ↔ confirmed check_b9de4df9ca9e_17 e :=
  matched_iff check_b9de4df9ca9e_17 e
example : tests check_b9de4df9ca9e_17 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

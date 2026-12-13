import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第十八条（节选）　煤矸石综合利用应当坚持减少排放和扩大利用相结合，
协同原则与两端核对
-/
def check_2a112754cd8e_18 : Rule :=
  ⟨"煤矸石综合利用应当坚持", "减少排放", "扩大利用", .combine⟩
theorem rule_2a112754cd8e_18 (e : Evidence) :
    review check_2a112754cd8e_18 e = .matched ↔ confirmed check_2a112754cd8e_18 e :=
  matched_iff check_2a112754cd8e_18 e
example : tests check_2a112754cd8e_18 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

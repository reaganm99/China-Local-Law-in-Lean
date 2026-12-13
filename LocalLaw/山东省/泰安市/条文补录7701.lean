import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第十六条（节选）　泰山景区管委会应当按照自然恢复与人工修复相结合的原则，
协同原则与两端核对
-/
def check_5d28ef99fd9b_16 : Rule :=
  ⟨"泰山景区管委会应当按照", "自然恢复", "人工修复", .combine⟩
theorem rule_5d28ef99fd9b_16 (e : Evidence) :
    review check_5d28ef99fd9b_16 e = .matched ↔ confirmed check_5d28ef99fd9b_16 e :=
  matched_iff check_5d28ef99fd9b_16 e
example : tests check_5d28ef99fd9b_16 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

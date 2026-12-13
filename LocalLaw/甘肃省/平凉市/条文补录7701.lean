import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第十六条（节选）　古树名木养护坚持日常养护与专业养护相结合的原则，
协同原则与两端核对
-/
def check_a498fa4a2b5b_16 : Rule :=
  ⟨"古树名木养护坚持", "日常养护", "专业养护", .combine⟩
theorem rule_a498fa4a2b5b_16 (e : Evidence) :
    review check_a498fa4a2b5b_16 e = .matched ↔ confirmed check_a498fa4a2b5b_16 e :=
  matched_iff check_a498fa4a2b5b_16 e
example : tests check_a498fa4a2b5b_16 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第四条（节选）　文明行为的促进应当坚持法治、德治与自治相结合，
协同原则与两端核对
-/
def check_b9227ab85a19_4 : Rule :=
  ⟨"文明行为的促进应当坚持", "德治", "自治", .combine⟩
theorem rule_b9227ab85a19_4 (e : Evidence) :
    review check_b9227ab85a19_4 e = .matched ↔ confirmed check_b9227ab85a19_4 e :=
  matched_iff check_b9227ab85a19_4 e
example : tests check_b9227ab85a19_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第四十三条（节选）　抚仙湖的渔业发展坚持自然增殖和人工放流相结合的原则，
协同原则与两端核对
-/
def check_825220ef7a38_43 : Rule :=
  ⟨"抚仙湖的渔业发展坚持", "自然增殖", "人工放流", .combine⟩
theorem rule_825220ef7a38_43 (e : Evidence) :
    review check_825220ef7a38_43 e = .matched ↔ confirmed check_825220ef7a38_43 e :=
  matched_iff check_825220ef7a38_43 e
example : tests check_825220ef7a38_43 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第二条（节选）　物业管理实行业主自治、专业服务与政府监管相结合的原则。
协同原则与两端核对
-/
def check_19c266686d9d_2 : Rule :=
  ⟨"物业管理实行", "专业服务", "政府监管", .combine⟩
theorem rule_19c266686d9d_2 (e : Evidence) :
    review check_19c266686d9d_2 e = .matched ↔ confirmed check_19c266686d9d_2 e :=
  matched_iff check_19c266686d9d_2 e
example : tests check_19c266686d9d_2 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

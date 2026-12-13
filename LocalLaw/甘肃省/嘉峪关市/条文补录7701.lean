import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第三条（节选）　养犬管理实行养犬人自律、政府监管与社会监督相结合的原则。
协同原则与两端核对
-/
def check_16ad97ea7912_3 : Rule :=
  ⟨"养犬管理实行", "政府监管", "社会监督", .combine⟩
theorem rule_16ad97ea7912_3 (e : Evidence) :
    review check_16ad97ea7912_3 e = .matched ↔ confirmed check_16ad97ea7912_3 e :=
  matched_iff check_16ad97ea7912_3 e
example : tests check_16ad97ea7912_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

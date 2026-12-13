import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第五条（节选）　河道管理实行统一管理与分级管理相结合的原则。
协同原则与两端核对
-/
def check_a8855950f0cf_5 : Rule :=
  ⟨"河道管理实行", "统一管理", "分级管理", .combine⟩
theorem rule_a8855950f0cf_5 (e : Evidence) :
    review check_a8855950f0cf_5 e = .matched ↔ confirmed check_a8855950f0cf_5 e :=
  matched_iff check_a8855950f0cf_5 e
example : tests check_a8855950f0cf_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

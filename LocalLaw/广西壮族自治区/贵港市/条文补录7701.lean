import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第四条（节选）　城市道路实行统一管理和分级负责相结合的原则。
协同原则与两端核对
-/
def check_64044345efd6_4 : Rule :=
  ⟨"城市道路实行", "统一管理", "分级负责", .combine⟩
theorem rule_64044345efd6_4 (e : Evidence) :
    review check_64044345efd6_4 e = .matched ↔ confirmed check_64044345efd6_4 e :=
  matched_iff check_64044345efd6_4 e
example : tests check_64044345efd6_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

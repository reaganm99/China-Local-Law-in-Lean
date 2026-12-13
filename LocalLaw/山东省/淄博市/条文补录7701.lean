import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第五条（节选）　城市绿化应当因地制宜，以种植树木为主，坚持统一规划、配套建设、建设与养护管理并重的原则。
并重原则与两端核对
-/
def check_367c357a3d58_5 : Rule :=
  ⟨"城市绿化应当因地制宜，以种植树木为主，坚持", "建设", "养护管理", .equalWeight⟩
theorem rule_367c357a3d58_5 (e : Evidence) :
    review check_367c357a3d58_5 e = .matched ↔ confirmed check_367c357a3d58_5 e :=
  matched_iff check_367c357a3d58_5 e
example : tests check_367c357a3d58_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

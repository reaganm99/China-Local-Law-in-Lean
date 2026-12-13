import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第四条（节选）　预防和查处窃电工作应当实行综合治理、预防为主、防范与查处相结合的原则。
协同原则与两端核对
-/
def check_a2babab9d3f5_4 : Rule :=
  ⟨"预防和查处窃电工作应当实行", "防范", "查处", .combine⟩
theorem rule_a2babab9d3f5_4 (e : Evidence) :
    review check_a2babab9d3f5_4 e = .matched ↔ confirmed check_a2babab9d3f5_4 e :=
  matched_iff check_a2babab9d3f5_4 e
example : tests check_a2babab9d3f5_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

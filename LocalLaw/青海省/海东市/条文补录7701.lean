import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第三条（节选）　地质灾害预防和治理工作坚持预防为主、统筹规划、群测群防、治理和避险搬迁相结合的原则。
协同原则与两端核对
-/
def check_90613f378254_3 : Rule :=
  ⟨"地质灾害预防和治理工作坚持", "治理", "避险搬迁", .combine⟩
theorem rule_90613f378254_3 (e : Evidence) :
    review check_90613f378254_3 e = .matched ↔ confirmed check_90613f378254_3 e :=
  matched_iff check_90613f378254_3 e
example : tests check_90613f378254_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

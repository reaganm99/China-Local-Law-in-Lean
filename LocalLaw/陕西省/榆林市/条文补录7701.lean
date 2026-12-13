import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第三条（节选）　文明行为促进工作应当坚持法治与德治相结合、规范与倡导相结合、自律与他律相结合、奖励与惩戒相结合的原则，
协同原则与两端核对
-/
def check_e047652abb26_3 : Rule :=
  ⟨"文明行为促进工作应当坚持", "法治", "德治", .combine⟩
theorem rule_e047652abb26_3 (e : Evidence) :
    review check_e047652abb26_3 e = .matched ↔ confirmed check_e047652abb26_3 e :=
  matched_iff check_e047652abb26_3 e
example : tests check_e047652abb26_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第三条（节选）　文明行为促进工作应当坚持法治与德治相结合、规范与治理相结合、政府主导与社会共治相结合、鼓励与惩戒相结合的原则，
协同原则与两端核对
-/
def check_75944c281c74_3 : Rule :=
  ⟨"文明行为促进工作应当坚持", "法治", "德治", .combine⟩
theorem rule_75944c281c74_3 (e : Evidence) :
    review check_75944c281c74_3 e = .matched ↔ confirmed check_75944c281c74_3 e :=
  matched_iff check_75944c281c74_3 e
example : tests check_75944c281c74_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

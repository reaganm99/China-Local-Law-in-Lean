import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第三条（节选）　住宅小区物业管理活动应当坚持党建引领、业主自治、专业服务与依法监管相结合的原则，
协同原则与两端核对
-/
def check_edf1389b5a53_3 : Rule :=
  ⟨"住宅小区物业管理活动应当坚持", "专业服务", "依法监管", .combine⟩
theorem rule_edf1389b5a53_3 (e : Evidence) :
    review check_edf1389b5a53_3 e = .matched ↔ confirmed check_edf1389b5a53_3 e :=
  matched_iff check_edf1389b5a53_3 e
example : tests check_edf1389b5a53_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

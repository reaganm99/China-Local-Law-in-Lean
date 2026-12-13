import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第二十六条（节选）　实施行政强制，应当遵循合法、适当、教育与强制相结合的原则，
协同原则与两端核对
-/
def check_61756dabb70e_26 : Rule :=
  ⟨"实施行政强制，应当遵循", "教育", "强制", .combine⟩
theorem rule_61756dabb70e_26 (e : Evidence) :
    review check_61756dabb70e_26 e = .matched ↔ confirmed check_61756dabb70e_26 e :=
  matched_iff check_61756dabb70e_26 e
example : tests check_61756dabb70e_26 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

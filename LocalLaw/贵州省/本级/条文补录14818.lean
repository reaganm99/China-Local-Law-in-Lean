import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第六十四条（节选）　行政强制应当遵循合法、适当、教育与强制相结合的原则，
协同原则与两端核对
-/
def check_dfdc5c01499e_64 : Rule :=
  ⟨"行政强制应当遵循", "教育", "强制", .combine⟩
theorem rule_dfdc5c01499e_64 (e : Evidence) :
    review check_dfdc5c01499e_64 e = .matched ↔ confirmed check_dfdc5c01499e_64 e :=
  matched_iff check_dfdc5c01499e_64 e
example : tests check_dfdc5c01499e_64 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

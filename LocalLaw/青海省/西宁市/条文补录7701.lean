import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第五条（节选）　城建档案管理坚持集中管理与分级管理相结合的原则，
协同原则与两端核对
-/
def check_a064dd8dea17_5 : Rule :=
  ⟨"城建档案管理坚持", "集中管理", "分级管理", .combine⟩
theorem rule_a064dd8dea17_5 (e : Evidence) :
    review check_a064dd8dea17_5 e = .matched ↔ confirmed check_a064dd8dea17_5 e :=
  matched_iff check_a064dd8dea17_5 e
example : tests check_a064dd8dea17_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

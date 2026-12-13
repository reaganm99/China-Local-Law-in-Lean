import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第四条（节选）　地下空间规划应当坚持统筹安排、综合建设、合理利用、地下与地表相协调的原则，
协同原则与两端核对
-/
def check_d8950c058a24_4 : Rule :=
  ⟨"地下空间规划应当坚持", "地下", "地表", .coordinate⟩
theorem rule_d8950c058a24_4 (e : Evidence) :
    review check_d8950c058a24_4 e = .matched ↔ confirmed check_d8950c058a24_4 e :=
  matched_iff check_d8950c058a24_4 e
example : tests check_d8950c058a24_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

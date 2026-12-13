import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第四十六条（节选）　有关部门实施行政处罚，应当坚持处罚与教育相结合的原则。
协同原则与两端核对
-/
def check_f3ddab4cf500_46 : Rule :=
  ⟨"有关部门实施行政处罚，应当坚持", "处罚", "教育", .combine⟩
theorem rule_f3ddab4cf500_46 (e : Evidence) :
    review check_f3ddab4cf500_46 e = .matched ↔ confirmed check_f3ddab4cf500_46 e :=
  matched_iff check_f3ddab4cf500_46 e
example : tests check_f3ddab4cf500_46 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

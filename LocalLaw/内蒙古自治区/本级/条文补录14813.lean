import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第二十二条（节选）　计量监督实行日常监督与重点监督相结合。
协同原则与两端核对
-/
def check_67c8054eef66_22 : Rule :=
  ⟨"计量监督实行", "日常监督", "重点监督", .combine⟩
theorem rule_67c8054eef66_22 (e : Evidence) :
    review check_67c8054eef66_22 e = .matched ↔ confirmed check_67c8054eef66_22 e :=
  matched_iff check_67c8054eef66_22 e
example : tests check_67c8054eef66_22 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

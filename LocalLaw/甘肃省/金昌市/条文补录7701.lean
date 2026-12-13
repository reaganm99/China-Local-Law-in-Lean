import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第三条（节选）　城市市容和环境卫生管理工作，实行统一领导、分区负责、专业人员管理与群众管理相结合的原则。
协同原则与两端核对
-/
def check_70b5883bd33c_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作，实行", "专业人员管理", "群众管理", .combine⟩
theorem rule_70b5883bd33c_3 (e : Evidence) :
    review check_70b5883bd33c_3 e = .matched ↔ confirmed check_70b5883bd33c_3 e :=
  matched_iff check_70b5883bd33c_3 e
example : tests check_70b5883bd33c_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

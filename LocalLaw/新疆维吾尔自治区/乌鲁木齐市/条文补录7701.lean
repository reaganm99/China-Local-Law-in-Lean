import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第四条（节选）　城市市容环境卫生工作实行统一管理与分级负责相结合，
协同原则与两端核对
-/
def check_c566d4a0ec6d_4 : Rule :=
  ⟨"城市市容环境卫生工作实行", "统一管理", "分级负责", .combine⟩
theorem rule_c566d4a0ec6d_4 (e : Evidence) :
    review check_c566d4a0ec6d_4 e = .matched ↔ confirmed check_c566d4a0ec6d_4 e :=
  matched_iff check_c566d4a0ec6d_4 e
example : tests check_c566d4a0ec6d_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

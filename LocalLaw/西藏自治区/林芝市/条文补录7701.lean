import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第三条（节选）　市容和环境卫生管理工作实行统一领导、分级负责、属地管理、部门协作、专业运营、公众参与、社会监督、教育与处罚相结合的原则。
协同原则与两端核对
-/
def check_c6fdfacb15a4_3 : Rule :=
  ⟨"市容和环境卫生管理工作实行", "教育", "处罚", .combine⟩
theorem rule_c6fdfacb15a4_3 (e : Evidence) :
    review check_c6fdfacb15a4_3 e = .matched ↔ confirmed check_c6fdfacb15a4_3 e :=
  matched_iff check_c6fdfacb15a4_3 e
example : tests check_c6fdfacb15a4_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

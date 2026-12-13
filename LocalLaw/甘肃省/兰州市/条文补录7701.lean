import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第三条（节选）　养犬管理遵循养犬人自律为主、基层组织参与、社会公众监督和政府部门监管相结合的原则。
协同原则与两端核对
-/
def check_f2baaa8d7e87_3 : Rule :=
  ⟨"养犬管理遵循", "社会公众监督", "政府部门监管", .combine⟩
theorem rule_f2baaa8d7e87_3 (e : Evidence) :
    review check_f2baaa8d7e87_3 e = .matched ↔ confirmed check_f2baaa8d7e87_3 e :=
  matched_iff check_f2baaa8d7e87_3 e
example : tests check_f2baaa8d7e87_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

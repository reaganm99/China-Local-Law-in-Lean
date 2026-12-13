import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第三条（节选）　本市将物业管理活动纳入社区治理体系，坚持党委领导下的业主自治和政府依法监管相结合原则，
协同原则与两端核对
-/
def check_a896823fe225_3 : Rule :=
  ⟨"本市将物业管理活动纳入社区治理体系，坚持", "党委领导下的业主自治", "政府依法监管", .combine⟩
theorem rule_a896823fe225_3 (e : Evidence) :
    review check_a896823fe225_3 e = .matched ↔ confirmed check_a896823fe225_3 e :=
  matched_iff check_a896823fe225_3 e
example : tests check_a896823fe225_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

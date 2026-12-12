import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第四十九条（节选）　接到投诉、举报的部门、调解组织或者行业协会应当及时处理。
履行时间限定核对
-/
def check_4a84919ae7a7_49 : Rule :=
  ⟨"接到投诉、举报的部门、调解组织或者行业协会应当", "处理", .timely, none⟩
theorem rule_4a84919ae7a7_49 (e : Evidence) :
    review check_4a84919ae7a7_49 e = .met ↔ fulfilled check_4a84919ae7a7_49 e :=
  met_iff check_4a84919ae7a7_49 e
example : tests check_4a84919ae7a7_49 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

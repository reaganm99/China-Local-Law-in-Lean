import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第八条（节选）　任何单位和个人都有权劝阻、投诉、举报违法养犬行为，有关部门应当及时处理投诉、举报事项。
履行时间限定核对
-/
def check_c14790ea3bc6_8 : Rule :=
  ⟨"任何单位和个人都有权劝阻、投诉、举报违法养犬行为，有关部门应当", "处理投诉、举报事项", .timely, none⟩
theorem rule_c14790ea3bc6_8 (e : Evidence) :
    review check_c14790ea3bc6_8 e = .met ↔ fulfilled check_c14790ea3bc6_8 e :=
  met_iff check_c14790ea3bc6_8 e
example : tests check_c14790ea3bc6_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

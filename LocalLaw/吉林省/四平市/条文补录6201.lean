import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文节选
第十条（节选）　各级人民政府及其有关部门、有关单位应当及时、准确地公开政务信息，
履行双限定核对
-/
def check_2241d44201ff_10 : Rule :=
  ⟨"各级人民政府及其有关部门、有关单位应当", "地公开政务信息", .timely, (some .accurate)⟩
theorem rule_2241d44201ff_10 (e : Evidence) :
    review check_2241d44201ff_10 e = .met ↔ fulfilled check_2241d44201ff_10 e :=
  met_iff check_2241d44201ff_10 e
example : tests check_2241d44201ff_10 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第四十三条（节选）　任何单位和个人有权对黄果树旅游景区建设过程中的违法行为进行投诉举报，接到投诉举报的部门应当及时依法处理，
履行时间限定核对
-/
def check_e8b59fe22a8a_43 : Rule :=
  ⟨"任何单位和个人有权对黄果树旅游景区建设过程中的违法行为进行投诉举报，接到投诉举报的部门应当", "依法处理", .timely, none⟩
theorem rule_e8b59fe22a8a_43 (e : Evidence) :
    review check_e8b59fe22a8a_43 e = .met ↔ fulfilled check_e8b59fe22a8a_43 e :=
  met_iff check_e8b59fe22a8a_43 e
example : tests check_e8b59fe22a8a_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

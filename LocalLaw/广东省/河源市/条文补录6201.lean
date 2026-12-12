import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第二十三条（节选）　单位、个人应当主动关注本地暴雨动态、及时获取暴雨灾害预警信息，
履行方式限定核对
-/
def check_6d983bd94006_23 : Rule :=
  ⟨"单位、个人应当", "关注本地暴雨动态、及时获取暴雨灾害预警信息", .proactive, none⟩
theorem rule_6d983bd94006_23 (e : Evidence) :
    review check_6d983bd94006_23 e = .met ↔ fulfilled check_6d983bd94006_23 e :=
  met_iff check_6d983bd94006_23 e
example : tests check_6d983bd94006_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

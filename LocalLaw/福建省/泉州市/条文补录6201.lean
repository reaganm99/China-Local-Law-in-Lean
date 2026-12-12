import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第十六条（节选）　孤独症儿童父母或者其他监护人应当主动学习家庭干预手册，
履行方式限定核对
-/
def check_1cb202aeb7f6_16 : Rule :=
  ⟨"孤独症儿童父母或者其他监护人应当", "学习家庭干预手册", .proactive, none⟩
theorem rule_1cb202aeb7f6_16 (e : Evidence) :
    review check_1cb202aeb7f6_16 e = .met ↔ fulfilled check_1cb202aeb7f6_16 e :=
  met_iff check_1cb202aeb7f6_16 e
example : tests check_1cb202aeb7f6_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

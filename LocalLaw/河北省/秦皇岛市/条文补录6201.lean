import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第二十一条（节选）　已废弃的杆、管、箱等设施，所有人或者管理人应当及时拆除。
履行时间限定核对
-/
def check_8187ee855d7d_21 : Rule :=
  ⟨"已废弃的杆、管、箱等设施，所有人或者管理人应当", "拆除", .timely, none⟩
theorem rule_8187ee855d7d_21 (e : Evidence) :
    review check_8187ee855d7d_21 e = .met ↔ fulfilled check_8187ee855d7d_21 e :=
  met_iff check_8187ee855d7d_21 e
example : tests check_8187ee855d7d_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

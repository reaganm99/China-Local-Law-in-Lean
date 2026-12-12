import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第七条（节选）　气象主管机构所属的气象台站应当无偿为单位和个人提供保险理赔所需的气象灾害证明材料。
履行方式限定核对
-/
def check_5f9258328499_7 : Rule :=
  ⟨"气象主管机构所属的气象台站应当", "为单位和个人提供保险理赔所需的气象灾害证明材料", .free, none⟩
theorem rule_5f9258328499_7 (e : Evidence) :
    review check_5f9258328499_7 e = .met ↔ fulfilled check_5f9258328499_7 e :=
  met_iff check_5f9258328499_7 e
example : tests check_5f9258328499_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

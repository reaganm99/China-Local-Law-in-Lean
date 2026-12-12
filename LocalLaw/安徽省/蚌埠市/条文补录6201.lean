import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第二十七条（节选）　任何组织和个人发现执法人员有违法行为的，有权向其所在单位、上级主管部门或者监察机关检举，接到检举的部门或者机关应当及时调查处理。
履行时间限定核对
-/
def check_4f39c0c07268_27 : Rule :=
  ⟨"任何组织和个人发现执法人员有违法行为的，有权向其所在单位、上级主管部门或者监察机关检举，接到检举的部门或者机关应当", "调查处理", .timely, none⟩
theorem rule_4f39c0c07268_27 (e : Evidence) :
    review check_4f39c0c07268_27 e = .met ↔ fulfilled check_4f39c0c07268_27 e :=
  met_iff check_4f39c0c07268_27 e
example : tests check_4f39c0c07268_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

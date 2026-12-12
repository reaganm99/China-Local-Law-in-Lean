import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第四十六条（节选）　建设单位、业主委员会或者其他业主组织将验收合格的供水、供电、供气、通信、有线电视等设施设备移交给相关专业单位，相关专业单位应当及时接收。
履行时间限定核对
-/
def check_2a6797460486_46 : Rule :=
  ⟨"建设单位、业主委员会或者其他业主组织将验收合格的供水、供电、供气、通信、有线电视等设施设备移交给相关专业单位，相关专业单位应当", "接收", .timely, none⟩
theorem rule_2a6797460486_46 (e : Evidence) :
    review check_2a6797460486_46 e = .met ↔ fulfilled check_2a6797460486_46 e :=
  met_iff check_2a6797460486_46 e
example : tests check_2a6797460486_46 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

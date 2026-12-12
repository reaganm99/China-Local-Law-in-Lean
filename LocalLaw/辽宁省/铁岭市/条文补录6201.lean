import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第十一条（节选）　栽培、整修或者其他作业留下的渣土、枝叶等，管理单位、个人或者作业者应当及时清除。
履行时间限定核对
-/
def check_833ce8ac83b0_11 : Rule :=
  ⟨"栽培、整修或者其他作业留下的渣土、枝叶等，管理单位、个人或者作业者应当", "清除", .timely, none⟩
theorem rule_833ce8ac83b0_11 (e : Evidence) :
    review check_833ce8ac83b0_11 e = .met ↔ fulfilled check_833ce8ac83b0_11 e :=
  met_iff check_833ce8ac83b0_11 e
example : tests check_833ce8ac83b0_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

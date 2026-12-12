import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第二十一条（节选）　在城镇道路范围内因挖掘路面，绿化作业或者清理、维修管道、检查井、沟渠等作业产生的废弃物，作业人应当及时清理。
履行时间限定核对
-/
def check_421bb1e539e8_21 : Rule :=
  ⟨"在城镇道路范围内因挖掘路面，绿化作业或者清理、维修管道、检查井、沟渠等作业产生的废弃物，作业人应当", "清理", .timely, none⟩
theorem rule_421bb1e539e8_21 (e : Evidence) :
    review check_421bb1e539e8_21 e = .met ↔ fulfilled check_421bb1e539e8_21 e :=
  met_iff check_421bb1e539e8_21 e
example : tests check_421bb1e539e8_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第三十二条（节选）　清理窨井淤泥或者栽培、修剪树木、花草等作业产生废弃物的，管理单位、个人或者作业者应当及时清除。
履行时间限定核对
-/
def check_1a2c3b94b74e_32 : Rule :=
  ⟨"清理窨井淤泥或者栽培、修剪树木、花草等作业产生废弃物的，管理单位、个人或者作业者应当", "清除", .timely, none⟩
theorem rule_1a2c3b94b74e_32 (e : Evidence) :
    review check_1a2c3b94b74e_32 e = .met ↔ fulfilled check_1a2c3b94b74e_32 e :=
  met_iff check_1a2c3b94b74e_32 e
example : tests check_1a2c3b94b74e_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

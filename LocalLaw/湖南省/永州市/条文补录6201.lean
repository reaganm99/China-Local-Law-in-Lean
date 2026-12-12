import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第二十九条（节选）　因栽培、修剪树木、花草、浇灌植物等园林绿化养护作业产生的枝叶、泥土等废弃物，作业单位或者个人应当及时清除。
履行时间限定核对
-/
def check_4d364b380e72_29 : Rule :=
  ⟨"因栽培、修剪树木、花草、浇灌植物等园林绿化养护作业产生的枝叶、泥土等废弃物，作业单位或者个人应当", "清除", .timely, none⟩
theorem rule_4d364b380e72_29 (e : Evidence) :
    review check_4d364b380e72_29 e = .met ↔ fulfilled check_4d364b380e72_29 e :=
  met_iff check_4d364b380e72_29 e
example : tests check_4d364b380e72_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

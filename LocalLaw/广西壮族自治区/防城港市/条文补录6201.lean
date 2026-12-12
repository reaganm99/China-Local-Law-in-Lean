import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第四十条（节选）　维修、清疏排水管道、沟渠，栽培、修剪树木花卉，或者维修、更换路灯、电杆以及其他公共设施所产生的废弃物，作业单位应当及时清理。
履行时间限定核对
-/
def check_4ea739918036_40 : Rule :=
  ⟨"维修、清疏排水管道、沟渠，栽培、修剪树木花卉，或者维修、更换路灯、电杆以及其他公共设施所产生的废弃物，作业单位应当", "清理", .timely, none⟩
theorem rule_4ea739918036_40 (e : Evidence) :
    review check_4ea739918036_40 e = .met ↔ fulfilled check_4ea739918036_40 e :=
  met_iff check_4ea739918036_40 e
example : tests check_4ea739918036_40 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

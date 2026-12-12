import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第三十八条（节选）　打捞的漂浮物、水生植物和动物尸体应当及时清运，
履行时间限定核对
-/
def check_5958eb69a7e1_38 : Rule :=
  ⟨"打捞的漂浮物、水生植物和动物尸体应当", "清运", .timely, none⟩
theorem rule_5958eb69a7e1_38 (e : Evidence) :
    review check_5958eb69a7e1_38 e = .met ↔ fulfilled check_5958eb69a7e1_38 e :=
  met_iff check_5958eb69a7e1_38 e
example : tests check_5958eb69a7e1_38 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第二十一条（节选）　打捞的漂浮物、水生植物和动物尸体应当及时清运，
履行时间限定核对
-/
def check_1a77aa2fed82_21 : Rule :=
  ⟨"打捞的漂浮物、水生植物和动物尸体应当", "清运", .timely, none⟩
theorem rule_1a77aa2fed82_21 (e : Evidence) :
    review check_1a77aa2fed82_21 e = .met ↔ fulfilled check_1a77aa2fed82_21 e :=
  met_iff check_1a77aa2fed82_21 e
example : tests check_1a77aa2fed82_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第四十六条（节选）　在城市道路管理范围内维修、清疏排水管道、沟渠，栽培、修剪树木花卉，或者维修、更换路灯、电线杆及其他公共设施所产生的废弃物，作业单位应当及时清理。
履行时间限定核对
-/
def check_cd9587d1fa35_46 : Rule :=
  ⟨"在城市道路管理范围内维修、清疏排水管道、沟渠，栽培、修剪树木花卉，或者维修、更换路灯、电线杆及其他公共设施所产生的废弃物，作业单位应当", "清理", .timely, none⟩
theorem rule_cd9587d1fa35_46 (e : Evidence) :
    review check_cd9587d1fa35_46 e = .met ↔ fulfilled check_cd9587d1fa35_46 e :=
  met_iff check_cd9587d1fa35_46 e
example : tests check_cd9587d1fa35_46 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

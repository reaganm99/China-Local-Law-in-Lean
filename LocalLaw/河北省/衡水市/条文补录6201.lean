import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第二十九条（节选）　新建、改建地下管线，清掏下水道等工程作业留下的渣土、污泥等废弃物，施工单位应当及时清除。
履行时间限定核对
-/
def check_9967c2792ecc_29 : Rule :=
  ⟨"新建、改建地下管线，清掏下水道等工程作业留下的渣土、污泥等废弃物，施工单位应当", "清除", .timely, none⟩
theorem rule_9967c2792ecc_29 (e : Evidence) :
    review check_9967c2792ecc_29 e = .met ↔ fulfilled check_9967c2792ecc_29 e :=
  met_iff check_9967c2792ecc_29 e
example : tests check_9967c2792ecc_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第二十七条（节选）　打捞的漂浮物、水生植物和动物尸体应当及时清运，
履行时间限定核对
-/
def check_d15d64d8fec7_27 : Rule :=
  ⟨"打捞的漂浮物、水生植物和动物尸体应当", "清运", .timely, none⟩
theorem rule_d15d64d8fec7_27 (e : Evidence) :
    review check_d15d64d8fec7_27 e = .met ↔ fulfilled check_d15d64d8fec7_27 e :=
  met_iff check_d15d64d8fec7_27 e
example : tests check_d15d64d8fec7_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

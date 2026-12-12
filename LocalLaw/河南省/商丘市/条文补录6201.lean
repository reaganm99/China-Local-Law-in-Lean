import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第十二条（节选）　现有中小学校、幼儿园用地面积、建筑面积和办学规模等未达到国家、省规定标准，具备改建、扩建条件的，编制中小学校、幼儿园布局专项规划时应当优先作出相应的改建、扩建规划。
履行方式限定核对
-/
def check_66a9bb86ca12_12 : Rule :=
  ⟨"现有中小学校、幼儿园用地面积、建筑面积和办学规模等未达到国家、省规定标准，具备改建、扩建条件的，编制中小学校、幼儿园布局专项规划时应当", "作出相应的改建、扩建规划", .priority, none⟩
theorem rule_66a9bb86ca12_12 (e : Evidence) :
    review check_66a9bb86ca12_12 e = .met ↔ fulfilled check_66a9bb86ca12_12 e :=
  met_iff check_66a9bb86ca12_12 e
example : tests check_66a9bb86ca12_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第二十七条（节选）　城市公共供水企业在施工、检查、维修或者抄表时，工作人员应当主动出示证件并说明事由，
履行方式限定核对
-/
def check_ec39fe8976c3_27 : Rule :=
  ⟨"城市公共供水企业在施工、检查、维修或者抄表时，工作人员应当", "出示证件并说明事由", .proactive, none⟩
theorem rule_ec39fe8976c3_27 (e : Evidence) :
    review check_ec39fe8976c3_27 e = .met ↔ fulfilled check_ec39fe8976c3_27 e :=
  met_iff check_ec39fe8976c3_27 e
example : tests check_ec39fe8976c3_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

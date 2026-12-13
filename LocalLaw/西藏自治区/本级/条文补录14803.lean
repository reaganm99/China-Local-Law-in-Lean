import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第三十条（节选）　旱情解除后，县级以上人民政府防汛抗旱指挥机构应当及时组织有关部门或者委托具有灾害评估专业资质的单位对干旱灾害影响、损失情况以及抗旱工作成效进行分析和评估，
履行时间限定核对
-/
def check_cc96109000b4_30 : Rule :=
  ⟨"旱情解除后，县级以上人民政府防汛抗旱指挥机构应当", "组织有关部门或者委托具有灾害评估专业资质的单位对干旱灾害影响、损失情况以及抗旱工作成效进行分析和评估", .timely, none⟩
theorem rule_cc96109000b4_30 (e : Evidence) :
    review check_cc96109000b4_30 e = .met ↔ fulfilled check_cc96109000b4_30 e :=
  met_iff check_cc96109000b4_30 e
example : tests check_cc96109000b4_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

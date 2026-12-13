import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第十四条（节选）　由该单位或管理部门提出意见
原句承办机关与指定办理环节
-/
def check_757790bf5f3e_14 : Rule :=
  ⟨"", false, .department, "该单位或管理部门", .drafting, "提出意见"⟩
theorem rule_757790bf5f3e_14 (e : Evidence) :
    review check_757790bf5f3e_14 e = .matched ↔ confirmed check_757790bf5f3e_14 e :=
  matched_iff check_757790bf5f3e_14 e
example : tests check_757790bf5f3e_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第八条（节选）　由上一级森林防火指挥机构协调建立森林防火联防组织
原句承办机关与指定办理环节
-/
def check_2dab0be2905e_8 : Rule :=
  ⟨"", false, .agency, "上一级森林防火指挥机构", .response, "协调建立森林防火联防组织"⟩
theorem rule_2dab0be2905e_8 (e : Evidence) :
    review check_2dab0be2905e_8 e = .matched ↔ confirmed check_2dab0be2905e_8 e :=
  matched_iff check_2dab0be2905e_8 e
example : tests check_2dab0be2905e_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

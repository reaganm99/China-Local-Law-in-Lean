import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第二十三条（节选）　中小学校、幼儿园将校舍及其土地转为经营性资产的，由教育行政主管部门责令限期改正，
明示承办与办理环节
-/
def check_9ad8c88dbd6b_23 : Rule :=
  ⟨"中小学校、幼儿园将校舍及其土地转为经营性资产的，", false, .department, "教育行政主管部门", .order, "责令限期改正"⟩
theorem rule_9ad8c88dbd6b_23 (e : Evidence) :
    review check_9ad8c88dbd6b_23 e = .matched ↔ confirmed check_9ad8c88dbd6b_23 e :=
  matched_iff check_9ad8c88dbd6b_23 e
example : tests check_9ad8c88dbd6b_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

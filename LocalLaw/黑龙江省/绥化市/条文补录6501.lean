import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第三十九条（节选）　违反本条例第十五条第二款规定，建设单位不将已依法通过规划验收且尚未出售的机动车停车位、车库出租给本物业管理区域内业主使用的，由县级以上物业行政主管部门责令改正，
明示承办与办理环节
-/
def check_ccd3b0747a7a_39 : Rule :=
  ⟨"违反本条例第十五条第二款规定，建设单位不将已依法通过规划验收且尚未出售的机动车停车位、车库出租给本物业管理区域内业主使用的，", false, .department, "县级以上物业行政主管部门", .order, "责令改正"⟩
theorem rule_ccd3b0747a7a_39 (e : Evidence) :
    review check_ccd3b0747a7a_39 e = .matched ↔ confirmed check_ccd3b0747a7a_39 e :=
  matched_iff check_ccd3b0747a7a_39 e
example : tests check_ccd3b0747a7a_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

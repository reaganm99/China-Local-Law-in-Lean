import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第三十四条（节选）　违反本条例第二十三条第二款规定，物业服务企业未按照相关规定公开物业服务内容、服务标准、收费项目、收费标准或者公布失实的，由县级人民政府价格主管部门责令限期改正并依法处罚。
明示承办与办理环节
-/
def check_469875f9e9c1_34 : Rule :=
  ⟨"违反本条例第二十三条第二款规定，物业服务企业未按照相关规定公开物业服务内容、服务标准、收费项目、收费标准或者公布失实的，", false, .department, "县级人民政府价格主管部门", .order, "责令限期改正并依法处罚"⟩
theorem rule_469875f9e9c1_34 (e : Evidence) :
    review check_469875f9e9c1_34 e = .matched ↔ confirmed check_469875f9e9c1_34 e :=
  matched_iff check_469875f9e9c1_34 e
example : tests check_469875f9e9c1_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

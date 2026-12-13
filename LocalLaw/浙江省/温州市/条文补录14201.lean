import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第六十九条（节选）　业主、业主组织及其成员、物业服务人违反本条例第五十七条第四款规定，骗取、侵占物业专项维修资金的，由物业管理主管部门责令退还骗取、侵占的专项维修资金，
明示承办与办理环节
-/
def check_a02c5e47175c_69 : Rule :=
  ⟨"业主、业主组织及其成员、物业服务人违反本条例第五十七条第四款规定，骗取、侵占物业专项维修资金的，", false, .department, "物业管理主管部门", .order, "责令退还骗取、侵占的专项维修资金"⟩
theorem rule_a02c5e47175c_69 (e : Evidence) :
    review check_a02c5e47175c_69 e = .matched ↔ confirmed check_a02c5e47175c_69 e :=
  matched_iff check_a02c5e47175c_69 e
example : tests check_a02c5e47175c_69 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

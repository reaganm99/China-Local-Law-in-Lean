import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第三十六条（节选）　违反本办法第二十八条第四项规定，由城市管理行政主管部门责令限期改正，
明示承办与办理环节
-/
def check_c885bab9d078_36 : Rule :=
  ⟨"违反本办法第二十八条第四项规定，", false, .department, "城市管理行政主管部门", .order, "责令限期改正"⟩
theorem rule_c885bab9d078_36 (e : Evidence) :
    review check_c885bab9d078_36 e = .matched ↔ confirmed check_c885bab9d078_36 e :=
  matched_iff check_c885bab9d078_36 e
example : tests check_c885bab9d078_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

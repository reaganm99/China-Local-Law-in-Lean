import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第十八条（节选）　由县级以上人民政府林业行政主管部门审查批准
原句承办机关与指定办理环节
-/
def check_6ef9ae6f3ce0_18 : Rule :=
  ⟨"", false, .department, "县级以上人民政府林业行政主管部门", .approval, "审查批准"⟩
theorem rule_6ef9ae6f3ce0_18 (e : Evidence) :
    review check_6ef9ae6f3ce0_18 e = .matched ↔ confirmed check_6ef9ae6f3ce0_18 e :=
  matched_iff check_6ef9ae6f3ce0_18 e
example : tests check_6ef9ae6f3ce0_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

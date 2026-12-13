import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第三十六条（节选）　由农业农村主管部门责令改正
原句承办机关与指定办理环节
-/
def check_d1a1f976935f_36 : Rule :=
  ⟨"", false, .department, "农业农村主管部门", .order, "责令改正"⟩
theorem rule_d1a1f976935f_36 (e : Evidence) :
    review check_d1a1f976935f_36 e = .matched ↔ confirmed check_d1a1f976935f_36 e :=
  matched_iff check_d1a1f976935f_36 e
example : tests check_d1a1f976935f_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

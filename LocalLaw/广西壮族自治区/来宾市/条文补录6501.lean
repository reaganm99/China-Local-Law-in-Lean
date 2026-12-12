import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第十八条（节选）　建设控制地带内的保护管理工作，由忻城县人民政府组织文物、国土资源、住房和城乡建设等部门共同负责。
明示承办与办理环节
-/
def check_d6eb366b492e_18 : Rule :=
  ⟨"建设控制地带内的保护管理工作，", false, .government, "忻城县人民政府", .operation, "组织文物、国土资源、住房和城乡建设等部门共同负责"⟩
theorem rule_d6eb366b492e_18 (e : Evidence) :
    review check_d6eb366b492e_18 e = .matched ↔ confirmed check_d6eb366b492e_18 e :=
  matched_iff check_d6eb366b492e_18 e
example : tests check_d6eb366b492e_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement

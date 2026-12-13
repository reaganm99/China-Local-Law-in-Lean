import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第四十四条（节选）　违反本条例第二十二条规定的，由文化行政主管部门责令其限期改正；
明示承办与办理环节
-/
def check_008e04bcb31b_44 : Rule :=
  ⟨"违反本条例第二十二条规定的，", false, .department, "文化行政主管部门", .order, "责令其限期改正"⟩
theorem rule_008e04bcb31b_44 (e : Evidence) :
    review check_008e04bcb31b_44 e = .matched ↔ confirmed check_008e04bcb31b_44 e :=
  matched_iff check_008e04bcb31b_44 e
example : tests check_008e04bcb31b_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

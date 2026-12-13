import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第二十二条（节选）　由城市建设管理行政部门责令改正
原句承办机关与指定办理环节
-/
def check_c11c48ceb4c5_22 : Rule :=
  ⟨"", false, .department, "城市建设管理行政部门", .order, "责令改正"⟩
theorem rule_c11c48ceb4c5_22 (e : Evidence) :
    review check_c11c48ceb4c5_22 e = .matched ↔ confirmed check_c11c48ceb4c5_22 e :=
  matched_iff check_c11c48ceb4c5_22 e
example : tests check_c11c48ceb4c5_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

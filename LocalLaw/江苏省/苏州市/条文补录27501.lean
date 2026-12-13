import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第十条（节选）　由农业农村部门统一制定
原句承办机关与指定办理环节
-/
def check_62377885dc7e_10 : Rule :=
  ⟨"", false, .department, "农业农村部门", .drafting, "统一制定"⟩
theorem rule_62377885dc7e_10 (e : Evidence) :
    review check_62377885dc7e_10 e = .matched ↔ confirmed check_62377885dc7e_10 e :=
  matched_iff check_62377885dc7e_10 e
example : tests check_62377885dc7e_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

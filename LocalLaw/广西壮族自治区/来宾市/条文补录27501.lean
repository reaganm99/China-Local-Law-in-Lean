import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第十条（节选）　应当由市人民代表大会通过
原句承办机关与指定办理环节
-/
def check_7e25c278474b_10 : Rule :=
  ⟨"应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_7e25c278474b_10 (e : Evidence) :
    review check_7e25c278474b_10 e = .matched ↔ confirmed check_7e25c278474b_10 e :=
  matched_iff check_7e25c278474b_10 e
example : tests check_7e25c278474b_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

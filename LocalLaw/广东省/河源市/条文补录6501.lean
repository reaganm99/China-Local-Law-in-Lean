import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第十六条（节选）　年度立法计划由市人民代表大会常务委员会主任会议通过，
明示承办与办理环节
-/
def check_e7f25b64f67b_16 : Rule :=
  ⟨"年度立法计划", false, .meeting, "市人民代表大会常务委员会主任会议", .approval, "通过"⟩
theorem rule_e7f25b64f67b_16 (e : Evidence) :
    review check_e7f25b64f67b_16 e = .matched ↔ confirmed check_e7f25b64f67b_16 e :=
  matched_iff check_e7f25b64f67b_16 e
example : tests check_e7f25b64f67b_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

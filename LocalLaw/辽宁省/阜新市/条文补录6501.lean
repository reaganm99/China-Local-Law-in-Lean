import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第十六条（节选）　确需改变用途的，需由原审批机关批准。
明示承办与办理环节
-/
def check_51a6279df315_16 : Rule :=
  ⟨"确需改变用途的，需", false, .body, "原审批机关", .approval, "批准"⟩
theorem rule_51a6279df315_16 (e : Evidence) :
    review check_51a6279df315_16 e = .matched ↔ confirmed check_51a6279df315_16 e :=
  matched_iff check_51a6279df315_16 e
example : tests check_51a6279df315_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

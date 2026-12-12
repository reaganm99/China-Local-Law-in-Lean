import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第四条（节选）　(三)法律规定应当由设区的市人民代表大会制定地方性法规的其他事项。
明示承办与办理环节
-/
def check_f5c889cb55a4_4 : Rule :=
  ⟨"(三)法律规定应当", false, .assembly, "设区的市人民代表大会", .drafting, "制定地方性法规的其他事项"⟩
theorem rule_f5c889cb55a4_4 (e : Evidence) :
    review check_f5c889cb55a4_4 e = .matched ↔ confirmed check_f5c889cb55a4_4 e :=
  matched_iff check_f5c889cb55a4_4 e
example : tests check_f5c889cb55a4_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会制定的法规，由常务委员会解释。
明示承办与办理环节
-/
def check_f5c889cb55a4_43 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_f5c889cb55a4_43 (e : Evidence) :
    review check_f5c889cb55a4_43 e = .matched ↔ confirmed check_f5c889cb55a4_43 e :=
  matched_iff check_f5c889cb55a4_43 e
example : tests check_f5c889cb55a4_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

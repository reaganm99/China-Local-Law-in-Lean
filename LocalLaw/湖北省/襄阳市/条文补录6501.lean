import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会通过的地方性法规由常务委员会解释。
明示承办与办理环节
-/
def check_4fa823215d34_43 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_4fa823215d34_43 (e : Evidence) :
    review check_4fa823215d34_43 e = .matched ↔ confirmed check_4fa823215d34_43 e :=
  matched_iff check_4fa823215d34_43 e
example : tests check_4fa823215d34_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

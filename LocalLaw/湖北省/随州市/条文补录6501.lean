import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第四十条（节选）　市人民代表大会及其常务委员会通过的地方性法规由常务委员会解释。
明示承办与办理环节
-/
def check_fa2edce6597d_40 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_fa2edce6597d_40 (e : Evidence) :
    review check_fa2edce6597d_40 e = .matched ↔ confirmed check_fa2edce6597d_40 e :=
  matched_iff check_fa2edce6597d_40 e
example : tests check_fa2edce6597d_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

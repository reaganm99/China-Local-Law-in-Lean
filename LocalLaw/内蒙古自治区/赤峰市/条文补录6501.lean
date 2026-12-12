import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第四十一条（节选）　市人民代表大会及其常务委员会表决通过的地方性法规，由市人民代表大会常务委员会报请自治区人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_68191288a642_41 : Rule :=
  ⟨"市人民代表大会及其常务委员会表决通过的地方性法规，", false, .standing, "市人民代表大会常务委员会", .submission, "报请自治区人民代表大会常务委员会批准"⟩
theorem rule_68191288a642_41 (e : Evidence) :
    review check_68191288a642_41 e = .matched ↔ confirmed check_68191288a642_41 e :=
  matched_iff check_68191288a642_41 e
example : tests check_68191288a642_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

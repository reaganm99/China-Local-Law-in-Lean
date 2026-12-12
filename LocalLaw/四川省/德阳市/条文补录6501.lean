import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六十三条（节选）　市人民代表大会及其常务委员会通过的地方性法规，由常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_bf0f55f0c6b3_63 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规，", false, .standing, "常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_bf0f55f0c6b3_63 (e : Evidence) :
    review check_bf0f55f0c6b3_63 e = .matched ↔ confirmed check_bf0f55f0c6b3_63 e :=
  matched_iff check_bf0f55f0c6b3_63 e
example : tests check_bf0f55f0c6b3_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

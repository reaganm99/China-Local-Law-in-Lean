import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会通过的地方性法规，由常务委员会解释。
明示承办与办理环节
-/
def check_f063caa8ad81_48 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_f063caa8ad81_48 (e : Evidence) :
    review check_f063caa8ad81_48 e = .matched ↔ confirmed check_f063caa8ad81_48 e :=
  matched_iff check_f063caa8ad81_48 e
example : tests check_f063caa8ad81_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

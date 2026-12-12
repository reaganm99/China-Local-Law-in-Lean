import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第四十八条（节选）　市地方性法规的规定需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用法规规定的，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_eda75d09a9c1_48 : Rule :=
  ⟨"市地方性法规的规定需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用法规规定的，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_eda75d09a9c1_48 (e : Evidence) :
    review check_eda75d09a9c1_48 e = .matched ↔ confirmed check_eda75d09a9c1_48 e :=
  matched_iff check_eda75d09a9c1_48 e
example : tests check_eda75d09a9c1_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

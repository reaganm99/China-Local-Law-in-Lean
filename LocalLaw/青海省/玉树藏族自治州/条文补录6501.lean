import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第四十七条（节选）　自治州人民代表大会及其常务委员会制定的自治条例、单行条例、地方性法规，需要进一步明确含义或者制定后出现新的情况需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_210033aa5c82_47 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会制定的自治条例、单行条例、地方性法规，需要进一步明确含义或者制定后出现新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_210033aa5c82_47 (e : Evidence) :
    review check_210033aa5c82_47 e = .matched ↔ confirmed check_210033aa5c82_47 e :=
  matched_iff check_210033aa5c82_47 e
example : tests check_210033aa5c82_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

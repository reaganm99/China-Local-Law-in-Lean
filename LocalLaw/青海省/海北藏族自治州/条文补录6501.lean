import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第四十三条（节选）　州人民代表大会制定的自治条例、单行条例、地方性法规，常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_8a2adb595eb6_43 : Rule :=
  ⟨"州人民代表大会制定的自治条例、单行条例、地方性法规，常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_8a2adb595eb6_43 (e : Evidence) :
    review check_8a2adb595eb6_43 e = .matched ↔ confirmed check_8a2adb595eb6_43 e :=
  matched_iff check_8a2adb595eb6_43 e
example : tests check_8a2adb595eb6_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第四十四条（节选）　自治州人民代表大会制定的自治条例、单行条例，自治州人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，由常务委员会负责解释。
明示承办与办理环节
-/
def check_8d757626c2e2_44 : Rule :=
  ⟨"自治州人民代表大会制定的自治条例、单行条例，自治州人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "负责解释"⟩
theorem rule_8d757626c2e2_44 (e : Evidence) :
    review check_8d757626c2e2_44 e = .matched ↔ confirmed check_8d757626c2e2_44 e :=
  matched_iff check_8d757626c2e2_44 e
example : tests check_8d757626c2e2_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

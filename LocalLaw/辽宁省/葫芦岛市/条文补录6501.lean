import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第六十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_5d22049e413e_64 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_5d22049e413e_64 (e : Evidence) :
    review check_5d22049e413e_64 e = .matched ↔ confirmed check_5d22049e413e_64 e :=
  matched_iff check_5d22049e413e_64 e
example : tests check_5d22049e413e_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

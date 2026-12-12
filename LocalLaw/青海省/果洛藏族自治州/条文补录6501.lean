import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第三十条（节选）　自治州人民代表大会审议自治条例、单行条例、地方性法规案，一般经各代表团一次审议后即由主席团决定交付表决。
明示承办与办理环节
-/
def check_07667c5b673a_30 : Rule :=
  ⟨"自治州人民代表大会审议自治条例、单行条例、地方性法规案，一般经各代表团一次审议后即", false, .presidium, "主席团", .decision, "决定交付表决"⟩
theorem rule_07667c5b673a_30 (e : Evidence) :
    review check_07667c5b673a_30 e = .matched ↔ confirmed check_07667c5b673a_30 e :=
  matched_iff check_07667c5b673a_30 e
example : tests check_07667c5b673a_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第五十二条（节选）　人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者自治条例、单行条例、地方性法规制定后出现新的情况，需要明确适用依据的，由常务委员会负责解释。
明示承办与办理环节
-/
def check_07667c5b673a_52 : Rule :=
  ⟨"人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者自治条例、单行条例、地方性法规制定后出现新的情况，需要明确适用依据的，", false, .standing, "常务委员会", .response, "负责解释"⟩
theorem rule_07667c5b673a_52 (e : Evidence) :
    review check_07667c5b673a_52 e = .matched ↔ confirmed check_07667c5b673a_52 e :=
  matched_iff check_07667c5b673a_52 e
example : tests check_07667c5b673a_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

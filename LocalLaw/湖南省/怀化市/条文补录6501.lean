import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第二十八条（节选）　市人民代表大会及其常务委员会表决通过的地方性法规，由市人民代表大会常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_11f709295a9f_28 : Rule :=
  ⟨"市人民代表大会及其常务委员会表决通过的地方性法规，", false, .standing, "市人民代表大会常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_11f709295a9f_28 (e : Evidence) :
    review check_11f709295a9f_28 e = .matched ↔ confirmed check_11f709295a9f_28 e :=
  matched_iff check_11f709295a9f_28 e
example : tests check_11f709295a9f_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第三十条（节选）　市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义，或者地方性法规制定后出现新的情况需要明确适用法规依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_11f709295a9f_30 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义，或者地方性法规制定后出现新的情况需要明确适用法规依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_11f709295a9f_30 (e : Evidence) :
    review check_11f709295a9f_30 e = .matched ↔ confirmed check_11f709295a9f_30 e :=
  matched_iff check_11f709295a9f_30 e
example : tests check_11f709295a9f_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

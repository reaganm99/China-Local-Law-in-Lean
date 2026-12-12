import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第三条（节选）　规定本州重大事项的地方性法规，应当由自治州人民代表大会制定。
明示承办与办理环节
-/
def check_a74a7de74706_3 : Rule :=
  ⟨"规定本州重大事项的地方性法规，应当", false, .assembly, "自治州人民代表大会", .drafting, "制定"⟩
theorem rule_a74a7de74706_3 (e : Evidence) :
    review check_a74a7de74706_3 e = .matched ↔ confirmed check_a74a7de74706_3 e :=
  matched_iff check_a74a7de74706_3 e
example : tests check_a74a7de74706_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第四十三条（节选）　自治州人民代表大会及其常务委员会通过的法规，由常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_a74a7de74706_43 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会通过的法规，", false, .standing, "常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_a74a7de74706_43 (e : Evidence) :
    review check_a74a7de74706_43 e = .matched ↔ confirmed check_a74a7de74706_43 e :=
  matched_iff check_a74a7de74706_43 e
example : tests check_a74a7de74706_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

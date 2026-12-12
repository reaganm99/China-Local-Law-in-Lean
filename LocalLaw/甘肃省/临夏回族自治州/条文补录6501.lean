import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第四条（节选）　规定本州重大事项的地方性法规，应当由州人民代表大会制定。
明示承办与办理环节
-/
def check_33bf3bc0a0e0_4 : Rule :=
  ⟨"规定本州重大事项的地方性法规，应当", false, .assembly, "州人民代表大会", .drafting, "制定"⟩
theorem rule_33bf3bc0a0e0_4 (e : Evidence) :
    review check_33bf3bc0a0e0_4 e = .matched ↔ confirmed check_33bf3bc0a0e0_4 e :=
  matched_iff check_33bf3bc0a0e0_4 e
example : tests check_33bf3bc0a0e0_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第二十一条（节选）　自治州人民政府相关工作部门负责起草的法规案，应当由自治州人民政府司法行政部门审查，
明示承办与办理环节
-/
def check_33bf3bc0a0e0_21 : Rule :=
  ⟨"自治州人民政府相关工作部门负责起草的法规案，应当", false, .department, "自治州人民政府司法行政部门", .approval, "审查"⟩
theorem rule_33bf3bc0a0e0_21 (e : Evidence) :
    review check_33bf3bc0a0e0_21 e = .matched ↔ confirmed check_33bf3bc0a0e0_21 e :=
  matched_iff check_33bf3bc0a0e0_21 e
example : tests check_33bf3bc0a0e0_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

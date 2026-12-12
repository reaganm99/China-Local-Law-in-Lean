import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第六条（节选）　法律规定应当由自治州人民代表大会制定地方性法规的事项，
明示承办与办理环节
-/
def check_1d541eeecafa_6 : Rule :=
  ⟨"法律规定应当", false, .assembly, "自治州人民代表大会", .drafting, "制定地方性法规的事项"⟩
theorem rule_1d541eeecafa_6 (e : Evidence) :
    review check_1d541eeecafa_6 e = .matched ↔ confirmed check_1d541eeecafa_6 e :=
  matched_iff check_1d541eeecafa_6 e
example : tests check_1d541eeecafa_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第十六条（节选）　自治州人民政府有关部门负责起草的法规案，应当由自治州人民政府司法行政部门审查，
明示承办与办理环节
-/
def check_1d541eeecafa_16 : Rule :=
  ⟨"自治州人民政府有关部门负责起草的法规案，应当", false, .department, "自治州人民政府司法行政部门", .approval, "审查"⟩
theorem rule_1d541eeecafa_16 (e : Evidence) :
    review check_1d541eeecafa_16 e = .matched ↔ confirmed check_1d541eeecafa_16 e :=
  matched_iff check_1d541eeecafa_16 e
example : tests check_1d541eeecafa_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第十七条（节选）　市人民政府提出的法规案，可以由市人民政府有关部门起草。
可选承办与办理环节
-/
def check_10332f7df3b4_17 : Rule :=
  ⟨"市人民政府提出的法规案，可以", true, .department, "市人民政府有关部门", .drafting, "起草"⟩
theorem rule_10332f7df3b4_17 (e : Evidence) :
    review check_10332f7df3b4_17 e = .matched ↔ confirmed check_10332f7df3b4_17 e :=
  matched_iff check_10332f7df3b4_17 e
example : tests check_10332f7df3b4_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第四十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规由常务委员会解释。
明示承办与办理环节
-/
def check_10332f7df3b4_45 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_10332f7df3b4_45 (e : Evidence) :
    review check_10332f7df3b4_45 e = .matched ↔ confirmed check_10332f7df3b4_45 e :=
  matched_iff check_10332f7df3b4_45 e
example : tests check_10332f7df3b4_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第三十四条（节选）　本条例应用解释由齐齐哈尔市人民政府负责。
明示承办与办理环节
-/
def check_9ebc8a4e6165_34 : Rule :=
  ⟨"本条例应用解释", false, .government, "齐齐哈尔市人民政府", .operation, "负责"⟩
theorem rule_9ebc8a4e6165_34 (e : Evidence) :
    review check_9ebc8a4e6165_34 e = .matched ↔ confirmed check_9ebc8a4e6165_34 e :=
  matched_iff check_9ebc8a4e6165_34 e
example : tests check_9ebc8a4e6165_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement

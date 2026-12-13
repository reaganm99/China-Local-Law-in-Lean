import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第二十五条（节选）　由省人民政府农业农村主管部门认定
原句承办机关与指定办理环节
-/
def check_d2738782f38e_25 : Rule :=
  ⟨"", false, .department, "省人民政府农业农村主管部门", .decision, "认定"⟩
theorem rule_d2738782f38e_25 (e : Evidence) :
    review check_d2738782f38e_25 e = .matched ↔ confirmed check_d2738782f38e_25 e :=
  matched_iff check_d2738782f38e_25 e
example : tests check_d2738782f38e_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第十九条（节选）　由省人民代表大会常务委员会报全国人民代表大会常务委员会备案
原句承办机关与指定办理环节
-/
def check_c41837ddbaee_19 : Rule :=
  ⟨"", false, .standing, "省人民代表大会常务委员会报全国人民代表大会常务委员会", .operation, "备案"⟩
theorem rule_c41837ddbaee_19 (e : Evidence) :
    review check_c41837ddbaee_19 e = .matched ↔ confirmed check_c41837ddbaee_19 e :=
  matched_iff check_c41837ddbaee_19 e
example : tests check_c41837ddbaee_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第五条（节选）　由教育行政主管部门组织学校主管部门认定
原句承办机关与指定办理环节
-/
def check_3ffcf0a7a46a_5 : Rule :=
  ⟨"", false, .department, "教育行政主管部门", .operation, "组织学校主管部门认定"⟩
theorem rule_3ffcf0a7a46a_5 (e : Evidence) :
    review check_3ffcf0a7a46a_5 e = .matched ↔ confirmed check_3ffcf0a7a46a_5 e :=
  matched_iff check_3ffcf0a7a46a_5 e
example : tests check_3ffcf0a7a46a_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第二十二条（节选）　由省卫生计生行政部门发布
原句承办机关与指定办理环节
-/
def check_56fc0a052800_22 : Rule :=
  ⟨"", false, .department, "省卫生计生行政部门", .publication, "发布"⟩
theorem rule_56fc0a052800_22 (e : Evidence) :
    review check_56fc0a052800_22 e = .matched ↔ confirmed check_56fc0a052800_22 e :=
  matched_iff check_56fc0a052800_22 e
example : tests check_56fc0a052800_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement

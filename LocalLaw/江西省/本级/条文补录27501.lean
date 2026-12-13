import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第二十九条（节选）　由乡镇人民代表大会予以公告
原句承办机关与指定办理环节
-/
def check_7056a9596333_29 : Rule :=
  ⟨"", false, .assembly, "乡镇人民代表大会", .publication, "予以公告"⟩
theorem rule_7056a9596333_29 (e : Evidence) :
    review check_7056a9596333_29 e = .matched ↔ confirmed check_7056a9596333_29 e :=
  matched_iff check_7056a9596333_29 e
example : tests check_7056a9596333_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第十九条（节选）　由县级以上人民政府农业农村主管部门认定
原句承办机关与指定办理环节
-/
def check_e318118f0e45_19 : Rule :=
  ⟨"", false, .department, "县级以上人民政府农业农村主管部门", .decision, "认定"⟩
theorem rule_e318118f0e45_19 (e : Evidence) :
    review check_e318118f0e45_19 e = .matched ↔ confirmed check_e318118f0e45_19 e :=
  matched_iff check_e318118f0e45_19 e
example : tests check_e318118f0e45_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第十九条（节选）　可以由县级以上人民政府依法批准划拨
原句可选承办机关与办理环节
-/
def check_0a05f7f7fd9a_19 : Rule :=
  ⟨"可以", true, .government, "县级以上人民政府", .approval, "依法批准划拨"⟩
theorem rule_0a05f7f7fd9a_19 (e : Evidence) :
    review check_0a05f7f7fd9a_19 e = .matched ↔ confirmed check_0a05f7f7fd9a_19 e :=
  matched_iff check_0a05f7f7fd9a_19 e
example : tests check_0a05f7f7fd9a_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第四十七条（节选）　法规应当自通过之日起十五内，由常务委员会报请自治区人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_c1a3abfdb4f8_47 : Rule :=
  ⟨"法规应当自通过之日起十五内，", false, .standing, "常务委员会", .submission, "报请自治区人民代表大会常务委员会批准"⟩
theorem rule_c1a3abfdb4f8_47 (e : Evidence) :
    review check_c1a3abfdb4f8_47 e = .matched ↔ confirmed check_c1a3abfdb4f8_47 e :=
  matched_iff check_c1a3abfdb4f8_47 e
example : tests check_c1a3abfdb4f8_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第五十三条（节选）　常务委员会审议通过的法规解释，报请自治区人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_c1a3abfdb4f8_53 : Rule :=
  ⟨"常务委员会审议通过的法规解释，报请自治区人民代表大会常务委员会批准后，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_c1a3abfdb4f8_53 (e : Evidence) :
    review check_c1a3abfdb4f8_53 e = .matched ↔ confirmed check_c1a3abfdb4f8_53 e :=
  matched_iff check_c1a3abfdb4f8_53 e
example : tests check_c1a3abfdb4f8_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第二十条（节选）　违反本条例规定，造成须弥山石窟及其环境污染的，由环境保护行政部门责令限期治理并依法给予处罚。
明示承办与办理环节
-/
def check_03a2da79ab3e_20 : Rule :=
  ⟨"违反本条例规定，造成须弥山石窟及其环境污染的，", false, .department, "环境保护行政部门", .order, "责令限期治理并依法给予处罚"⟩
theorem rule_03a2da79ab3e_20 (e : Evidence) :
    review check_03a2da79ab3e_20 e = .matched ↔ confirmed check_03a2da79ab3e_20 e :=
  matched_iff check_03a2da79ab3e_20 e
example : tests check_03a2da79ab3e_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

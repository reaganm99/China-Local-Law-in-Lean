import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第五十三条（节选）　设区的市法规报请广东省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_4bf95396d49a_53 : Rule :=
  ⟨"设区的市法规报请广东省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_4bf95396d49a_53 (e : Evidence) :
    review check_4bf95396d49a_53 e = .matched ↔ confirmed check_4bf95396d49a_53 e :=
  matched_iff check_4bf95396d49a_53 e
example : tests check_4bf95396d49a_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第二十条（节选）　重点建设项目在竣工验收前应当提请档案行政管理部门组织档案预验收，预验收合格后，由档案行政管理部门出具重点建设项目档案认可文件。
明示承办与办理环节
-/
def check_fe9a5c343e04_20 : Rule :=
  ⟨"重点建设项目在竣工验收前应当提请档案行政管理部门组织档案预验收，预验收合格后，", false, .department, "档案行政管理部门", .operation, "出具重点建设项目档案认可文件"⟩
theorem rule_fe9a5c343e04_20 (e : Evidence) :
    review check_fe9a5c343e04_20 e = .matched ↔ confirmed check_fe9a5c343e04_20 e :=
  matched_iff check_fe9a5c343e04_20 e
example : tests check_fe9a5c343e04_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第三十三条（节选）　不属于档案馆收集范围，但对国家、社会和本市具有重要保存价值或者涉及国家安全的档案，由同级档案行政管理部门督促档案保管者改善保管条件，
明示承办与办理环节
-/
def check_fe9a5c343e04_33 : Rule :=
  ⟨"不属于档案馆收集范围，但对国家、社会和本市具有重要保存价值或者涉及国家安全的档案，", false, .department, "同级档案行政管理部门", .supervision, "督促档案保管者改善保管条件"⟩
theorem rule_fe9a5c343e04_33 (e : Evidence) :
    review check_fe9a5c343e04_33 e = .matched ↔ confirmed check_fe9a5c343e04_33 e :=
  matched_iff check_fe9a5c343e04_33 e
example : tests check_fe9a5c343e04_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第四十三条（节选）　本条例的实施细则由市政府制定。
明示承办与办理环节
-/
def check_4ad8bd349c7e_43 : Rule :=
  ⟨"本条例的实施细则", false, .government, "市政府", .drafting, "制定"⟩
theorem rule_4ad8bd349c7e_43 (e : Evidence) :
    review check_4ad8bd349c7e_43 e = .matched ↔ confirmed check_4ad8bd349c7e_43 e :=
  matched_iff check_4ad8bd349c7e_43 e
example : tests check_4ad8bd349c7e_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

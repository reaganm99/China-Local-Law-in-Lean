import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第二十二条（节选）　市人民代表大会制定的地方性法规报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_8cc1596624e5_22 : Rule :=
  ⟨"市人民代表大会制定的地方性法规报经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_8cc1596624e5_22 (e : Evidence) :
    review check_8cc1596624e5_22 e = .matched ↔ confirmed check_8cc1596624e5_22 e :=
  matched_iff check_8cc1596624e5_22 e
example : tests check_8cc1596624e5_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第四十一条（节选）　市人民代表大会常务委员会制定的地方性法规报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_8cc1596624e5_41 : Rule :=
  ⟨"市人民代表大会常务委员会制定的地方性法规报经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_8cc1596624e5_41 (e : Evidence) :
    review check_8cc1596624e5_41 e = .matched ↔ confirmed check_8cc1596624e5_41 e :=
  matched_iff check_8cc1596624e5_41 e
example : tests check_8cc1596624e5_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第五条（节选）　市、县（市、区）人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并由同级消防救援部门负责实施。
明示承办与办理环节
-/
def check_3c46f8904565_5 : Rule :=
  ⟨"市、县（市、区）人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并", false, .department, "同级消防救援部门", .operation, "负责实施"⟩
theorem rule_3c46f8904565_5 (e : Evidence) :
    review check_3c46f8904565_5 e = .matched ↔ confirmed check_3c46f8904565_5 e :=
  matched_iff check_3c46f8904565_5 e
example : tests check_3c46f8904565_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement

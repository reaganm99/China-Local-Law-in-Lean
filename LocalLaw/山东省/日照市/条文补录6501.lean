import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第二十条（节选）　市人民代表大会通过的地方性法规，由市人民代表大会常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_7c2358d84109_20 : Rule :=
  ⟨"市人民代表大会通过的地方性法规，", false, .standing, "市人民代表大会常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_7c2358d84109_20 (e : Evidence) :
    review check_7c2358d84109_20 e = .matched ↔ confirmed check_7c2358d84109_20 e :=
  matched_iff check_7c2358d84109_20 e
example : tests check_7c2358d84109_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第四十一条（节选）　地方性法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_7c2358d84109_41 : Rule :=
  ⟨"地方性法规经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_7c2358d84109_41 (e : Evidence) :
    review check_7c2358d84109_41 e = .matched ↔ confirmed check_7c2358d84109_41 e :=
  matched_iff check_7c2358d84109_41 e
example : tests check_7c2358d84109_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三条（节选）　向陆地一侧延伸的滨海陆地的范围根据保护区域的实际情况，由市人民政府划定并向社会公开，
明示承办与办理环节
-/
def check_12cac828da32_3 : Rule :=
  ⟨"向陆地一侧延伸的滨海陆地的范围根据保护区域的实际情况，", false, .government, "市人民政府", .decision, "划定并向社会公开"⟩
theorem rule_12cac828da32_3 (e : Evidence) :
    review check_12cac828da32_3 e = .matched ↔ confirmed check_12cac828da32_3 e :=
  matched_iff check_12cac828da32_3 e
example : tests check_12cac828da32_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

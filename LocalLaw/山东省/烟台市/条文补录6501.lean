import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第五十七条（节选）　地方性法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_77fa3048e858_57 : Rule :=
  ⟨"地方性法规经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_77fa3048e858_57 (e : Evidence) :
    review check_77fa3048e858_57 e = .matched ↔ confirmed check_77fa3048e858_57 e :=
  matched_iff check_77fa3048e858_57 e
example : tests check_77fa3048e858_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第十五条（节选）　经论证确需修改的，由原编制机关提出修改方案，
明示承办与办理环节
-/
def check_7fc810291c8b_15 : Rule :=
  ⟨"经论证确需修改的，", false, .body, "原编制机关", .drafting, "提出修改方案"⟩
theorem rule_7fc810291c8b_15 (e : Evidence) :
    review check_7fc810291c8b_15 e = .matched ↔ confirmed check_7fc810291c8b_15 e :=
  matched_iff check_7fc810291c8b_15 e
example : tests check_7fc810291c8b_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第四十一条（节选）　市、沿海区（市）人民政府应当加强海水浴场及其周边海域交通安全管理，采取措施防止船、艇、筏、海上设施等侵占游泳区域或者危及游客安全，具体办法由市人民政府组织制定。
明示承办与办理环节
-/
def check_f8f28f0c95a6_41 : Rule :=
  ⟨"市、沿海区（市）人民政府应当加强海水浴场及其周边海域交通安全管理，采取措施防止船、艇、筏、海上设施等侵占游泳区域或者危及游客安全，具体办法", false, .government, "市人民政府", .operation, "组织制定"⟩
theorem rule_f8f28f0c95a6_41 (e : Evidence) :
    review check_f8f28f0c95a6_41 e = .matched ↔ confirmed check_f8f28f0c95a6_41 e :=
  matched_iff check_f8f28f0c95a6_41 e
example : tests check_f8f28f0c95a6_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement

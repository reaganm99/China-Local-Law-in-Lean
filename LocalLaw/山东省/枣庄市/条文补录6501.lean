import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会通过的地方性法规，由市人民代表大会常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_1a1ff0c24bb8_43 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规，", false, .standing, "市人民代表大会常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_1a1ff0c24bb8_43 (e : Evidence) :
    review check_1a1ff0c24bb8_43 e = .matched ↔ confirmed check_1a1ff0c24bb8_43 e :=
  matched_iff check_1a1ff0c24bb8_43 e
example : tests check_1a1ff0c24bb8_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第四十四条（节选）　地方性法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_1a1ff0c24bb8_44 : Rule :=
  ⟨"地方性法规经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_1a1ff0c24bb8_44 (e : Evidence) :
    review check_1a1ff0c24bb8_44 e = .matched ↔ confirmed check_1a1ff0c24bb8_44 e :=
  matched_iff check_1a1ff0c24bb8_44 e
example : tests check_1a1ff0c24bb8_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第五十三条（节选）　市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_1a1ff0c24bb8_53 : Rule :=
  ⟨"市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_1a1ff0c24bb8_53 (e : Evidence) :
    review check_1a1ff0c24bb8_53 e = .matched ↔ confirmed check_1a1ff0c24bb8_53 e :=
  matched_iff check_1a1ff0c24bb8_53 e
example : tests check_1a1ff0c24bb8_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第四十五条（节选）　对破损山体未予修复治理的，由国土资源部门责令限期修复治理，
明示承办与办理环节
-/
def check_0970d1bafc92_45 : Rule :=
  ⟨"对破损山体未予修复治理的，", false, .department, "国土资源部门", .order, "责令限期修复治理"⟩
theorem rule_0970d1bafc92_45 (e : Evidence) :
    review check_0970d1bafc92_45 e = .matched ↔ confirmed check_0970d1bafc92_45 e :=
  matched_iff check_0970d1bafc92_45 e
example : tests check_0970d1bafc92_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第十三条（节选）　饮用水水源保护区的划定，由区（市）人民政府提出划定方案，
明示承办与办理环节
-/
def check_c4070f56d359_13 : Rule :=
  ⟨"饮用水水源保护区的划定，", false, .government, "区（市）人民政府", .drafting, "提出划定方案"⟩
theorem rule_c4070f56d359_13 (e : Evidence) :
    review check_c4070f56d359_13 e = .matched ↔ confirmed check_c4070f56d359_13 e :=
  matched_iff check_c4070f56d359_13 e
example : tests check_c4070f56d359_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第五十条（节选）　地方性法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_797c8ad1598d_50 : Rule :=
  ⟨"地方性法规经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_797c8ad1598d_50 (e : Evidence) :
    review check_797c8ad1598d_50 e = .matched ↔ confirmed check_797c8ad1598d_50 e :=
  matched_iff check_797c8ad1598d_50 e
example : tests check_797c8ad1598d_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第四十五条（节选）　本条例规定的行政处罚，实行综合行政执法的区域，由综合行政执法部门实施。
明示承办与办理环节
-/
def check_3d281de1720f_45 : Rule :=
  ⟨"本条例规定的行政处罚，实行综合行政执法的区域，", false, .department, "综合行政执法部门", .operation, "实施"⟩
theorem rule_3d281de1720f_45 (e : Evidence) :
    review check_3d281de1720f_45 e = .matched ↔ confirmed check_3d281de1720f_45 e :=
  matched_iff check_3d281de1720f_45 e
example : tests check_3d281de1720f_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第四十四条（节选）　本条例规定的行政处罚，按照有关规定属于综合行政执法范围的，由综合行政执法部门实施。
明示承办与办理环节
-/
def check_68710c08cc61_44 : Rule :=
  ⟨"本条例规定的行政处罚，按照有关规定属于综合行政执法范围的，", false, .department, "综合行政执法部门", .operation, "实施"⟩
theorem rule_68710c08cc61_44 (e : Evidence) :
    review check_68710c08cc61_44 e = .matched ↔ confirmed check_68710c08cc61_44 e :=
  matched_iff check_68710c08cc61_44 e
example : tests check_68710c08cc61_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement

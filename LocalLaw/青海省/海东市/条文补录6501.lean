import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第十一条（节选）　立法规划和立法计划草案由主任会议通过，
明示承办与办理环节
-/
def check_64a97f9c26ef_11 : Rule :=
  ⟨"立法规划和立法计划草案", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_64a97f9c26ef_11 (e : Evidence) :
    review check_64a97f9c26ef_11 e = .matched ↔ confirmed check_64a97f9c26ef_11 e :=
  matched_iff check_64a97f9c26ef_11 e
example : tests check_64a97f9c26ef_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第四十一条（节选）　市人民代表大会及其常务委员会制定的地方性法规报经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_64a97f9c26ef_41 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规报经省人民代表大会常务委员会批准后，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_64a97f9c26ef_41 (e : Evidence) :
    review check_64a97f9c26ef_41 e = .matched ↔ confirmed check_64a97f9c26ef_41 e :=
  matched_iff check_64a97f9c26ef_41 e
example : tests check_64a97f9c26ef_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement

import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第十三条（节选）　涉及本市特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_344d81a25f43_13 : Rule :=
  ⟨"涉及本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_344d81a25f43_13 (e : Evidence) :
    review check_344d81a25f43_13 e = .matched ↔ confirmed check_344d81a25f43_13 e :=
  matched_iff check_344d81a25f43_13 e
example : tests check_344d81a25f43_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第二十六条（节选）　市人民代表大会制定的地方性法规报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_344d81a25f43_26 : Rule :=
  ⟨"市人民代表大会制定的地方性法规报经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_344d81a25f43_26 (e : Evidence) :
    review check_344d81a25f43_26 e = .matched ↔ confirmed check_344d81a25f43_26 e :=
  matched_iff check_344d81a25f43_26 e
example : tests check_344d81a25f43_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第四十四条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议的，由主任会议决定。
明示承办与办理环节
-/
def check_344d81a25f43_44 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_344d81a25f43_44 (e : Evidence) :
    review check_344d81a25f43_44 e = .matched ↔ confirmed check_344d81a25f43_44 e :=
  matched_iff check_344d81a25f43_44 e
example : tests check_344d81a25f43_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第四十九条（节选）　常务委员会制定的地方性法规经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_344d81a25f43_49 : Rule :=
  ⟨"常务委员会制定的地方性法规经省人民代表大会常务委员会批准后，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_344d81a25f43_49 (e : Evidence) :
    review check_344d81a25f43_49 e = .matched ↔ confirmed check_344d81a25f43_49 e :=
  matched_iff check_344d81a25f43_49 e
example : tests check_344d81a25f43_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement

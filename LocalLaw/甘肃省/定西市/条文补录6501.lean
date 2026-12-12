import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第四条（节选）　规定本市重大事项的地方性法规，应当由市人民代表大会制定。
明示承办与办理环节
-/
def check_fe4c05c628f2_4 : Rule :=
  ⟨"规定本市重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .drafting, "制定"⟩
theorem rule_fe4c05c628f2_4 (e : Evidence) :
    review check_fe4c05c628f2_4 e = .matched ↔ confirmed check_fe4c05c628f2_4 e :=
  matched_iff check_fe4c05c628f2_4 e
example : tests check_fe4c05c628f2_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第二十九条（节选）　市人民代表大会制定的地方性法规报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_fe4c05c628f2_29 : Rule :=
  ⟨"市人民代表大会制定的地方性法规报经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_fe4c05c628f2_29 (e : Evidence) :
    review check_fe4c05c628f2_29 e = .matched ↔ confirmed check_fe4c05c628f2_29 e :=
  matched_iff check_fe4c05c628f2_29 e
example : tests check_fe4c05c628f2_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第四十四条（节选）　列入市人民代表大会常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议的，由市人民代表大会常务委员会主任会议决定。
明示承办与办理环节
-/
def check_fe4c05c628f2_44 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议的，", false, .meeting, "市人民代表大会常务委员会主任会议", .decision, "决定"⟩
theorem rule_fe4c05c628f2_44 (e : Evidence) :
    review check_fe4c05c628f2_44 e = .matched ↔ confirmed check_fe4c05c628f2_44 e :=
  matched_iff check_fe4c05c628f2_44 e
example : tests check_fe4c05c628f2_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第四十八条（节选）　市人民代表大会常务委员会制定的地方性法规报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_fe4c05c628f2_48 : Rule :=
  ⟨"市人民代表大会常务委员会制定的地方性法规报经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_fe4c05c628f2_48 (e : Evidence) :
    review check_fe4c05c628f2_48 e = .matched ↔ confirmed check_fe4c05c628f2_48 e :=
  matched_iff check_fe4c05c628f2_48 e
example : tests check_fe4c05c628f2_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement

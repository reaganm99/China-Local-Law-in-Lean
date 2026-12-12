import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第二十五条（节选）　市人民代表大会制定的地方性法规报经省人大常委会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_c3732a083d8c_25 : Rule :=
  ⟨"市人民代表大会制定的地方性法规报经省人大常委会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_c3732a083d8c_25 (e : Evidence) :
    review check_c3732a083d8c_25 e = .matched ↔ confirmed check_c3732a083d8c_25 e :=
  matched_iff check_c3732a083d8c_25 e
example : tests check_c3732a083d8c_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第四十三条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议的，由主任会议决定。
明示承办与办理环节
-/
def check_c3732a083d8c_43 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_c3732a083d8c_43 (e : Evidence) :
    review check_c3732a083d8c_43 e = .matched ↔ confirmed check_c3732a083d8c_43 e :=
  matched_iff check_c3732a083d8c_43 e
example : tests check_c3732a083d8c_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第四十六条（节选）　常务委员会制定的地方性法规经省人大常委会批准后，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_c3732a083d8c_46 : Rule :=
  ⟨"常务委员会制定的地方性法规经省人大常委会批准后，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_c3732a083d8c_46 (e : Evidence) :
    review check_c3732a083d8c_46 e = .matched ↔ confirmed check_c3732a083d8c_46 e :=
  matched_iff check_c3732a083d8c_46 e
example : tests check_c3732a083d8c_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement

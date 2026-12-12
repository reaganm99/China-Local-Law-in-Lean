import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第八条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_bbf407120c28_8 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_bbf407120c28_8 (e : Evidence) :
    review check_bbf407120c28_8 e = .matched ↔ confirmed check_bbf407120c28_8 e :=
  matched_iff check_bbf407120c28_8 e
example : tests check_bbf407120c28_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第三十三条（节选）　提交市人民代表大会会议审议的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_bbf407120c28_33 : Rule :=
  ⟨"提交市人民代表大会会议审议的议案，在审议中有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_bbf407120c28_33 (e : Evidence) :
    review check_bbf407120c28_33 e = .matched ↔ confirmed check_bbf407120c28_33 e :=
  matched_iff check_bbf407120c28_33 e
example : tests check_bbf407120c28_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四十一条（节选）　秘书处根据各代表团的审议意见进行修改，提出表决稿，由主席团提请大会全体会议表决。
明示承办与办理环节
-/
def check_bbf407120c28_41 : Rule :=
  ⟨"秘书处根据各代表团的审议意见进行修改，提出表决稿，", false, .presidium, "主席团", .submission, "提请大会全体会议表决"⟩
theorem rule_bbf407120c28_41 (e : Evidence) :
    review check_bbf407120c28_41 e = .matched ↔ confirmed check_bbf407120c28_41 e :=
  matched_iff check_bbf407120c28_41 e
example : tests check_bbf407120c28_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四十八条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，由市人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_bbf407120c28_48 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "市人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_bbf407120c28_48 (e : Evidence) :
    review check_bbf407120c28_48 e = .matched ↔ confirmed check_bbf407120c28_48 e :=
  matched_iff check_bbf407120c28_48 e
example : tests check_bbf407120c28_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第六十二条（节选）　会议表决议案采用投票方式、举手方式或者其他方式，由主席团决定。
明示承办与办理环节
-/
def check_bbf407120c28_62 : Rule :=
  ⟨"会议表决议案采用投票方式、举手方式或者其他方式，", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_bbf407120c28_62 (e : Evidence) :
    review check_bbf407120c28_62 e = .matched ↔ confirmed check_bbf407120c28_62 e :=
  matched_iff check_bbf407120c28_62 e
example : tests check_bbf407120c28_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第六十五条（节选）　市人民代表大会通过的地方性法规，经自治区人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_bbf407120c28_65 : Rule :=
  ⟨"市人民代表大会通过的地方性法规，经自治区人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_bbf407120c28_65 (e : Evidence) :
    review check_bbf407120c28_65 e = .matched ↔ confirmed check_bbf407120c28_65 e :=
  matched_iff check_bbf407120c28_65 e
example : tests check_bbf407120c28_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第三十二条（节选）　经三次市人民代表大会常务委员会会议审议后，法规案仍有重大问题需要进一步研究的，由市人民代表大会常务委员会主任会议决定暂不付表决，
明示承办与办理环节
-/
def check_50e926db5f3d_32 : Rule :=
  ⟨"经三次市人民代表大会常务委员会会议审议后，法规案仍有重大问题需要进一步研究的，", false, .meeting, "市人民代表大会常务委员会主任会议", .decision, "决定暂不付表决"⟩
theorem rule_50e926db5f3d_32 (e : Evidence) :
    review check_50e926db5f3d_32 e = .matched ↔ confirmed check_50e926db5f3d_32 e :=
  matched_iff check_50e926db5f3d_32 e
example : tests check_50e926db5f3d_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第四十八条（节选）　地方性法规经批准后，由市人民代表大会常务委员会发布公告予以公布，
明示承办与办理环节
-/
def check_50e926db5f3d_48 : Rule :=
  ⟨"地方性法规经批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_50e926db5f3d_48 (e : Evidence) :
    review check_50e926db5f3d_48 e = .matched ↔ confirmed check_50e926db5f3d_48 e :=
  matched_iff check_50e926db5f3d_48 e
example : tests check_50e926db5f3d_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement

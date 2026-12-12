import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第七条（节选）　自治州人民代表大会会议由自治州人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_6c7a4130b23d_7 : Rule :=
  ⟨"自治州人民代表大会会议", false, .standing, "自治州人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_6c7a4130b23d_7 (e : Evidence) :
    review check_6c7a4130b23d_7 e = .matched ↔ confirmed check_6c7a4130b23d_7 e :=
  matched_iff check_6c7a4130b23d_7 e
example : tests check_6c7a4130b23d_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四十三条（节选）　各项工作报告的决议草案，经各代表团全体会议审议后，由主席团决定提请自治州人民代表大会全体会议表决。
明示承办与办理环节
-/
def check_6c7a4130b23d_43 : Rule :=
  ⟨"各项工作报告的决议草案，经各代表团全体会议审议后，", false, .presidium, "主席团", .decision, "决定提请自治州人民代表大会全体会议表决"⟩
theorem rule_6c7a4130b23d_43 (e : Evidence) :
    review check_6c7a4130b23d_43 e = .matched ↔ confirmed check_6c7a4130b23d_43 e :=
  matched_iff check_6c7a4130b23d_43 e
example : tests check_6c7a4130b23d_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第五十三条（节选）　选举和通过表决的具体办法草案交各代表团审议后，由主席团提请自治州人民代表大会第一次全体会议通过。
明示承办与办理环节
-/
def check_6c7a4130b23d_53 : Rule :=
  ⟨"选举和通过表决的具体办法草案交各代表团审议后，", false, .presidium, "主席团", .submission, "提请自治州人民代表大会第一次全体会议通过"⟩
theorem rule_6c7a4130b23d_53 (e : Evidence) :
    review check_6c7a4130b23d_53 e = .matched ↔ confirmed check_6c7a4130b23d_53 e :=
  matched_iff check_6c7a4130b23d_53 e
example : tests check_6c7a4130b23d_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第五十四条（节选）　选举结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_6c7a4130b23d_54 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_6c7a4130b23d_54 (e : Evidence) :
    review check_6c7a4130b23d_54 e = .matched ↔ confirmed check_6c7a4130b23d_54 e :=
  matched_iff check_6c7a4130b23d_54 e
example : tests check_6c7a4130b23d_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第五十七条（节选）　或者由主席团提出建议，
明示承办与办理环节
-/
def check_6c7a4130b23d_57 : Rule :=
  ⟨"或者", false, .presidium, "主席团", .drafting, "提出建议"⟩
theorem rule_6c7a4130b23d_57 (e : Evidence) :
    review check_6c7a4130b23d_57 e = .matched ↔ confirmed check_6c7a4130b23d_57 e :=
  matched_iff check_6c7a4130b23d_57 e
example : tests check_6c7a4130b23d_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第五十八条（节选）　罢免案提请自治州人民代表大会全体会议表决以前，被提出罢免的人员有权在主席团会议或者自治州人民代表大会全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_6c7a4130b23d_58 : Rule :=
  ⟨"罢免案提请自治州人民代表大会全体会议表决以前，被提出罢免的人员有权在主席团会议或者自治州人民代表大会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_6c7a4130b23d_58 (e : Evidence) :
    review check_6c7a4130b23d_58 e = .matched ↔ confirmed check_6c7a4130b23d_58 e :=
  matched_iff check_6c7a4130b23d_58 e
example : tests check_6c7a4130b23d_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第五十九条（节选）　自治州人民代表大会常务委员会组成人员、专门委员会组成人员，辞去自治州人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_6c7a4130b23d_59 : Rule :=
  ⟨"自治州人民代表大会常务委员会组成人员、专门委员会组成人员，辞去自治州人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_6c7a4130b23d_59 (e : Evidence) :
    review check_6c7a4130b23d_59 e = .matched ↔ confirmed check_6c7a4130b23d_59 e :=
  matched_iff check_6c7a4130b23d_59 e
example : tests check_6c7a4130b23d_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement

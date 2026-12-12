import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五条（节选）　自治区人民代表大会会议由自治区人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_86c365e18969_5 : Rule :=
  ⟨"自治区人民代表大会会议", false, .standing, "自治区人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_86c365e18969_5 (e : Evidence) :
    review check_86c365e18969_5 e = .matched ↔ confirmed check_86c365e18969_5 e :=
  matched_iff check_86c365e18969_5 e
example : tests check_86c365e18969_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第三十六条（节选）　主席团根据各代表团和有关的专门委员会的审议意见，提出关于各项工作报告的决议草案、关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划的决议草案、关于上一年度预算执行情况与本年度预算的决议草案，交各代表团审议后，由主席团提请大会全体会议表决。
明示承办与办理环节
-/
def check_86c365e18969_36 : Rule :=
  ⟨"主席团根据各代表团和有关的专门委员会的审议意见，提出关于各项工作报告的决议草案、关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划的决议草案、关于上一年度预算执行情况与本年度预算的决议草案，交各代表团审议后，", false, .presidium, "主席团", .submission, "提请大会全体会议表决"⟩
theorem rule_86c365e18969_36 (e : Evidence) :
    review check_86c365e18969_36 e = .matched ↔ confirmed check_86c365e18969_36 e :=
  matched_iff check_86c365e18969_36 e
example : tests check_86c365e18969_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第四十三条（节选）　选举结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_86c365e18969_43 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_86c365e18969_43 (e : Evidence) :
    review check_86c365e18969_43 e = .matched ↔ confirmed check_86c365e18969_43 e :=
  matched_iff check_86c365e18969_43 e
example : tests check_86c365e18969_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第四十八条（节选）　在主席团会议上提出的申辩意见或者书面提出的申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_86c365e18969_48 : Rule :=
  ⟨"在主席团会议上提出的申辩意见或者书面提出的申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_86c365e18969_48 (e : Evidence) :
    review check_86c365e18969_48 e = .matched ↔ confirmed check_86c365e18969_48 e :=
  matched_iff check_86c365e18969_48 e
example : tests check_86c365e18969_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五十条（节选）　辞去自治区人民代表大会代表职务的请求被接受的，其自治区人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，由自治区人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_86c365e18969_50 : Rule :=
  ⟨"辞去自治区人民代表大会代表职务的请求被接受的，其自治区人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "自治区人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_86c365e18969_50 (e : Evidence) :
    review check_86c365e18969_50 e = .matched ↔ confirmed check_86c365e18969_50 e :=
  matched_iff check_86c365e18969_50 e
example : tests check_86c365e18969_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement

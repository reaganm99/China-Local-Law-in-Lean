import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第五条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_e0cec71978f7_5 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_e0cec71978f7_5 (e : Evidence) :
    review check_e0cec71978f7_5 e = .matched ↔ confirmed check_e0cec71978f7_5 e :=
  matched_iff check_e0cec71978f7_5 e
example : tests check_e0cec71978f7_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第三十四条（节选）　秘书处根据各代表团的审议意见进行修改，提出表决稿，由主席团提请大会全体会议表决。
明示承办与办理环节
-/
def check_e0cec71978f7_34 : Rule :=
  ⟨"秘书处根据各代表团的审议意见进行修改，提出表决稿，", false, .presidium, "主席团", .submission, "提请大会全体会议表决"⟩
theorem rule_e0cec71978f7_34 (e : Evidence) :
    review check_e0cec71978f7_34 e = .matched ↔ confirmed check_e0cec71978f7_34 e :=
  matched_iff check_e0cec71978f7_34 e
example : tests check_e0cec71978f7_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第四十一条（节选）　各专门委员会组成人员名单草案经代表酝酿后，由大会全体会议表决。
明示承办与办理环节
-/
def check_e0cec71978f7_41 : Rule :=
  ⟨"各专门委员会组成人员名单草案经代表酝酿后，", false, .meeting, "大会全体会议", .approval, "表决"⟩
theorem rule_e0cec71978f7_41 (e : Evidence) :
    review check_e0cec71978f7_41 e = .matched ↔ confirmed check_e0cec71978f7_41 e :=
  matched_iff check_e0cec71978f7_41 e
example : tests check_e0cec71978f7_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第四十二条（节选）　选举结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_e0cec71978f7_42 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_e0cec71978f7_42 (e : Evidence) :
    review check_e0cec71978f7_42 e = .matched ↔ confirmed check_e0cec71978f7_42 e :=
  matched_iff check_e0cec71978f7_42 e
example : tests check_e0cec71978f7_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第三十八条（节选）　法制委员会根据常务委员会组成人员和有关专门委员会的审议意见，对地方性法规案进行统一审议，提出审议结果报告和地方性法规草案表决稿，由主任会议决定提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_6a70113aa015_38 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员和有关专门委员会的审议意见，对地方性法规案进行统一审议，提出审议结果报告和地方性法规草案表决稿，", false, .meeting, "主任会议", .decision, "决定提请常务委员会全体会议表决"⟩
theorem rule_6a70113aa015_38 (e : Evidence) :
    review check_6a70113aa015_38 e = .matched ↔ confirmed check_6a70113aa015_38 e :=
  matched_iff check_6a70113aa015_38 e
example : tests check_6a70113aa015_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第三十四条（节选）　违反本条例规定，在公共场所随地吐痰、乱扔果皮纸屑、烟头等废弃物的，由市容环境卫生管理部门责令其清理，
明示承办与办理环节
-/
def check_830dcdfbbb1d_34 : Rule :=
  ⟨"违反本条例规定，在公共场所随地吐痰、乱扔果皮纸屑、烟头等废弃物的，", false, .department, "市容环境卫生管理部门", .order, "责令其清理"⟩
theorem rule_830dcdfbbb1d_34 (e : Evidence) :
    review check_830dcdfbbb1d_34 e = .matched ↔ confirmed check_830dcdfbbb1d_34 e :=
  matched_iff check_830dcdfbbb1d_34 e
example : tests check_830dcdfbbb1d_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

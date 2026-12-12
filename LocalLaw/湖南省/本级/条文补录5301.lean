import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第二十一条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照法律规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_42ec4a660a56_21 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照法律规定的程序另行提名、确定候选人"⟩
theorem rule_42ec4a660a56_21 (e : Evidence) (choice : Selection) :
    review check_42ec4a660a56_21 e choice = .available ↔ fitsOption check_42ec4a660a56_21 e choice :=
  review_iff check_42ec4a660a56_21 e choice
example : tests check_42ec4a660a56_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第四十条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照本规则规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_af71b7de1f3a_40 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照本规则规定的程序另行提名、确定候选人"⟩
theorem rule_af71b7de1f3a_40 (e : Evidence) (choice : Selection) :
    review check_af71b7de1f3a_40 e choice = .available ↔ fitsOption check_af71b7de1f3a_40 e choice :=
  review_iff check_af71b7de1f3a_40 e choice
example : tests check_af71b7de1f3a_40 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第十二条（节选）　（二）可以从自愿报名者中随机选取经营者以及与定价听证项目有关的其他利益相关方，也可以由行业主管部门、行业组织推荐；
两条可选路径核对
-/
def check_44b241a4025d_12 : Rule := ⟨"（二）", "从自愿报名者中随机选取经营者以及与定价听证项目有关的其他利益相关方", "由行业主管部门、行业组织推荐"⟩
theorem rule_44b241a4025d_12 (e : Evidence) (choice : Selection) :
    review check_44b241a4025d_12 e choice = .available ↔ fitsOption check_44b241a4025d_12 e choice :=
  review_iff check_44b241a4025d_12 e choice
example : tests check_44b241a4025d_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第十七条（节选）　本着便于选民参加选举活动，便于代表联系选民，便于选民监督代表的原则，选区可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
两条可选路径核对
-/
def check_27397d0c188a_17 : Rule := ⟨"本着便于选民参加选举活动，便于代表联系选民，便于选民监督代表的原则，选区", "按居住状况划分", "按生产单位、事业单位、工作单位划分"⟩
theorem rule_27397d0c188a_17 (e : Evidence) (choice : Selection) :
    review check_27397d0c188a_17 e choice = .available ↔ fitsOption check_27397d0c188a_17 e choice :=
  review_iff check_27397d0c188a_17 e choice
example : tests check_27397d0c188a_17 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第二十四条（节选）　当事人对行政处罚决定不服的，可以依法向本级人民政府和上一级行政主管部门申请复议，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_4dcc74973216_24 : Rule := ⟨"当事人对行政处罚决定不服的，", "依法向本级人民政府和上一级行政主管部门申请复议", "依法向人民法院提起诉讼"⟩
theorem rule_4dcc74973216_24 (e : Evidence) (choice : Selection) :
    review check_4dcc74973216_24 e choice = .available ↔ fitsOption check_4dcc74973216_24 e choice :=
  review_iff check_4dcc74973216_24 e choice
example : tests check_4dcc74973216_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第四十三条（节选）　当事人对行政机关作出的具体行政行为不服的，可以依法申请行政复议，也可以依法直接向人民法院起诉。
两条可选路径核对
-/
def check_f909db27834b_43 : Rule := ⟨"当事人对行政机关作出的具体行政行为不服的，", "依法申请行政复议", "依法直接向人民法院起诉"⟩
theorem rule_f909db27834b_43 (e : Evidence) (choice : Selection) :
    review check_f909db27834b_43 e choice = .available ↔ fitsOption check_f909db27834b_43 e choice :=
  review_iff check_f909db27834b_43 e choice
example : tests check_f909db27834b_43 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第三十四条（节选）　对违反本条例规定的行为，职工可以向本单位反映，也可以向上级工会委员会、人民政府或者有关部门举报、申诉。
两条可选路径核对
-/
def check_ea90f1dccf19_34 : Rule := ⟨"对违反本条例规定的行为，职工", "向本单位反映", "向上级工会委员会、人民政府或者有关部门举报、申诉"⟩
theorem rule_ea90f1dccf19_34 (e : Evidence) (choice : Selection) :
    review check_ea90f1dccf19_34 e choice = .available ↔ fitsOption check_ea90f1dccf19_34 e choice :=
  review_iff check_ea90f1dccf19_34 e choice
example : tests check_ea90f1dccf19_34 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

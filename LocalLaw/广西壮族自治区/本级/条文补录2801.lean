import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第二十三条（节选）　自治区人民政府生态环境主管部门和平陆运河沿线设区的市、县级人民政府，以及平陆运河运营单位应当加强平陆运河生态环境监测，
加强工作力度核对
-/
def check_f953ef1d4022_23 : Rule := ⟨"自治区人民政府生态环境主管部门和平陆运河沿线设区的市、县级人民政府，以及平陆运河运营单位", .strengthen, "加强", "平陆运河生态环境监测"⟩
theorem rule_f953ef1d4022_23 (e : Evidence) :
    review check_f953ef1d4022_23 e = .met ↔ fulfilled check_f953ef1d4022_23 e :=
  met_iff check_f953ef1d4022_23 e
example : tests check_f953ef1d4022_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第六十八条（节选）　自治区应当加强省际间水质保护工作的协调、合作，
加强工作力度核对
-/
def check_3d2ad24e5d8b_68 : Rule := ⟨"自治区", .strengthen, "加强", "省际间水质保护工作的协调、合作"⟩
theorem rule_3d2ad24e5d8b_68 (e : Evidence) :
    review check_3d2ad24e5d8b_68 e = .met ↔ fulfilled check_3d2ad24e5d8b_68 e :=
  met_iff check_3d2ad24e5d8b_68 e
example : tests check_3d2ad24e5d8b_68 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第三十一条（节选）　县级以上人民政府应当推动绿色建筑发展和建造方式创新，
推动职责核对
-/
def check_d8d4949f1a9a_31 : Rule := ⟨"县级以上人民政府", .promotion, "推动", "绿色建筑发展和建造方式创新"⟩
theorem rule_d8d4949f1a9a_31 (e : Evidence) :
    review check_d8d4949f1a9a_31 e = .met ↔ fulfilled check_d8d4949f1a9a_31 e :=
  met_iff check_d8d4949f1a9a_31 e
example : tests check_d8d4949f1a9a_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第二十二条（节选）　各代表团审议法规案时，根据代表团的要求，提案人应当派人听取意见，
派员职责核对
-/
def check_0c4bde179be1_22 : Rule := ⟨"各代表团审议法规案时，根据代表团的要求，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0c4bde179be1_22 (e : Evidence) :
    review check_0c4bde179be1_22 e = .met ↔ fulfilled check_0c4bde179be1_22 e :=
  met_iff check_0c4bde179be1_22 e
example : tests check_0c4bde179be1_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第三十五条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0c4bde179be1_35 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0c4bde179be1_35 (e : Evidence) :
    review check_0c4bde179be1_35 e = .met ↔ fulfilled check_0c4bde179be1_35 e :=
  met_iff check_0c4bde179be1_35 e
example : tests check_0c4bde179be1_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第三十七条（节选）　法制委员会审议法规案时，应当邀请有关专门委员会的成员列席会议，
邀请职责核对
-/
def check_0c4bde179be1_37 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "有关专门委员会的成员列席会议"⟩
theorem rule_0c4bde179be1_37 (e : Evidence) :
    review check_0c4bde179be1_37 e = .met ↔ fulfilled check_0c4bde179be1_37 e :=
  met_iff check_0c4bde179be1_37 e
example : tests check_0c4bde179be1_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

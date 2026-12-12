import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当鼓励和支持社会力量提供养老服务，
鼓励支持职责核对
-/
def check_b2f8fe3a0bd9_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .combined, "鼓励和支持", "社会力量提供养老服务"⟩
theorem rule_b2f8fe3a0bd9_7 (e : Evidence) :
    review check_b2f8fe3a0bd9_7 e = .met ↔ fulfilled check_b2f8fe3a0bd9_7 e :=
  met_iff check_b2f8fe3a0bd9_7 e
example : tests check_b2f8fe3a0bd9_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当推动建立长期照护保险制度，
推动职责核对
-/
def check_b2f8fe3a0bd9_47 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "建立长期照护保险制度"⟩
theorem rule_b2f8fe3a0bd9_47 (e : Evidence) :
    review check_b2f8fe3a0bd9_47 e = .met ↔ fulfilled check_b2f8fe3a0bd9_47 e :=
  met_iff check_b2f8fe3a0bd9_47 e
example : tests check_b2f8fe3a0bd9_47 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第六十一条（节选）　市、县（市、区）人民政府应当加大对养老服务的财政投入，
加强工作力度核对
-/
def check_b2f8fe3a0bd9_61 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "对养老服务的财政投入"⟩
theorem rule_b2f8fe3a0bd9_61 (e : Evidence) :
    review check_b2f8fe3a0bd9_61 e = .met ↔ fulfilled check_b2f8fe3a0bd9_61 e :=
  met_iff check_b2f8fe3a0bd9_61 e
example : tests check_b2f8fe3a0bd9_61 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门、新闻媒体等应当加强宣传教育，
加强工作力度核对
-/
def check_d2944538e56a_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、新闻媒体等", .strengthen, "加强", "宣传教育"⟩
theorem rule_d2944538e56a_8 (e : Evidence) :
    review check_d2944538e56a_8 e = .met ↔ fulfilled check_d2944538e56a_8 e :=
  met_iff check_d2944538e56a_8 e
example : tests check_d2944538e56a_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第二十九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3cc0e546483a_29 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3cc0e546483a_29 (e : Evidence) :
    review check_3cc0e546483a_29 e = .met ↔ fulfilled check_3cc0e546483a_29 e :=
  met_iff check_3cc0e546483a_29 e
example : tests check_3cc0e546483a_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第四十条（节选）　常务委员会分组审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3cc0e546483a_40 : Rule := ⟨"常务委员会分组审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3cc0e546483a_40 (e : Evidence) :
    review check_3cc0e546483a_40 e = .met ↔ fulfilled check_3cc0e546483a_40 e :=
  met_iff check_3cc0e546483a_40 e
example : tests check_3cc0e546483a_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第四十一条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_3cc0e546483a_41 : Rule := ⟨"常务委员会会议审议地方性法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_3cc0e546483a_41 (e : Evidence) :
    review check_3cc0e546483a_41 e = .met ↔ fulfilled check_3cc0e546483a_41 e :=
  met_iff check_3cc0e546483a_41 e
example : tests check_3cc0e546483a_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第八条（节选）　市、县（市、区）人民政府以及有关部门应当鼓励和支持扬尘污染防治的科学技术研究，
鼓励支持职责核对
-/
def check_7cea6337b33b_8 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", .combined, "鼓励和支持", "扬尘污染防治的科学技术研究"⟩
theorem rule_7cea6337b33b_8 (e : Evidence) :
    review check_7cea6337b33b_8 e = .met ↔ fulfilled check_7cea6337b33b_8 e :=
  met_iff check_7cea6337b33b_8 e
example : tests check_7cea6337b33b_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第十四条（节选）　排水规划范围内的排水设施建设项目以及需要与公共排水设施相连接的新建、改建、扩建项目，自然资源和规划部门在依法核发建设用地规划许可证时，应当征求排水主管部门意见。
征求职责核对
-/
def check_3f62efd9da1e_14 : Rule := ⟨"排水规划范围内的排水设施建设项目以及需要与公共排水设施相连接的新建、改建、扩建项目，自然资源和规划部门在依法核发建设用地规划许可证时，", .procedure, "征求", "排水主管部门意见"⟩
theorem rule_3f62efd9da1e_14 (e : Evidence) :
    review check_3f62efd9da1e_14 e = .met ↔ fulfilled check_3f62efd9da1e_14 e :=
  met_iff check_3f62efd9da1e_14 e
example : tests check_3f62efd9da1e_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第十九条（节选）　市、县（市、区）人民政府及精神文明建设指导委员会应当组织开展文明城市、文明村镇、文明单位、文明行业、文明校园、文明家庭等文明创建活动，
组织开展职责核对
-/
def check_cee220edd7db_19 : Rule := ⟨"市、县（市、区）人民政府及精神文明建设指导委员会", .combined, "组织开展", "文明城市、文明村镇、文明单位、文明行业、文明校园、文明家庭等文明创建活动"⟩
theorem rule_cee220edd7db_19 (e : Evidence) :
    review check_cee220edd7db_19 e = .met ↔ fulfilled check_cee220edd7db_19 e :=
  met_iff check_cee220edd7db_19 e
example : tests check_cee220edd7db_19 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当推进无障碍环境建设和老年宜居环境建设，
推进职责核对
-/
def check_cee220edd7db_27 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "无障碍环境建设和老年宜居环境建设"⟩
theorem rule_cee220edd7db_27 (e : Evidence) :
    review check_cee220edd7db_27 e = .met ↔ fulfilled check_cee220edd7db_27 e :=
  met_iff check_cee220edd7db_27 e
example : tests check_cee220edd7db_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第三十四条（节选）　教育行政主管部门应当推进文明校园建设，
推进职责核对
-/
def check_cee220edd7db_34 : Rule := ⟨"教育行政主管部门", .promotion, "推进", "文明校园建设"⟩
theorem rule_cee220edd7db_34 (e : Evidence) :
    review check_cee220edd7db_34 e = .met ↔ fulfilled check_cee220edd7db_34 e :=
  met_iff check_cee220edd7db_34 e
example : tests check_cee220edd7db_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当推进社会信用体系建设，
推进职责核对
-/
def check_cee220edd7db_42 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "社会信用体系建设"⟩
theorem rule_cee220edd7db_42 (e : Evidence) :
    review check_cee220edd7db_42 e = .met ↔ fulfilled check_cee220edd7db_42 e :=
  met_iff check_cee220edd7db_42 e
example : tests check_cee220edd7db_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第六条（节选）　镇人民政府、街道办事处应当配合有关部门做好本辖区内促进旅游业发展的相关工作。
配合职责核对
-/
def check_823df23ae0bf_6 : Rule := ⟨"镇人民政府、街道办事处", .assistance, "配合", "有关部门做好本辖区内促进旅游业发展的相关工作"⟩
theorem rule_823df23ae0bf_6 (e : Evidence) :
    review check_823df23ae0bf_6 e = .met ↔ fulfilled check_823df23ae0bf_6 e :=
  met_iff check_823df23ae0bf_6 e
example : tests check_823df23ae0bf_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第九条（节选）　市、县（市、区）残疾人联合会应当会同卫生健康等部门优化残疾人证办理流程，
会同职责核对
-/
def check_2b8fd40a3316_9 : Rule := ⟨"市、县（市、区）残疾人联合会", .coordination, "会同", "卫生健康等部门优化残疾人证办理流程"⟩
theorem rule_2b8fd40a3316_9 (e : Evidence) :
    review check_2b8fd40a3316_9 e = .met ↔ fulfilled check_2b8fd40a3316_9 e :=
  met_iff check_2b8fd40a3316_9 e
example : tests check_2b8fd40a3316_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第十九条（节选）　人力资源和社会保障、卫生健康等部门和残疾人联合会应当加强康复人才队伍建设，
加强工作力度核对
-/
def check_2b8fd40a3316_19 : Rule := ⟨"人力资源和社会保障、卫生健康等部门和残疾人联合会", .strengthen, "加强", "康复人才队伍建设"⟩
theorem rule_2b8fd40a3316_19 (e : Evidence) :
    review check_2b8fd40a3316_19 e = .met ↔ fulfilled check_2b8fd40a3316_19 e :=
  met_iff check_2b8fd40a3316_19 e
example : tests check_2b8fd40a3316_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当鼓励和支持企业、高等院校、科研机构参与国际和区域涉海洋领域合作，
鼓励支持职责核对
-/
def check_a50627bafb6b_34 : Rule := ⟨"市、县（市、区）人民政府", .combined, "鼓励和支持", "企业、高等院校、科研机构参与国际和区域涉海洋领域合作"⟩
theorem rule_a50627bafb6b_34 (e : Evidence) :
    review check_a50627bafb6b_34 e = .met ↔ fulfilled check_a50627bafb6b_34 e :=
  met_iff check_a50627bafb6b_34 e
example : tests check_a50627bafb6b_34 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当鼓励企业参与境外海洋领域投资和国际海洋资源开发，
鼓励职责核对
-/
def check_a50627bafb6b_37 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "鼓励", "企业参与境外海洋领域投资和国际海洋资源开发"⟩
theorem rule_a50627bafb6b_37 (e : Evidence) :
    review check_a50627bafb6b_37 e = .met ↔ fulfilled check_a50627bafb6b_37 e :=
  met_iff check_a50627bafb6b_37 e
example : tests check_a50627bafb6b_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当统筹安排财政资金，
统筹职责核对
-/
def check_a50627bafb6b_42 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "安排财政资金"⟩
theorem rule_a50627bafb6b_42 (e : Evidence) :
    review check_a50627bafb6b_42 e = .met ↔ fulfilled check_a50627bafb6b_42 e :=
  met_iff check_a50627bafb6b_42 e
example : tests check_a50627bafb6b_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当支持培养和引进高层次海洋人才和团队，
支持职责核对
-/
def check_a50627bafb6b_44 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "培养和引进高层次海洋人才和团队"⟩
theorem rule_a50627bafb6b_44 (e : Evidence) :
    review check_a50627bafb6b_44 e = .met ↔ fulfilled check_a50627bafb6b_44 e :=
  met_iff check_a50627bafb6b_44 e
example : tests check_a50627bafb6b_44 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第三十八条（节选）　市、县（市、区）人民政府及其文化主管部门应当支持淮剧创作生产，
支持职责核对
-/
def check_d3e36e1a80fc_38 : Rule := ⟨"市、县（市、区）人民政府及其文化主管部门", .assistance, "支持", "淮剧创作生产"⟩
theorem rule_d3e36e1a80fc_38 (e : Evidence) :
    review check_d3e36e1a80fc_38 e = .met ↔ fulfilled check_d3e36e1a80fc_38 e :=
  met_iff check_d3e36e1a80fc_38 e
example : tests check_d3e36e1a80fc_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第三十一条（节选）　业主委员会不能正常开展工作的，物业所在地的街道办事处（镇人民政府）应当组织召开业主大会临时会议对业主委员会进行调整。
组织职责核对
-/
def check_f185a5f37f86_31 : Rule := ⟨"业主委员会不能正常开展工作的，物业所在地的街道办事处（镇人民政府）", .coordination, "组织", "召开业主大会临时会议对业主委员会进行调整"⟩
theorem rule_f185a5f37f86_31 (e : Evidence) :
    review check_f185a5f37f86_31 e = .met ↔ fulfilled check_f185a5f37f86_31 e :=
  met_iff check_f185a5f37f86_31 e
example : tests check_f185a5f37f86_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第四十五条（节选）　物业所在地的县（市、区）物业管理行政主管部门、街道办事处（乡镇人民政府）应当加强对物业服务人交接工作的监管。
加强工作力度核对
-/
def check_f185a5f37f86_45 : Rule := ⟨"物业所在地的县（市、区）物业管理行政主管部门、街道办事处（乡镇人民政府）", .strengthen, "加强", "对物业服务人交接工作的监管"⟩
theorem rule_f185a5f37f86_45 (e : Evidence) :
    review check_f185a5f37f86_45 e = .met ↔ fulfilled check_f185a5f37f86_45 e :=
  met_iff check_f185a5f37f86_45 e
example : tests check_f185a5f37f86_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门、新闻媒体应当组织开展湿地保护宣传教育活动，
组织开展职责核对
-/
def check_621d53efe274_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、新闻媒体", .combined, "组织开展", "湿地保护宣传教育活动"⟩
theorem rule_621d53efe274_8 (e : Evidence) :
    review check_621d53efe274_8 e = .met ↔ fulfilled check_621d53efe274_8 e :=
  met_iff check_621d53efe274_8 e
example : tests check_621d53efe274_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当统筹黄海湿地基础设施和公共服务设施建设，
统筹职责核对
-/
def check_621d53efe274_23 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "黄海湿地基础设施和公共服务设施建设"⟩
theorem rule_621d53efe274_23 (e : Evidence) :
    review check_621d53efe274_23 e = .met ↔ fulfilled check_621d53efe274_23 e :=
  met_iff check_621d53efe274_23 e
example : tests check_621d53efe274_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

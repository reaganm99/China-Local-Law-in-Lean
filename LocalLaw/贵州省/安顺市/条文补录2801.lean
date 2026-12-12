import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第七条（节选）　一流旅游城市建设应当强化城区的旅游功能和文化赋能，
加强工作力度核对
-/
def check_285f6b16bec4_7 : Rule := ⟨"一流旅游城市建设", .strengthen, "强化", "城区的旅游功能和文化赋能"⟩
theorem rule_285f6b16bec4_7 (e : Evidence) :
    review check_285f6b16bec4_7 e = .met ↔ fulfilled check_285f6b16bec4_7 e :=
  met_iff check_285f6b16bec4_7 e
example : tests check_285f6b16bec4_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第九条（节选）　非中心城区应当加强配套基础设施建设，
加强工作力度核对
-/
def check_285f6b16bec4_9 : Rule := ⟨"非中心城区", .strengthen, "加强", "配套基础设施建设"⟩
theorem rule_285f6b16bec4_9 (e : Evidence) :
    review check_285f6b16bec4_9 e = .met ↔ fulfilled check_285f6b16bec4_9 e :=
  met_iff check_285f6b16bec4_9 e
example : tests check_285f6b16bec4_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第二十二条（节选）　鼓励单位和个人在亚鲁王文化生态保护区、亚鲁王文化之乡、亚鲁王文化之村建立亚鲁王非物质文化遗产传习所，有关部门应当加强指导和管理。
加强工作力度核对
-/
def check_4ffdf117a502_22 : Rule := ⟨"鼓励单位和个人在亚鲁王文化生态保护区、亚鲁王文化之乡、亚鲁王文化之村建立亚鲁王非物质文化遗产传习所，有关部门", .strengthen, "加强", "指导和管理"⟩
theorem rule_4ffdf117a502_22 (e : Evidence) :
    review check_4ffdf117a502_22 e = .met ↔ fulfilled check_4ffdf117a502_22 e :=
  met_iff check_4ffdf117a502_22 e
example : tests check_4ffdf117a502_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第七条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、新闻媒体、学校等应当加强农村公路法律、法规宣传教育，
加强工作力度核对
-/
def check_561d2a8daa56_7 : Rule := ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、新闻媒体、学校等", .strengthen, "加强", "农村公路法律、法规宣传教育"⟩
theorem rule_561d2a8daa56_7 (e : Evidence) :
    review check_561d2a8daa56_7 e = .met ↔ fulfilled check_561d2a8daa56_7 e :=
  met_iff check_561d2a8daa56_7 e
example : tests check_561d2a8daa56_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第二十二条（节选）　县级人民政府、乡镇人民政府、街道办事处应当加强农村公路综合管理，
加强工作力度核对
-/
def check_561d2a8daa56_22 : Rule := ⟨"县级人民政府、乡镇人民政府、街道办事处", .strengthen, "加强", "农村公路综合管理"⟩
theorem rule_561d2a8daa56_22 (e : Evidence) :
    review check_561d2a8daa56_22 e = .met ↔ fulfilled check_561d2a8daa56_22 e :=
  met_iff check_561d2a8daa56_22 e
example : tests check_561d2a8daa56_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第十九条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f014f29b09b3_19 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f014f29b09b3_19 (e : Evidence) :
    review check_f014f29b09b3_19 e = .met ↔ fulfilled check_f014f29b09b3_19 e :=
  met_iff check_f014f29b09b3_19 e
example : tests check_f014f29b09b3_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第二十二条（节选）　法制委员会审议法规案时，应当邀请有关专门委员会列席会议，
邀请职责核对
-/
def check_f014f29b09b3_22 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "有关专门委员会列席会议"⟩
theorem rule_f014f29b09b3_22 (e : Evidence) :
    review check_f014f29b09b3_22 e = .met ↔ fulfilled check_f014f29b09b3_22 e :=
  met_iff check_f014f29b09b3_22 e
example : tests check_f014f29b09b3_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第三十一条（节选）　专门委员会会议审议法规案时，应当邀请其他有关专门委员会和法制工作机构的人员列席会议，
邀请职责核对
-/
def check_f014f29b09b3_31 : Rule := ⟨"专门委员会会议审议法规案时，", .procedure, "邀请", "其他有关专门委员会和法制工作机构的人员列席会议"⟩
theorem rule_f014f29b09b3_31 (e : Evidence) :
    review check_f014f29b09b3_31 e = .met ↔ fulfilled check_f014f29b09b3_31 e :=
  met_iff check_f014f29b09b3_31 e
example : tests check_f014f29b09b3_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第四十八条（节选）　有关专门委员会、法制工作机构应当加强对地方性法规实施效果的检查、总结和调研，
加强工作力度核对
-/
def check_f014f29b09b3_48 : Rule := ⟨"有关专门委员会、法制工作机构", .strengthen, "加强", "对地方性法规实施效果的检查、总结和调研"⟩
theorem rule_f014f29b09b3_48 (e : Evidence) :
    review check_f014f29b09b3_48 e = .met ↔ fulfilled check_f014f29b09b3_48 e :=
  met_iff check_f014f29b09b3_48 e
example : tests check_f014f29b09b3_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第二十条（节选）　县级以上人民政府住房和城乡建设主管部门，应当组织设计具有安顺特色的建筑图集，
组织职责核对
-/
def check_e20c5a812fd7_20 : Rule := ⟨"县级以上人民政府住房和城乡建设主管部门，", .coordination, "组织", "设计具有安顺特色的建筑图集"⟩
theorem rule_e20c5a812fd7_20 (e : Evidence) :
    review check_e20c5a812fd7_20 e = .met ↔ fulfilled check_e20c5a812fd7_20 e :=
  met_iff check_e20c5a812fd7_20 e
example : tests check_e20c5a812fd7_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

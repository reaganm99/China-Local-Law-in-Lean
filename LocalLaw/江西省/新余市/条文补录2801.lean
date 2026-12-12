import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第九条（节选）　各级人民政府、有关部门和新闻媒体应当加强依法养犬、文明养犬的宣传，
加强工作力度核对
-/
def check_c14790ea3bc6_9 : Rule := ⟨"各级人民政府、有关部门和新闻媒体", .strengthen, "加强", "依法养犬、文明养犬的宣传"⟩
theorem rule_c14790ea3bc6_9 (e : Evidence) :
    review check_c14790ea3bc6_9 e = .met ↔ fulfilled check_c14790ea3bc6_9 e :=
  met_iff check_c14790ea3bc6_9 e
example : tests check_c14790ea3bc6_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第十二条（节选）　水行政主管部门应当会同有关部门负责组织对孔目江流域内生产建设活动的水土流失防治实施监管。
会同职责核对
-/
def check_44f06a5d86ea_12 : Rule := ⟨"水行政主管部门", .coordination, "会同有关部门", "负责组织对孔目江流域内生产建设活动的水土流失防治实施监管"⟩
theorem rule_44f06a5d86ea_12 (e : Evidence) :
    review check_44f06a5d86ea_12 e = .met ↔ fulfilled check_44f06a5d86ea_12 e :=
  met_iff check_44f06a5d86ea_12 e
example : tests check_44f06a5d86ea_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第二十五条（节选）　市、县（区）爱卫会应当督促有关部门落实爱国卫生相关工作任务；
督促职责核对
-/
def check_433548f44201_25 : Rule := ⟨"市、县（区）爱卫会", .procedure, "督促", "有关部门落实爱国卫生相关工作任务"⟩
theorem rule_433548f44201_25 (e : Evidence) :
    review check_433548f44201_25 e = .met ↔ fulfilled check_433548f44201_25 e :=
  met_iff check_433548f44201_25 e
example : tests check_433548f44201_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第九条（节选）　市、县（区）人民政府（管委会）应当加强畜禽养殖污染防治知识的宣传教育，
加强工作力度核对
-/
def check_bbfb52fcf1b7_9 : Rule := ⟨"市、县（区）人民政府（管委会）", .strengthen, "加强", "畜禽养殖污染防治知识的宣传教育"⟩
theorem rule_bbfb52fcf1b7_9 (e : Evidence) :
    review check_bbfb52fcf1b7_9 e = .met ↔ fulfilled check_bbfb52fcf1b7_9 e :=
  met_iff check_bbfb52fcf1b7_9 e
example : tests check_bbfb52fcf1b7_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第十一条（节选）　编制和调整立法规划项目库和年度立法计划，应当征求省人民代表大会常务委员会法制工作机构的意见，
征求职责核对
-/
def check_f74f5f7998ea_11 : Rule := ⟨"编制和调整立法规划项目库和年度立法计划，", .procedure, "征求", "省人民代表大会常务委员会法制工作机构的意见"⟩
theorem rule_f74f5f7998ea_11 (e : Evidence) :
    review check_f74f5f7998ea_11 e = .met ↔ fulfilled check_f74f5f7998ea_11 e :=
  met_iff check_f74f5f7998ea_11 e
example : tests check_f74f5f7998ea_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第二十一条（节选）　审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_f74f5f7998ea_21 : Rule := ⟨"审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f74f5f7998ea_21 (e : Evidence) :
    review check_f74f5f7998ea_21 e = .met ↔ fulfilled check_f74f5f7998ea_21 e :=
  met_iff check_f74f5f7998ea_21 e
example : tests check_f74f5f7998ea_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第三十五条（节选）　常务委员会审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_f74f5f7998ea_35 : Rule := ⟨"常务委员会审议地方性法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_f74f5f7998ea_35 (e : Evidence) :
    review check_f74f5f7998ea_35 e = .met ↔ fulfilled check_f74f5f7998ea_35 e :=
  met_iff check_f74f5f7998ea_35 e
example : tests check_f74f5f7998ea_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

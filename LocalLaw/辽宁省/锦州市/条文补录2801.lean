import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第二十二条（节选）　市人民政府向市人民代表大会及其常务委员会提出地方性法规案，涉及多个部门行政管理权限的，应当征求相关部门的意见，
征求职责核对
-/
def check_66e50e816a9c_22 : Rule := ⟨"市人民政府向市人民代表大会及其常务委员会提出地方性法规案，涉及多个部门行政管理权限的，", .procedure, "征求", "相关部门的意见"⟩
theorem rule_66e50e816a9c_22 (e : Evidence) :
    review check_66e50e816a9c_22 e = .met ↔ fulfilled check_66e50e816a9c_22 e :=
  met_iff check_66e50e816a9c_22 e
example : tests check_66e50e816a9c_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第二十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_66e50e816a9c_27 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_66e50e816a9c_27 (e : Evidence) :
    review check_66e50e816a9c_27 e = .met ↔ fulfilled check_66e50e816a9c_27 e :=
  met_iff check_66e50e816a9c_27 e
example : tests check_66e50e816a9c_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第四十条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_66e50e816a9c_40 : Rule := ⟨"常务委员会会议审议地方性法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_66e50e816a9c_40 (e : Evidence) :
    review check_66e50e816a9c_40 e = .met ↔ fulfilled check_66e50e816a9c_40 e :=
  met_iff check_66e50e816a9c_40 e
example : tests check_66e50e816a9c_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第四十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_66e50e816a9c_43 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_66e50e816a9c_43 (e : Evidence) :
    review check_66e50e816a9c_43 e = .met ↔ fulfilled check_66e50e816a9c_43 e :=
  met_iff check_66e50e816a9c_43 e
example : tests check_66e50e816a9c_43 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第十八条（节选）　市、县（市、区）人民政府应当统筹安排生活垃圾收集、运输、处置设施建设，
统筹职责核对
-/
def check_4ca2e7861668_18 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "安排生活垃圾收集、运输、处置设施建设"⟩
theorem rule_4ca2e7861668_18 (e : Evidence) :
    review check_4ca2e7861668_18 e = .met ↔ fulfilled check_4ca2e7861668_18 e :=
  met_iff check_4ca2e7861668_18 e
example : tests check_4ca2e7861668_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第五条（节选）　市、县（市、区）人民政府应当支持大气污染防治科学技术研究、开发和应用，
支持职责核对
-/
def check_a29ee4c416a5_5 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "大气污染防治科学技术研究、开发和应用"⟩
theorem rule_a29ee4c416a5_5 (e : Evidence) :
    review check_a29ee4c416a5_5 e = .met ↔ fulfilled check_a29ee4c416a5_5 e :=
  met_iff check_a29ee4c416a5_5 e
example : tests check_a29ee4c416a5_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第九条（节选）　市、县（市、区）人民政府应当鼓励和支持有资质的企业建设电动自行车废旧蓄电池收集、贮存、处置的场所和设施。
鼓励支持职责核对
-/
def check_ffa451c7b02c_9 : Rule := ⟨"市、县（市、区）人民政府", .combined, "鼓励和支持", "有资质的企业建设电动自行车废旧蓄电池收集、贮存、处置的场所和设施"⟩
theorem rule_ffa451c7b02c_9 (e : Evidence) :
    review check_ffa451c7b02c_9 e = .met ↔ fulfilled check_ffa451c7b02c_9 e :=
  met_iff check_ffa451c7b02c_9 e
example : tests check_ffa451c7b02c_9 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第十七条（节选）　乡镇人民政府、有关街道办事处应当协助有关部门做好畜禽养殖污染防治的日常巡查工作，
协助职责核对
-/
def check_8141e4b42705_17 : Rule := ⟨"乡镇人民政府、有关街道办事处", .assistance, "协助", "有关部门做好畜禽养殖污染防治的日常巡查工作"⟩
theorem rule_8141e4b42705_17 (e : Evidence) :
    review check_8141e4b42705_17 e = .met ↔ fulfilled check_8141e4b42705_17 e :=
  met_iff check_8141e4b42705_17 e
example : tests check_8141e4b42705_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第二十一条（节选）　教育主管部门应当指导学校将红色文化融入教育工作。
指导职责核对
-/
def check_5de7790272c4_21 : Rule := ⟨"教育主管部门", .assistance, "指导", "学校将红色文化融入教育工作"⟩
theorem rule_5de7790272c4_21 (e : Evidence) :
    review check_5de7790272c4_21 e = .met ↔ fulfilled check_5de7790272c4_21 e :=
  met_iff check_5de7790272c4_21 e
example : tests check_5de7790272c4_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第二十五条（节选）　新闻媒体应当加强红色资源保护与传承的主题宣传，
加强工作力度核对
-/
def check_5de7790272c4_25 : Rule := ⟨"新闻媒体", .strengthen, "加强", "红色资源保护与传承的主题宣传"⟩
theorem rule_5de7790272c4_25 (e : Evidence) :
    review check_5de7790272c4_25 e = .met ↔ fulfilled check_5de7790272c4_25 e :=
  met_iff check_5de7790272c4_25 e
example : tests check_5de7790272c4_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

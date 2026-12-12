import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第三十六条（节选）　镇人民政府、街道办事处应当加强对传统村落的日常巡查，
加强工作力度核对
-/
def check_6bd8705c5241_36 : Rule := ⟨"镇人民政府、街道办事处", .strengthen, "加强", "对传统村落的日常巡查"⟩
theorem rule_6bd8705c5241_36 (e : Evidence) :
    review check_6bd8705c5241_36 e = .met ↔ fulfilled check_6bd8705c5241_36 e :=
  met_iff check_6bd8705c5241_36 e
example : tests check_6bd8705c5241_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第十七条（节选）　在体育宣传周期间，市、县（市、区）人民政府及其有关部门应当加强全民健身宣传，
加强工作力度核对
-/
def check_c77e3f17aa62_17 : Rule := ⟨"在体育宣传周期间，市、县（市、区）人民政府及其有关部门", .strengthen, "加强", "全民健身宣传"⟩
theorem rule_c77e3f17aa62_17 (e : Evidence) :
    review check_c77e3f17aa62_17 e = .met ↔ fulfilled check_c77e3f17aa62_17 e :=
  met_iff check_c77e3f17aa62_17 e
example : tests check_c77e3f17aa62_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第八条（节选）　市、县（市）人民政府及其有关部门、新闻媒体应当组织开展北部山区生态环境保护知识和法律法规的宣传教育活动，
组织开展职责核对
-/
def check_0373655375c3_8 : Rule := ⟨"市、县（市）人民政府及其有关部门、新闻媒体", .combined, "组织开展", "北部山区生态环境保护知识和法律法规的宣传教育活动"⟩
theorem rule_0373655375c3_8 (e : Evidence) :
    review check_0373655375c3_8 e = .met ↔ fulfilled check_0373655375c3_8 e :=
  met_iff check_0373655375c3_8 e
example : tests check_0373655375c3_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第十二条（节选）　专门委员会和工作委员会进行立法调研，应当邀请市人民代表大会代表参加。
邀请职责核对
-/
def check_c2820e8b8453_12 : Rule := ⟨"专门委员会和工作委员会进行立法调研，", .procedure, "邀请", "市人民代表大会代表参加"⟩
theorem rule_c2820e8b8453_12 (e : Evidence) :
    review check_c2820e8b8453_12 e = .met ↔ fulfilled check_c2820e8b8453_12 e :=
  met_iff check_c2820e8b8453_12 e
example : tests check_c2820e8b8453_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c2820e8b8453_14 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c2820e8b8453_14 (e : Evidence) :
    review check_c2820e8b8453_14 e = .met ↔ fulfilled check_c2820e8b8453_14 e :=
  met_iff check_c2820e8b8453_14 e
example : tests check_c2820e8b8453_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第二十六条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c2820e8b8453_26 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c2820e8b8453_26 (e : Evidence) :
    review check_c2820e8b8453_26 e = .met ↔ fulfilled check_c2820e8b8453_26 e :=
  met_iff check_c2820e8b8453_26 e
example : tests check_c2820e8b8453_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第二十八条（节选）　法制委员会审议法规案时，应当邀请有关的专门委员会的成员、工作委员会的负责人列席会议，
邀请职责核对
-/
def check_c2820e8b8453_28 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "有关的专门委员会的成员、工作委员会的负责人列席会议"⟩
theorem rule_c2820e8b8453_28 (e : Evidence) :
    review check_c2820e8b8453_28 e = .met ↔ fulfilled check_c2820e8b8453_28 e :=
  met_iff check_c2820e8b8453_28 e
example : tests check_c2820e8b8453_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第四十九条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作委员会和办公室应当督促立法规划、立法计划落实。
督促职责核对
-/
def check_c2820e8b8453_49 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关的工作委员会和办公室", .procedure, "督促", "立法规划、立法计划落实"⟩
theorem rule_c2820e8b8453_49 (e : Evidence) :
    review check_c2820e8b8453_49 e = .met ↔ fulfilled check_c2820e8b8453_49 e :=
  met_iff check_c2820e8b8453_49 e
example : tests check_c2820e8b8453_49 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门、新闻媒体应当加强对城市市容和环境卫生法律法规和科学知识的宣传，
加强工作力度核对
-/
def check_b8fd2ca845e3_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、新闻媒体", .strengthen, "加强", "对城市市容和环境卫生法律法规和科学知识的宣传"⟩
theorem rule_b8fd2ca845e3_8 (e : Evidence) :
    review check_b8fd2ca845e3_8 e = .met ↔ fulfilled check_b8fd2ca845e3_8 e :=
  met_iff check_b8fd2ca845e3_8 e
example : tests check_b8fd2ca845e3_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第十一条（节选）　海绵城市规划建设应当统筹低影响开发雨水系统、城市雨水管渠系统以及超标雨水径流排放系统，
统筹职责核对
-/
def check_8e637a517c4f_11 : Rule := ⟨"海绵城市规划建设", .coordination, "统筹", "低影响开发雨水系统、城市雨水管渠系统以及超标雨水径流排放系统"⟩
theorem rule_8e637a517c4f_11 (e : Evidence) :
    review check_8e637a517c4f_11 e = .met ↔ fulfilled check_8e637a517c4f_11 e :=
  met_iff check_8e637a517c4f_11 e
example : tests check_8e637a517c4f_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第十七条（节选）　建设单位在建设工程项目竣工后，应当组织勘察、设计、施工、监理等有关单位进行竣工验收，
组织职责核对
-/
def check_8e637a517c4f_17 : Rule := ⟨"建设单位在建设工程项目竣工后，", .coordination, "组织", "勘察、设计、施工、监理等有关单位进行竣工验收"⟩
theorem rule_8e637a517c4f_17 (e : Evidence) :
    review check_8e637a517c4f_17 e = .met ↔ fulfilled check_8e637a517c4f_17 e :=
  met_iff check_8e637a517c4f_17 e
example : tests check_8e637a517c4f_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第四条（节选）　大气污染防治应当加强对燃煤、工业、移动源、扬尘等大气污染的综合防治，
加强工作力度核对
-/
def check_baec4ad0fda2_4 : Rule := ⟨"大气污染防治", .strengthen, "加强", "对燃煤、工业、移动源、扬尘等大气污染的综合防治"⟩
theorem rule_baec4ad0fda2_4 (e : Evidence) :
    review check_baec4ad0fda2_4 e = .met ↔ fulfilled check_baec4ad0fda2_4 e :=
  met_iff check_baec4ad0fda2_4 e
example : tests check_baec4ad0fda2_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第二十二条（节选）　卤阳湖湿地应当加强湿地保护修复，
加强工作力度核对
-/
def check_fa2fa2b150d9_22 : Rule := ⟨"卤阳湖湿地", .strengthen, "加强", "湿地保护修复"⟩
theorem rule_fa2fa2b150d9_22 (e : Evidence) :
    review check_fa2fa2b150d9_22 e = .met ↔ fulfilled check_fa2fa2b150d9_22 e :=
  met_iff check_fa2fa2b150d9_22 e
example : tests check_fa2fa2b150d9_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第三条（节选）　魏长城所在地的镇人民政府、街道办事处应当配合上级人民政府及有关部门做好魏长城保护相关工作。
配合职责核对
-/
def check_96824477e22c_3 : Rule := ⟨"魏长城所在地的镇人民政府、街道办事处", .assistance, "配合", "上级人民政府及有关部门做好魏长城保护相关工作"⟩
theorem rule_96824477e22c_3 (e : Evidence) :
    review check_96824477e22c_3 e = .met ↔ fulfilled check_96824477e22c_3 e :=
  met_iff check_96824477e22c_3 e
example : tests check_96824477e22c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第十七条（节选）　市、魏长城所在地的县（市）人民政府文物主管部门应当推进魏长城资源信息化管理，
推进职责核对
-/
def check_96824477e22c_17 : Rule := ⟨"市、魏长城所在地的县（市）人民政府文物主管部门", .promotion, "推进", "魏长城资源信息化管理"⟩
theorem rule_96824477e22c_17 (e : Evidence) :
    review check_96824477e22c_17 e = .met ↔ fulfilled check_96824477e22c_17 e :=
  met_iff check_96824477e22c_17 e
example : tests check_96824477e22c_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

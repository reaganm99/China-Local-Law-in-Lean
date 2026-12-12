import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第四十二条（节选）　支持行业协会商会承接政府转移职能和参与政府购买服务，市、县（市、区）人民政府及其有关部门应当加强指导和监督。
加强工作力度核对
-/
def check_9fe79acee7f5_42 : Rule := ⟨"支持行业协会商会承接政府转移职能和参与政府购买服务，市、县（市、区）人民政府及其有关部门", .strengthen, "加强", "指导和监督"⟩
theorem rule_9fe79acee7f5_42 (e : Evidence) :
    review check_9fe79acee7f5_42 e = .met ↔ fulfilled check_9fe79acee7f5_42 e :=
  met_iff check_9fe79acee7f5_42 e
example : tests check_9fe79acee7f5_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第二十条（节选）　儿童游乐、服务设施的管理单位应当组织落实管理维护责任，
组织职责核对
-/
def check_004aaa24975e_20 : Rule := ⟨"儿童游乐、服务设施的管理单位", .coordination, "组织", "落实管理维护责任"⟩
theorem rule_004aaa24975e_20 (e : Evidence) :
    review check_004aaa24975e_20 e = .met ↔ fulfilled check_004aaa24975e_20 e :=
  met_iff check_004aaa24975e_20 e
example : tests check_004aaa24975e_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第十九条（节选）　国家机关、企事业单位、社会组织以及村居（社区）应当组织开展健身活动。
组织开展职责核对
-/
def check_3a8e44e9d056_19 : Rule := ⟨"国家机关、企事业单位、社会组织以及村居（社区）", .combined, "组织开展", "健身活动"⟩
theorem rule_3a8e44e9d056_19 (e : Evidence) :
    review check_3a8e44e9d056_19 e = .met ↔ fulfilled check_3a8e44e9d056_19 e :=
  met_iff check_3a8e44e9d056_19 e
example : tests check_3a8e44e9d056_19 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第九条（节选）　市、县(市、区)图书馆应当加强对本行政区域内分馆、特色分馆和基层服务点文献资源管理、阅读推广服务等业务的指导。
加强工作力度核对
-/
def check_880459fb8959_9 : Rule := ⟨"市、县(市、区)图书馆", .strengthen, "加强", "对本行政区域内分馆、特色分馆和基层服务点文献资源管理、阅读推广服务等业务的指导"⟩
theorem rule_880459fb8959_9 (e : Evidence) :
    review check_880459fb8959_9 e = .met ↔ fulfilled check_880459fb8959_9 e :=
  met_iff check_880459fb8959_9 e
example : tests check_880459fb8959_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第十三条（节选）　专门委员会和常务委员会工作机构进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_e2036c93dbaf_13 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_e2036c93dbaf_13 (e : Evidence) :
    review check_e2036c93dbaf_13 e = .met ↔ fulfilled check_e2036c93dbaf_13 e :=
  met_iff check_e2036c93dbaf_13 e
example : tests check_e2036c93dbaf_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第十五条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e2036c93dbaf_15 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e2036c93dbaf_15 (e : Evidence) :
    review check_e2036c93dbaf_15 e = .met ↔ fulfilled check_e2036c93dbaf_15 e :=
  met_iff check_e2036c93dbaf_15 e
example : tests check_e2036c93dbaf_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第三十二条（节选）　常务委员会会议分组审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e2036c93dbaf_32 : Rule := ⟨"常务委员会会议分组审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e2036c93dbaf_32 (e : Evidence) :
    review check_e2036c93dbaf_32 e = .met ↔ fulfilled check_e2036c93dbaf_32 e :=
  met_iff check_e2036c93dbaf_32 e
example : tests check_e2036c93dbaf_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第三十三条（节选）　常务委员会审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_e2036c93dbaf_33 : Rule := ⟨"常务委员会审议地方性法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_e2036c93dbaf_33 (e : Evidence) :
    review check_e2036c93dbaf_33 e = .met ↔ fulfilled check_e2036c93dbaf_33 e :=
  met_iff check_e2036c93dbaf_33 e
example : tests check_e2036c93dbaf_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市危险住宅处置规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对危险住宅处置工作的组织领导，
加强工作力度核对
-/
def check_23340c0303dc_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "对危险住宅处置工作的组织领导"⟩
theorem rule_23340c0303dc_3 (e : Evidence) :
    review check_23340c0303dc_3 e = .met ↔ fulfilled check_23340c0303dc_3 e :=
  met_iff check_23340c0303dc_3 e
example : tests check_23340c0303dc_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第五条（节选）　市、县（市、区）人民政府应当推进智能化市政设施建设和改造，
推进职责核对
-/
def check_dc034aa30139_5 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "智能化市政设施建设和改造"⟩
theorem rule_dc034aa30139_5 (e : Evidence) :
    review check_dc034aa30139_5 e = .met ↔ fulfilled check_dc034aa30139_5 e :=
  met_iff check_dc034aa30139_5 e
example : tests check_dc034aa30139_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当推动建立政府引导、社会支持和企业自主相结合的民营企业科技创新人才培育机制，
推动职责核对
-/
def check_d245458ab8c0_14 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "推动", "建立政府引导、社会支持和企业自主相结合的民营企业科技创新人才培育机制"⟩
theorem rule_d245458ab8c0_14 (e : Evidence) :
    review check_d245458ab8c0_14 e = .met ↔ fulfilled check_d245458ab8c0_14 e :=
  met_iff check_d245458ab8c0_14 e
example : tests check_d245458ab8c0_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第十八条（节选）　利用财政性资金设立应用类科技项目和其他相关科技项目，市、县（市、区）发展改革、经济和信息化、科学技术、财政、生态环境、农业农村、卫生健康等部门在制定相关科技规划、计划和编制项目指南时，应当听取相关行业协会、民营企业的意见，
听取职责核对
-/
def check_d245458ab8c0_18 : Rule := ⟨"利用财政性资金设立应用类科技项目和其他相关科技项目，市、县（市、区）发展改革、经济和信息化、科学技术、财政、生态环境、农业农村、卫生健康等部门在制定相关科技规划、计划和编制项目指南时，", .procedure, "听取", "相关行业协会、民营企业的意见"⟩
theorem rule_d245458ab8c0_18 (e : Evidence) :
    review check_d245458ab8c0_18 e = .met ↔ fulfilled check_d245458ab8c0_18 e :=
  met_iff check_d245458ab8c0_18 e
example : tests check_d245458ab8c0_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当推动融资担保、保险等金融方式与民营企业科技创新深度结合，
推动职责核对
-/
def check_d245458ab8c0_22 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "推动", "融资担保、保险等金融方式与民营企业科技创新深度结合"⟩
theorem rule_d245458ab8c0_22 (e : Evidence) :
    review check_d245458ab8c0_22 e = .met ↔ fulfilled check_d245458ab8c0_22 e :=
  met_iff check_d245458ab8c0_22 e
example : tests check_d245458ab8c0_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第十四条（节选）　市、县（市、区）气象主管机构应当会同自然资源和规划、生态环境、水行政等部门定期开展三垟湿地、珊溪水库等气候效应评估，
会同职责核对
-/
def check_a4f1dc7cdb2e_14 : Rule := ⟨"市、县（市、区）气象主管机构", .coordination, "会同", "自然资源和规划、生态环境、水行政等部门定期开展三垟湿地、珊溪水库等气候效应评估"⟩
theorem rule_a4f1dc7cdb2e_14 (e : Evidence) :
    review check_a4f1dc7cdb2e_14 e = .met ↔ fulfilled check_a4f1dc7cdb2e_14 e :=
  met_iff check_a4f1dc7cdb2e_14 e
example : tests check_a4f1dc7cdb2e_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第二十三条（节选）　有关单位和个人应当协助做好气候公报的编制。
协助职责核对
-/
def check_a4f1dc7cdb2e_23 : Rule := ⟨"有关单位和个人", .assistance, "协助", "做好气候公报的编制"⟩
theorem rule_a4f1dc7cdb2e_23 (e : Evidence) :
    review check_a4f1dc7cdb2e_23 e = .met ↔ fulfilled check_a4f1dc7cdb2e_23 e :=
  met_iff check_a4f1dc7cdb2e_23 e
example : tests check_a4f1dc7cdb2e_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第二十条（节选）　市、县（市、区）人民政府应当统筹制定生育、养育、教育、养老等支持政策，
统筹职责核对
-/
def check_6ea74613f973_20 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "制定生育、养育、教育、养老等支持政策"⟩
theorem rule_6ea74613f973_20 (e : Evidence) :
    review check_6ea74613f973_20 e = .met ↔ fulfilled check_6ea74613f973_20 e :=
  met_iff check_6ea74613f973_20 e
example : tests check_6ea74613f973_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙港市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
原文节选
第十一条（节选）　龙港市应当加强系统治理，
加强工作力度核对
-/
def check_54ff592ae76a_11 : Rule := ⟨"龙港市", .strengthen, "加强", "系统治理"⟩
theorem rule_54ff592ae76a_11 (e : Evidence) :
    review check_54ff592ae76a_11 e = .met ↔ fulfilled check_54ff592ae76a_11 e :=
  met_iff check_54ff592ae76a_11 e
example : tests check_54ff592ae76a_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙港市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
原文节选
第十四条（节选）　龙港市应当加强社区文化建设，
加强工作力度核对
-/
def check_54ff592ae76a_14 : Rule := ⟨"龙港市", .strengthen, "加强", "社区文化建设"⟩
theorem rule_54ff592ae76a_14 (e : Evidence) :
    review check_54ff592ae76a_14 e = .met ↔ fulfilled check_54ff592ae76a_14 e :=
  met_iff check_54ff592ae76a_14 e
example : tests check_54ff592ae76a_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

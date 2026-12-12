import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第五十三条（节选）　市、区县人民政府应当推进新型智慧城市建设，
推进职责核对
-/
def check_3f81740941e3_53 : Rule := ⟨"市、区县人民政府", .promotion, "推进", "新型智慧城市建设"⟩
theorem rule_3f81740941e3_53 (e : Evidence) :
    review check_3f81740941e3_53 e = .met ↔ fulfilled check_3f81740941e3_53 e :=
  met_iff check_3f81740941e3_53 e
example : tests check_3f81740941e3_53 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第二十一条（节选）　市、区县人民政府有关部门和残疾人联合会应当组织开展残疾人文化、体育活动，
组织开展职责核对
-/
def check_1f90cda263ef_21 : Rule := ⟨"市、区县人民政府有关部门和残疾人联合会", .combined, "组织开展", "残疾人文化、体育活动"⟩
theorem rule_1f90cda263ef_21 (e : Evidence) :
    review check_1f90cda263ef_21 e = .met ↔ fulfilled check_1f90cda263ef_21 e :=
  met_iff check_1f90cda263ef_21 e
example : tests check_1f90cda263ef_21 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第二十二条（节选）　市、区县人民政府有关部门和残疾人联合会应当加强残疾人竞技体育人才培养，
加强工作力度核对
-/
def check_1f90cda263ef_22 : Rule := ⟨"市、区县人民政府有关部门和残疾人联合会", .strengthen, "加强", "残疾人竞技体育人才培养"⟩
theorem rule_1f90cda263ef_22 (e : Evidence) :
    review check_1f90cda263ef_22 e = .met ↔ fulfilled check_1f90cda263ef_22 e :=
  met_iff check_1f90cda263ef_22 e
example : tests check_1f90cda263ef_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第六条（节选）　机关、学校、企事业单位和新闻媒体应当加强名泉保护宣传教育，
加强工作力度核对
-/
def check_c423a8a4710f_6 : Rule := ⟨"机关、学校、企事业单位和新闻媒体", .strengthen, "加强", "名泉保护宣传教育"⟩
theorem rule_c423a8a4710f_6 (e : Evidence) :
    review check_c423a8a4710f_6 e = .met ↔ fulfilled check_c423a8a4710f_6 e :=
  met_iff check_c423a8a4710f_6 e
example : tests check_c423a8a4710f_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第九条（节选）　市人民政府应当组织有关部门划定泉水直接补给区、重点渗漏带以及泉水补给区和汇集出露区内的山体、河流水系的生态控制线，
组织职责核对
-/
def check_c423a8a4710f_9 : Rule := ⟨"市人民政府", .coordination, "组织", "有关部门划定泉水直接补给区、重点渗漏带以及泉水补给区和汇集出露区内的山体、河流水系的生态控制线"⟩
theorem rule_c423a8a4710f_9 (e : Evidence) :
    review check_c423a8a4710f_9 e = .met ↔ fulfilled check_c423a8a4710f_9 e :=
  met_iff check_c423a8a4710f_9 e
example : tests check_c423a8a4710f_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第十八条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c6e29f0666d5_18 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c6e29f0666d5_18 (e : Evidence) :
    review check_c6e29f0666d5_18 e = .met ↔ fulfilled check_c6e29f0666d5_18 e :=
  met_iff check_c6e29f0666d5_18 e
example : tests check_c6e29f0666d5_18 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第三十四条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c6e29f0666d5_34 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c6e29f0666d5_34 (e : Evidence) :
    review check_c6e29f0666d5_34 e = .met ↔ fulfilled check_c6e29f0666d5_34 e :=
  met_iff check_c6e29f0666d5_34 e
example : tests check_c6e29f0666d5_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第七十一条（节选）　市人民代表大会常务委员会根据维护法制统一的原则和改革发展的需要，应当组织进行地方性法规清理。
组织职责核对
-/
def check_c6e29f0666d5_71 : Rule := ⟨"市人民代表大会常务委员会根据维护法制统一的原则和改革发展的需要，", .coordination, "组织", "进行地方性法规清理"⟩
theorem rule_c6e29f0666d5_71 (e : Evidence) :
    review check_c6e29f0666d5_71 e = .met ↔ fulfilled check_c6e29f0666d5_71 e :=
  met_iff check_c6e29f0666d5_71 e
example : tests check_c6e29f0666d5_71 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第六条（节选）　市和县（市）、长清区人民政府应当支持城市公共交通的发展，
支持职责核对
-/
def check_480ef3e46de0_6 : Rule := ⟨"市和县（市）、长清区人民政府", .assistance, "支持", "城市公共交通的发展"⟩
theorem rule_480ef3e46de0_6 (e : Evidence) :
    review check_480ef3e46de0_6 e = .met ↔ fulfilled check_480ef3e46de0_6 e :=
  met_iff check_480ef3e46de0_6 e
example : tests check_480ef3e46de0_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第二十二条（节选）　实施低效楼宇、传统商业设施等更新的，应当加强存量房屋改造利用，
加强工作力度核对
-/
def check_ee104240cedd_22 : Rule := ⟨"实施低效楼宇、传统商业设施等更新的，", .strengthen, "加强", "存量房屋改造利用"⟩
theorem rule_ee104240cedd_22 (e : Evidence) :
    review check_ee104240cedd_22 e = .met ↔ fulfilled check_ee104240cedd_22 e :=
  met_iff check_ee104240cedd_22 e
example : tests check_ee104240cedd_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第二十五条（节选）　实施城市生态空间修复治理等更新的，应当加强城市绿地系统、滨水空间规划建设，
加强工作力度核对
-/
def check_ee104240cedd_25 : Rule := ⟨"实施城市生态空间修复治理等更新的，", .strengthen, "加强", "城市绿地系统、滨水空间规划建设"⟩
theorem rule_ee104240cedd_25 (e : Evidence) :
    review check_ee104240cedd_25 e = .met ↔ fulfilled check_ee104240cedd_25 e :=
  met_iff check_ee104240cedd_25 e
example : tests check_ee104240cedd_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第二十八条（节选）　机关工会应当组织会员参与本机关内部事务的民主决策、民主管理和民主监督，
组织职责核对
-/
def check_8565113714bb_28 : Rule := ⟨"机关工会", .coordination, "组织", "会员参与本机关内部事务的民主决策、民主管理和民主监督"⟩
theorem rule_8565113714bb_28 (e : Evidence) :
    review check_8565113714bb_28 e = .met ↔ fulfilled check_8565113714bb_28 e :=
  met_iff check_8565113714bb_28 e
example : tests check_8565113714bb_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第十二条（节选）　发展改革部门对建设项目涉及市政设施的，在立项时应当征求市政设施主管部门的意见。
征求职责核对
-/
def check_1d68ba7b3e30_12 : Rule := ⟨"发展改革部门对建设项目涉及市政设施的，在立项时", .procedure, "征求", "市政设施主管部门的意见"⟩
theorem rule_1d68ba7b3e30_12 (e : Evidence) :
    review check_1d68ba7b3e30_12 e = .met ↔ fulfilled check_1d68ba7b3e30_12 e :=
  met_iff check_1d68ba7b3e30_12 e
example : tests check_1d68ba7b3e30_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第十条（节选）　新建、改建、扩建的建设工程，需要设置户外广告并纳入建筑设计方案的，自然资源和规划部门应当征求城市管理部门意见。
征求职责核对
-/
def check_3dd15d4afca7_10 : Rule := ⟨"新建、改建、扩建的建设工程，需要设置户外广告并纳入建筑设计方案的，自然资源和规划部门", .procedure, "征求", "城市管理部门意见"⟩
theorem rule_3dd15d4afca7_10 (e : Evidence) :
    review check_3dd15d4afca7_10 e = .met ↔ fulfilled check_3dd15d4afca7_10 e :=
  met_iff check_3dd15d4afca7_10 e
example : tests check_3dd15d4afca7_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第十六条（节选）　市、区县人民政府应当统筹推进数字产业化发展，
统筹推进职责核对
-/
def check_bc4d8377eac5_16 : Rule := ⟨"市、区县人民政府", .combined, "统筹推进", "数字产业化发展"⟩
theorem rule_bc4d8377eac5_16 (e : Evidence) :
    review check_bc4d8377eac5_16 e = .met ↔ fulfilled check_bc4d8377eac5_16 e :=
  met_iff check_bc4d8377eac5_16 e
example : tests check_bc4d8377eac5_16 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第二十一条（节选）　工业和信息化、科学技术等部门应当支持人工智能产业发展，
支持职责核对
-/
def check_bc4d8377eac5_21 : Rule := ⟨"工业和信息化、科学技术等部门", .assistance, "支持", "人工智能产业发展"⟩
theorem rule_bc4d8377eac5_21 (e : Evidence) :
    review check_bc4d8377eac5_21 e = .met ↔ fulfilled check_bc4d8377eac5_21 e :=
  met_iff check_bc4d8377eac5_21 e
example : tests check_bc4d8377eac5_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第二十九条（节选）　市、区县人民政府应当推进数字政府建设，
推进职责核对
-/
def check_bc4d8377eac5_29 : Rule := ⟨"市、区县人民政府", .promotion, "推进", "数字政府建设"⟩
theorem rule_bc4d8377eac5_29 (e : Evidence) :
    review check_bc4d8377eac5_29 e = .met ↔ fulfilled check_bc4d8377eac5_29 e :=
  met_iff check_bc4d8377eac5_29 e
example : tests check_bc4d8377eac5_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第四十八条（节选）　市、区县人民政府应当推动数字经济产业用地市场化配置，
推动职责核对
-/
def check_bc4d8377eac5_48 : Rule := ⟨"市、区县人民政府", .promotion, "推动", "数字经济产业用地市场化配置"⟩
theorem rule_bc4d8377eac5_48 (e : Evidence) :
    review check_bc4d8377eac5_48 e = .met ↔ fulfilled check_bc4d8377eac5_48 e :=
  met_iff check_bc4d8377eac5_48 e
example : tests check_bc4d8377eac5_48 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第五十一条（节选）　市、区县人民政府应当支持企业举办、参加数字经济领域的国内国际会展、赛事、论坛等活动，
支持职责核对
-/
def check_bc4d8377eac5_51 : Rule := ⟨"市、区县人民政府", .assistance, "支持", "企业举办、参加数字经济领域的国内国际会展、赛事、论坛等活动"⟩
theorem rule_bc4d8377eac5_51 (e : Evidence) :
    review check_bc4d8377eac5_51 e = .met ↔ fulfilled check_bc4d8377eac5_51 e :=
  met_iff check_bc4d8377eac5_51 e
example : tests check_bc4d8377eac5_51 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第十九条（节选）　市、区县人民政府应当统筹推进文化馆、图书馆、科技馆、博物馆、美术馆等文化旅游设施建设，
统筹推进职责核对
-/
def check_ea6bed7598ef_19 : Rule := ⟨"市、区县人民政府", .combined, "统筹推进", "文化馆、图书馆、科技馆、博物馆、美术馆等文化旅游设施建设"⟩
theorem rule_ea6bed7598ef_19 (e : Evidence) :
    review check_ea6bed7598ef_19 e = .met ↔ fulfilled check_ea6bed7598ef_19 e :=
  met_iff check_ea6bed7598ef_19 e
example : tests check_ea6bed7598ef_19 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第二十五条（节选）　市、区县人民政府应当加大对旅游业的财政支持，
加强工作力度核对
-/
def check_ea6bed7598ef_25 : Rule := ⟨"市、区县人民政府", .strengthen, "加大", "对旅游业的财政支持"⟩
theorem rule_ea6bed7598ef_25 (e : Evidence) :
    review check_ea6bed7598ef_25 e = .met ↔ fulfilled check_ea6bed7598ef_25 e :=
  met_iff check_ea6bed7598ef_25 e
example : tests check_ea6bed7598ef_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第三十四条（节选）　区县人民政府应当推进旅游民宿开办流程便利化改革，
推进职责核对
-/
def check_ea6bed7598ef_34 : Rule := ⟨"区县人民政府", .promotion, "推进", "旅游民宿开办流程便利化改革"⟩
theorem rule_ea6bed7598ef_34 (e : Evidence) :
    review check_ea6bed7598ef_34 e = .met ↔ fulfilled check_ea6bed7598ef_34 e :=
  met_iff check_ea6bed7598ef_34 e
example : tests check_ea6bed7598ef_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第六条（节选）　市、区县人民政府应当推进智慧交通建设，
推进职责核对
-/
def check_e93ddb2ef599_6 : Rule := ⟨"市、区县人民政府", .promotion, "推进", "智慧交通建设"⟩
theorem rule_e93ddb2ef599_6 (e : Evidence) :
    review check_e93ddb2ef599_6 e = .met ↔ fulfilled check_e93ddb2ef599_6 e :=
  met_iff check_e93ddb2ef599_6 e
example : tests check_e93ddb2ef599_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第十九条（节选）　从事机动车和非道路移动机械检验、维修的单位、企业及相关行业协会应当加强自我管理、自我约束，
加强工作力度核对
-/
def check_e93ddb2ef599_19 : Rule := ⟨"从事机动车和非道路移动机械检验、维修的单位、企业及相关行业协会", .strengthen, "加强", "自我管理、自我约束"⟩
theorem rule_e93ddb2ef599_19 (e : Evidence) :
    review check_e93ddb2ef599_19 e = .met ↔ fulfilled check_e93ddb2ef599_19 e :=
  met_iff check_e93ddb2ef599_19 e
example : tests check_e93ddb2ef599_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第四十条（节选）　气象灾害应急处置工作结束后，市、区县人民政府应当组织有关部门对气象灾害造成的损失进行调查、评估，
组织职责核对
-/
def check_556720ee47d8_40 : Rule := ⟨"气象灾害应急处置工作结束后，市、区县人民政府", .coordination, "组织", "有关部门对气象灾害造成的损失进行调查、评估"⟩
theorem rule_556720ee47d8_40 (e : Evidence) :
    review check_556720ee47d8_40 e = .met ↔ fulfilled check_556720ee47d8_40 e :=
  met_iff check_556720ee47d8_40 e
example : tests check_556720ee47d8_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第十六条（节选）　发展改革、市场监管等部门应当推进社会信用体系建设，
推进职责核对
-/
def check_dab875d950e5_16 : Rule := ⟨"发展改革、市场监管等部门", .promotion, "推进", "社会信用体系建设"⟩
theorem rule_dab875d950e5_16 (e : Evidence) :
    review check_dab875d950e5_16 e = .met ↔ fulfilled check_dab875d950e5_16 e :=
  met_iff check_dab875d950e5_16 e
example : tests check_dab875d950e5_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第四十条（节选）　司法行政部门应当协调调解组织、调解力量入驻。
协调职责核对
-/
def check_dab875d950e5_40 : Rule := ⟨"司法行政部门", .coordination, "协调", "调解组织、调解力量入驻"⟩
theorem rule_dab875d950e5_40 (e : Evidence) :
    review check_dab875d950e5_40 e = .met ↔ fulfilled check_dab875d950e5_40 e :=
  met_iff check_dab875d950e5_40 e
example : tests check_dab875d950e5_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第四十九条（节选）　承担平安建设日常工作的机构应当强化矛盾纠纷预防化解数字化建设，
加强工作力度核对
-/
def check_dab875d950e5_49 : Rule := ⟨"承担平安建设日常工作的机构", .strengthen, "强化", "矛盾纠纷预防化解数字化建设"⟩
theorem rule_dab875d950e5_49 (e : Evidence) :
    review check_dab875d950e5_49 e = .met ↔ fulfilled check_dab875d950e5_49 e :=
  met_iff check_dab875d950e5_49 e
example : tests check_dab875d950e5_49 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第十三条（节选）　劳动部门、街道办事处、居民委员会及有关单位，应当加强对城镇待业青年的管理，
加强工作力度核对
-/
def check_fae13ab59e26_13 : Rule := ⟨"劳动部门、街道办事处、居民委员会及有关单位，", .strengthen, "加强", "对城镇待业青年的管理"⟩
theorem rule_fae13ab59e26_13 (e : Evidence) :
    review check_fae13ab59e26_13 e = .met ↔ fulfilled check_fae13ab59e26_13 e :=
  met_iff check_fae13ab59e26_13 e
example : tests check_fae13ab59e26_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第十八条（节选）　工商、税务、物价、卫生、文化、广播电视、新闻出版、劳动等部门，应当加强各综合市场和专业市场的管理，
加强工作力度核对
-/
def check_fae13ab59e26_18 : Rule := ⟨"工商、税务、物价、卫生、文化、广播电视、新闻出版、劳动等部门，", .strengthen, "加强", "各综合市场和专业市场的管理"⟩
theorem rule_fae13ab59e26_18 (e : Evidence) :
    review check_fae13ab59e26_18 e = .met ↔ fulfilled check_fae13ab59e26_18 e :=
  met_iff check_fae13ab59e26_18 e
example : tests check_fae13ab59e26_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第二十三条（节选）　全社会都应当支持劳动改造、劳动教养工作。
支持职责核对
-/
def check_fae13ab59e26_23 : Rule := ⟨"全社会都", .assistance, "支持", "劳动改造、劳动教养工作"⟩
theorem rule_fae13ab59e26_23 (e : Evidence) :
    review check_fae13ab59e26_23 e = .met ↔ fulfilled check_fae13ab59e26_23 e :=
  met_iff check_fae13ab59e26_23 e
example : tests check_fae13ab59e26_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第八条（节选）　机关、学校、企事业单位和新闻媒体应当加强绿化宣传教育，
加强工作力度核对
-/
def check_d875caf8823f_8 : Rule := ⟨"机关、学校、企事业单位和新闻媒体", .strengthen, "加强", "绿化宣传教育"⟩
theorem rule_d875caf8823f_8 (e : Evidence) :
    review check_d875caf8823f_8 e = .met ↔ fulfilled check_d875caf8823f_8 e :=
  met_iff check_d875caf8823f_8 e
example : tests check_d875caf8823f_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第三十二条（节选）　市、区县人民政府，绿化主管部门和有关部门应当加强南部山区等重点生态功能区、水源涵养区的森林资源保护和防护林建设，
加强工作力度核对
-/
def check_d875caf8823f_32 : Rule := ⟨"市、区县人民政府，绿化主管部门和有关部门", .strengthen, "加强", "南部山区等重点生态功能区、水源涵养区的森林资源保护和防护林建设"⟩
theorem rule_d875caf8823f_32 (e : Evidence) :
    review check_d875caf8823f_32 e = .met ↔ fulfilled check_d875caf8823f_32 e :=
  met_iff check_d875caf8823f_32 e
example : tests check_d875caf8823f_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第三十三条（节选）　市、区县人民政府，绿化主管部门和有关部门应当加强黄河干线沿岸生态防护林建设，
加强工作力度核对
-/
def check_d875caf8823f_33 : Rule := ⟨"市、区县人民政府，绿化主管部门和有关部门", .strengthen, "加强", "黄河干线沿岸生态防护林建设"⟩
theorem rule_d875caf8823f_33 (e : Evidence) :
    review check_d875caf8823f_33 e = .met ↔ fulfilled check_d875caf8823f_33 e :=
  met_iff check_d875caf8823f_33 e
example : tests check_d875caf8823f_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第四条（节选）　政府有关部门、各行业管理部门、工会组织和企业应当配合劳动行政部门做好职业技能鉴定管理工作。
配合职责核对
-/
def check_55e8a2cee520_4 : Rule := ⟨"政府有关部门、各行业管理部门、工会组织和企业", .assistance, "配合", "劳动行政部门做好职业技能鉴定管理工作"⟩
theorem rule_55e8a2cee520_4 (e : Evidence) :
    review check_55e8a2cee520_4 e = .met ↔ fulfilled check_55e8a2cee520_4 e :=
  met_iff check_55e8a2cee520_4 e
example : tests check_55e8a2cee520_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第十八条（节选）　市、区县农业农村部门应当组织推广微滴灌、水肥一体化等农业节水用水新技术、新工艺、新产品，
组织职责核对
-/
def check_284707f7a9b2_18 : Rule := ⟨"市、区县农业农村部门", .coordination, "组织", "推广微滴灌、水肥一体化等农业节水用水新技术、新工艺、新产品"⟩
theorem rule_284707f7a9b2_18 (e : Evidence) :
    review check_284707f7a9b2_18 e = .met ↔ fulfilled check_284707f7a9b2_18 e :=
  met_iff check_284707f7a9b2_18 e
example : tests check_284707f7a9b2_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第二十七条（节选）　供水企业和自建供水设施的单位，应当加强供水设施的维护和管理，
加强工作力度核对
-/
def check_284707f7a9b2_27 : Rule := ⟨"供水企业和自建供水设施的单位，", .strengthen, "加强", "供水设施的维护和管理"⟩
theorem rule_284707f7a9b2_27 (e : Evidence) :
    review check_284707f7a9b2_27 e = .met ↔ fulfilled check_284707f7a9b2_27 e :=
  met_iff check_284707f7a9b2_27 e
example : tests check_284707f7a9b2_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第三十条（节选）　新建、改建、扩建各类开发区（园区）应当统筹规划建设废水集中处理和回用设施，
统筹职责核对
-/
def check_284707f7a9b2_30 : Rule := ⟨"新建、改建、扩建各类开发区（园区）", .coordination, "统筹", "规划建设废水集中处理和回用设施"⟩
theorem rule_284707f7a9b2_30 (e : Evidence) :
    review check_284707f7a9b2_30 e = .met ↔ fulfilled check_284707f7a9b2_30 e :=
  met_iff check_284707f7a9b2_30 e
example : tests check_284707f7a9b2_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第十五条（节选）　行政审批服务推行事项联办，行政审批服务部门、监督管理部门以及其他相关单位应当加强业务协同、系统联通和数据共享，
加强工作力度核对
-/
def check_a9954c042f91_15 : Rule := ⟨"行政审批服务推行事项联办，行政审批服务部门、监督管理部门以及其他相关单位", .strengthen, "加强", "业务协同、系统联通和数据共享"⟩
theorem rule_a9954c042f91_15 (e : Evidence) :
    review check_a9954c042f91_15 e = .met ↔ fulfilled check_a9954c042f91_15 e :=
  met_iff check_a9954c042f91_15 e
example : tests check_a9954c042f91_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第五十一条（节选）　机关、企事业单位、村（居）、社会团体和其他组织，应当督促所属人员自觉遵守交通安全法律法规，
督促职责核对
-/
def check_4e3e1f2a03cc_51 : Rule := ⟨"机关、企事业单位、村（居）、社会团体和其他组织，", .procedure, "督促", "所属人员自觉遵守交通安全法律法规"⟩
theorem rule_4e3e1f2a03cc_51 (e : Evidence) :
    review check_4e3e1f2a03cc_51 e = .met ↔ fulfilled check_4e3e1f2a03cc_51 e :=
  met_iff check_4e3e1f2a03cc_51 e
example : tests check_4e3e1f2a03cc_51 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第七条（节选）　钢结构建筑应用应当推进以标准化设计、工厂化生产、装配化施工、一体化装修、信息化管理、资源化再利用为核心的建筑产业化模式。
推进职责核对
-/
def check_f3f9f3acdb3d_7 : Rule := ⟨"钢结构建筑应用", .promotion, "推进", "以标准化设计、工厂化生产、装配化施工、一体化装修、信息化管理、资源化再利用为核心的建筑产业化模式"⟩
theorem rule_f3f9f3acdb3d_7 (e : Evidence) :
    review check_f3f9f3acdb3d_7 e = .met ↔ fulfilled check_f3f9f3acdb3d_7 e :=
  met_iff check_f3f9f3acdb3d_7 e
example : tests check_f3f9f3acdb3d_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第十四条（节选）　新闻媒体应当加大对钢结构建筑应用的宣传力度，
加强工作力度核对
-/
def check_f3f9f3acdb3d_14 : Rule := ⟨"新闻媒体", .strengthen, "加大", "对钢结构建筑应用的宣传力度"⟩
theorem rule_f3f9f3acdb3d_14 (e : Evidence) :
    review check_f3f9f3acdb3d_14 e = .met ↔ fulfilled check_f3f9f3acdb3d_14 e :=
  met_iff check_f3f9f3acdb3d_14 e
example : tests check_f3f9f3acdb3d_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

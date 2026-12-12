import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第十一条（节选）　市、金坛区人民政府及其有关部门、新闻媒体应当加强对三星村遗址保护的宣传，
加强工作力度核对
-/
def check_2b711e4313dd_11 : Rule := ⟨"市、金坛区人民政府及其有关部门、新闻媒体", .strengthen, "加强", "对三星村遗址保护的宣传"⟩
theorem rule_2b711e4313dd_11 (e : Evidence) :
    review check_2b711e4313dd_11 e = .met ↔ fulfilled check_2b711e4313dd_11 e :=
  met_iff check_2b711e4313dd_11 e
example : tests check_2b711e4313dd_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第二十二条（节选）　经营主体登记机关应当会同税务、人力资源社会保障、医疗保障、住房公积金管理、人民法院等部门和单位建立高效便利有序的经营主体歇业注销协同服务机制，
会同职责核对
-/
def check_1b1079f1390b_22 : Rule := ⟨"经营主体登记机关", .coordination, "会同", "税务、人力资源社会保障、医疗保障、住房公积金管理、人民法院等部门和单位建立高效便利有序的经营主体歇业注销协同服务机制"⟩
theorem rule_1b1079f1390b_22 (e : Evidence) :
    review check_1b1079f1390b_22 e = .met ↔ fulfilled check_1b1079f1390b_22 e :=
  met_iff check_1b1079f1390b_22 e
example : tests check_1b1079f1390b_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第四十条（节选）　市、县级市（区）人民政府及生态环境等部门应当统筹推进经济社会发展与生态环境保护，
统筹推进职责核对
-/
def check_1b1079f1390b_40 : Rule := ⟨"市、县级市（区）人民政府及生态环境等部门", .combined, "统筹推进", "经济社会发展与生态环境保护"⟩
theorem rule_1b1079f1390b_40 (e : Evidence) :
    review check_1b1079f1390b_40 e = .met ↔ fulfilled check_1b1079f1390b_40 e :=
  met_iff check_1b1079f1390b_40 e
example : tests check_1b1079f1390b_40 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第十九条（节选）　市、县级市（区）物业管理主管部门对符合召开首次业主大会会议条件的住宅小区，应当督促建设单位及时向街道办事处（镇人民政府）移交相关资料，
督促职责核对
-/
def check_b8e68550ffb2_19 : Rule := ⟨"市、县级市（区）物业管理主管部门对符合召开首次业主大会会议条件的住宅小区，", .procedure, "督促", "建设单位及时向街道办事处（镇人民政府）移交相关资料"⟩
theorem rule_b8e68550ffb2_19 (e : Evidence) :
    review check_b8e68550ffb2_19 e = .met ↔ fulfilled check_b8e68550ffb2_19 e :=
  met_iff check_b8e68550ffb2_19 e
example : tests check_b8e68550ffb2_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第六条（节选）　工会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，应当协助做好儿童友好城市建设工作。
协助职责核对
-/
def check_d3c245e3de8e_6 : Rule := ⟨"工会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，", .assistance, "协助", "做好儿童友好城市建设工作"⟩
theorem rule_d3c245e3de8e_6 (e : Evidence) :
    review check_d3c245e3de8e_6 e = .met ↔ fulfilled check_d3c245e3de8e_6 e :=
  met_iff check_d3c245e3de8e_6 e
example : tests check_d3c245e3de8e_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第十九条（节选）　公共场所、公共交通站点、旅游景区景点等应当推进便利服务设施配置，
推进职责核对
-/
def check_d3c245e3de8e_19 : Rule := ⟨"公共场所、公共交通站点、旅游景区景点等", .promotion, "推进", "便利服务设施配置"⟩
theorem rule_d3c245e3de8e_19 (e : Evidence) :
    review check_d3c245e3de8e_19 e = .met ↔ fulfilled check_d3c245e3de8e_19 e :=
  met_iff check_d3c245e3de8e_19 e
example : tests check_d3c245e3de8e_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当推动家庭家教家风建设。
推动职责核对
-/
def check_d3c245e3de8e_33 : Rule := ⟨"市、县级市（区）人民政府", .promotion, "推动", "家庭家教家风建设"⟩
theorem rule_d3c245e3de8e_33 (e : Evidence) :
    review check_d3c245e3de8e_33 e = .met ↔ fulfilled check_d3c245e3de8e_33 e :=
  met_iff check_d3c245e3de8e_33 e
example : tests check_d3c245e3de8e_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第七条（节选）　市、县级市（区）人民政府应当促进全域公交一体化发展，
促进职责核对
-/
def check_f610e5a9c0ba_7 : Rule := ⟨"市、县级市（区）人民政府", .promotion, "促进", "全域公交一体化发展"⟩
theorem rule_f610e5a9c0ba_7 (e : Evidence) :
    review check_f610e5a9c0ba_7 e = .met ↔ fulfilled check_f610e5a9c0ba_7 e :=
  met_iff check_f610e5a9c0ba_7 e
example : tests check_f610e5a9c0ba_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第二十九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_35f278c2ae71_29 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_35f278c2ae71_29 (e : Evidence) :
    review check_35f278c2ae71_29 e = .met ↔ fulfilled check_35f278c2ae71_29 e :=
  met_iff check_35f278c2ae71_29 e
example : tests check_35f278c2ae71_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第四十七条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_35f278c2ae71_47 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_35f278c2ae71_47 (e : Evidence) :
    review check_35f278c2ae71_47 e = .met ↔ fulfilled check_35f278c2ae71_47 e :=
  met_iff check_35f278c2ae71_47 e
example : tests check_35f278c2ae71_47 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第四十八条（节选）　常务委员会审议地方性法规案时，应当邀请有关的人民代表大会代表列席会议，
邀请职责核对
-/
def check_35f278c2ae71_48 : Rule := ⟨"常务委员会审议地方性法规案时，", .procedure, "邀请", "有关的人民代表大会代表列席会议"⟩
theorem rule_35f278c2ae71_48 (e : Evidence) :
    review check_35f278c2ae71_48 e = .met ↔ fulfilled check_35f278c2ae71_48 e :=
  met_iff check_35f278c2ae71_48 e
example : tests check_35f278c2ae71_48 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第三十六条（节选）　国家机关、企业事业单位、社会团体以及其他社会组织应当支持职工参加劳动教育指导服务和实践活动。
支持职责核对
-/
def check_7164a3c0e01f_36 : Rule := ⟨"国家机关、企业事业单位、社会团体以及其他社会组织", .assistance, "支持", "职工参加劳动教育指导服务和实践活动"⟩
theorem rule_7164a3c0e01f_36 (e : Evidence) :
    review check_7164a3c0e01f_36 e = .met ↔ fulfilled check_7164a3c0e01f_36 e :=
  met_iff check_7164a3c0e01f_36 e
example : tests check_7164a3c0e01f_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第五十六条（节选）　市、辖市（区）人民政府应当鼓励整理、研究和利用历史文化资源，
鼓励职责核对
-/
def check_b939f66f4944_56 : Rule := ⟨"市、辖市（区）人民政府", .promotion, "鼓励", "整理、研究和利用历史文化资源"⟩
theorem rule_b939f66f4944_56 (e : Evidence) :
    review check_b939f66f4944_56 e = .met ↔ fulfilled check_b939f66f4944_56 e :=
  met_iff check_b939f66f4944_56 e
example : tests check_b939f66f4944_56 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第七条（节选）　各级人民政府、有关部门和单位、新闻媒体等应当加强地下管线安全和保护的宣传教育与知识普及工作，
加强工作力度核对
-/
def check_365cc74902ec_7 : Rule := ⟨"各级人民政府、有关部门和单位、新闻媒体等", .strengthen, "加强", "地下管线安全和保护的宣传教育与知识普及工作"⟩
theorem rule_365cc74902ec_7 (e : Evidence) :
    review check_365cc74902ec_7 e = .met ↔ fulfilled check_365cc74902ec_7 e :=
  met_iff check_365cc74902ec_7 e
example : tests check_365cc74902ec_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第十一条（节选）　国家机关、企业事业单位、社会组织和新闻媒体应当加强老年人权益保障和居家养老服务政策、服务内容的宣传，
加强工作力度核对
-/
def check_6849e1409f67_11 : Rule := ⟨"国家机关、企业事业单位、社会组织和新闻媒体", .strengthen, "加强", "老年人权益保障和居家养老服务政策、服务内容的宣传"⟩
theorem rule_6849e1409f67_11 (e : Evidence) :
    review check_6849e1409f67_11 e = .met ↔ fulfilled check_6849e1409f67_11 e :=
  met_iff check_6849e1409f67_11 e
example : tests check_6849e1409f67_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第二十三条（节选）　镇人民政府、街道办事处应当加强社区养老服务设施的运营、管理和维护；
加强工作力度核对
-/
def check_6849e1409f67_23 : Rule := ⟨"镇人民政府、街道办事处", .strengthen, "加强", "社区养老服务设施的运营、管理和维护"⟩
theorem rule_6849e1409f67_23 (e : Evidence) :
    review check_6849e1409f67_23 e = .met ↔ fulfilled check_6849e1409f67_23 e :=
  met_iff check_6849e1409f67_23 e
example : tests check_6849e1409f67_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第九条（节选）　本市各级人民政府及其有关部门、新闻媒体应当加强新能源相关的宣传，
加强工作力度核对
-/
def check_5e1a84009411_9 : Rule := ⟨"本市各级人民政府及其有关部门、新闻媒体", .strengthen, "加强", "新能源相关的宣传"⟩
theorem rule_5e1a84009411_9 (e : Evidence) :
    review check_5e1a84009411_9 e = .met ↔ fulfilled check_5e1a84009411_9 e :=
  met_iff check_5e1a84009411_9 e
example : tests check_5e1a84009411_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第三十五条（节选）　高新技术产业开发区、经济技术开发区以及其他各类工业集聚区，应当加强用水、排水管理。
加强工作力度核对
-/
def check_16696d088346_35 : Rule := ⟨"高新技术产业开发区、经济技术开发区以及其他各类工业集聚区，", .strengthen, "加强", "用水、排水管理"⟩
theorem rule_16696d088346_35 (e : Evidence) :
    review check_16696d088346_35 e = .met ↔ fulfilled check_16696d088346_35 e :=
  met_iff check_16696d088346_35 e
example : tests check_16696d088346_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第三十九条（节选）　市、县级市（区）人民政府及有关部门应当推动对废塑料、废玻璃、废竹木、废织物等低值可回收物进行资源化利用。
推动职责核对
-/
def check_677d81819e91_39 : Rule := ⟨"市、县级市（区）人民政府及有关部门", .promotion, "推动", "对废塑料、废玻璃、废竹木、废织物等低值可回收物进行资源化利用"⟩
theorem rule_677d81819e91_39 (e : Evidence) :
    review check_677d81819e91_39 e = .met ↔ fulfilled check_677d81819e91_39 e :=
  met_iff check_677d81819e91_39 e
example : tests check_677d81819e91_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第二十四条（节选）　市、县级市（区）人民政府及其文化旅游等部门应当推进锡剧学术研究和交流，
推进职责核对
-/
def check_ed37d0668b9d_24 : Rule := ⟨"市、县级市（区）人民政府及其文化旅游等部门", .promotion, "推进", "锡剧学术研究和交流"⟩
theorem rule_ed37d0668b9d_24 (e : Evidence) :
    review check_ed37d0668b9d_24 e = .met ↔ fulfilled check_ed37d0668b9d_24 e :=
  met_iff check_ed37d0668b9d_24 e
example : tests check_ed37d0668b9d_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

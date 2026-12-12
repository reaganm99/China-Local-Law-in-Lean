import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第四十条（节选）　自贸试验区应当加强能源仓储基础设施建设，
加强工作力度核对
-/
def check_113d7b3ae463_40 : Rule := ⟨"自贸试验区", .strengthen, "加强", "能源仓储基础设施建设"⟩
theorem rule_113d7b3ae463_40 (e : Evidence) :
    review check_113d7b3ae463_40 e = .met ↔ fulfilled check_113d7b3ae463_40 e :=
  met_iff check_113d7b3ae463_40 e
example : tests check_113d7b3ae463_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第十五条（节选）　县级以上人民政府应当鼓励农业基础科学和重大关键技术研究，
鼓励职责核对
-/
def check_2774f6746c99_15 : Rule := ⟨"县级以上人民政府", .promotion, "鼓励", "农业基础科学和重大关键技术研究"⟩
theorem rule_2774f6746c99_15 (e : Evidence) :
    review check_2774f6746c99_15 e = .met ↔ fulfilled check_2774f6746c99_15 e :=
  met_iff check_2774f6746c99_15 e
example : tests check_2774f6746c99_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第三十三条（节选）　管委会应当加强景区景点、资源保护、科普知识、文明建设等宣传工作。
加强工作力度核对
-/
def check_c8471662bcb3_33 : Rule := ⟨"管委会", .strengthen, "加强", "景区景点、资源保护、科普知识、文明建设等宣传工作"⟩
theorem rule_c8471662bcb3_33 (e : Evidence) :
    review check_c8471662bcb3_33 e = .met ↔ fulfilled check_c8471662bcb3_33 e :=
  met_iff check_c8471662bcb3_33 e
example : tests check_c8471662bcb3_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第七条（节选）　省人大常委会在组织调查、视察、检查等闭会期间代表活动时，省人大有关专门委员会、人大常委会和地区人大工委的工作机构和办事机构应当协助代表收集、整理、提炼代表建议、批评和意见素材。
协助职责核对
-/
def check_9ec88050963a_7 : Rule := ⟨"省人大常委会在组织调查、视察、检查等闭会期间代表活动时，省人大有关专门委员会、人大常委会和地区人大工委的工作机构和办事机构", .assistance, "协助", "代表收集、整理、提炼代表建议、批评和意见素材"⟩
theorem rule_9ec88050963a_7 (e : Evidence) :
    review check_9ec88050963a_7 e = .met ↔ fulfilled check_9ec88050963a_7 e :=
  met_iff check_9ec88050963a_7 e
example : tests check_9ec88050963a_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第四十条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_56ec4f7d4708_40 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_56ec4f7d4708_40 (e : Evidence) :
    review check_56ec4f7d4708_40 e = .met ↔ fulfilled check_56ec4f7d4708_40 e :=
  met_iff check_56ec4f7d4708_40 e
example : tests check_56ec4f7d4708_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第五十六条（节选）　常务委员会会议审议法规案，提案人应当派人听取意见，
派员职责核对
-/
def check_56ec4f7d4708_56 : Rule := ⟨"常务委员会会议审议法规案，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_56ec4f7d4708_56 (e : Evidence) :
    review check_56ec4f7d4708_56 e = .met ↔ fulfilled check_56ec4f7d4708_56 e :=
  met_iff check_56ec4f7d4708_56 e
example : tests check_56ec4f7d4708_56 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第十九条（节选）　省包联企业工作专班应当指导督促市（地）、县（市、区）、乡镇（街道）建立健全包联工作机制，
指导职责核对
-/
def check_d525f3e32ae3_19 : Rule := ⟨"省包联企业工作专班", .assistance, "指导", "督促市（地）、县（市、区）、乡镇（街道）建立健全包联工作机制"⟩
theorem rule_d525f3e32ae3_19 (e : Evidence) :
    review check_d525f3e32ae3_19 e = .met ↔ fulfilled check_d525f3e32ae3_19 e :=
  met_iff check_d525f3e32ae3_19 e
example : tests check_d525f3e32ae3_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第九条（节选）　各级体育行政部门应当会同各行政部门、企业事业单位、社会团体广泛组织开展全民健身活动，
会同职责核对
-/
def check_bb38994544c2_9 : Rule := ⟨"各级体育行政部门", .coordination, "会同", "各行政部门、企业事业单位、社会团体广泛组织开展全民健身活动"⟩
theorem rule_bb38994544c2_9 (e : Evidence) :
    review check_bb38994544c2_9 e = .met ↔ fulfilled check_bb38994544c2_9 e :=
  met_iff check_bb38994544c2_9 e
example : tests check_bb38994544c2_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第十八条（节选）　国家设立的研究开发机构、高等学校应当加强对科技成果转化的管理、组织和协调；
加强工作力度核对
-/
def check_e2406d99cb28_18 : Rule := ⟨"国家设立的研究开发机构、高等学校", .strengthen, "加强", "对科技成果转化的管理、组织和协调"⟩
theorem rule_e2406d99cb28_18 (e : Evidence) :
    review check_e2406d99cb28_18 e = .met ↔ fulfilled check_e2406d99cb28_18 e :=
  met_iff check_e2406d99cb28_18 e
example : tests check_e2406d99cb28_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第九条（节选）　相关新闻媒体应当加强对义务植树、国土绿化的公益宣传，
加强工作力度核对
-/
def check_b4b01a578af5_9 : Rule := ⟨"相关新闻媒体", .strengthen, "加强", "对义务植树、国土绿化的公益宣传"⟩
theorem rule_b4b01a578af5_9 (e : Evidence) :
    review check_b4b01a578af5_9 e = .met ↔ fulfilled check_b4b01a578af5_9 e :=
  met_iff check_b4b01a578af5_9 e
example : tests check_b4b01a578af5_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第十九条（节选）　县级人民政府绿化委员会办公室应当组织专业技术人员对本行政区域内参加义务植树的单位和个人进行技术指导。
组织职责核对
-/
def check_b4b01a578af5_19 : Rule := ⟨"县级人民政府绿化委员会办公室", .coordination, "组织", "专业技术人员对本行政区域内参加义务植树的单位和个人进行技术指导"⟩
theorem rule_b4b01a578af5_19 (e : Evidence) :
    review check_b4b01a578af5_19 e = .met ↔ fulfilled check_b4b01a578af5_19 e :=
  met_iff check_b4b01a578af5_19 e
example : tests check_b4b01a578af5_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第十三条（节选）　各级农业、林业、水利、畜牧兽医等部门，农业机械管理机构和供销合作社、科协等组织，应当组织农民专业合作社领办人及成员接受相关产业政策、法律知识、生产技术、经营管理知识等培训，
组织职责核对
-/
def check_6d6745983cbc_13 : Rule := ⟨"各级农业、林业、水利、畜牧兽医等部门，农业机械管理机构和供销合作社、科协等组织，", .coordination, "组织", "农民专业合作社领办人及成员接受相关产业政策、法律知识、生产技术、经营管理知识等培训"⟩
theorem rule_6d6745983cbc_13 (e : Evidence) :
    review check_6d6745983cbc_13 e = .met ↔ fulfilled check_6d6745983cbc_13 e :=
  met_iff check_6d6745983cbc_13 e
example : tests check_6d6745983cbc_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第六条（节选）　人力资源和社会保障行政部门在劳动保障监察工作中应当听取工会组织的意见和建议。
听取职责核对
-/
def check_87247e0a3ac6_6 : Rule := ⟨"人力资源和社会保障行政部门在劳动保障监察工作中", .procedure, "听取", "工会组织的意见和建议"⟩
theorem rule_87247e0a3ac6_6 (e : Evidence) :
    review check_87247e0a3ac6_6 e = .met ↔ fulfilled check_87247e0a3ac6_6 e :=
  met_iff check_87247e0a3ac6_6 e
example : tests check_87247e0a3ac6_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第五条（节选）　县级以上人民政府及其文物、城乡规划等主管部门，应当加强对历史文化建筑保护的宣传教育，
加强工作力度核对
-/
def check_6a7768162515_5 : Rule := ⟨"县级以上人民政府及其文物、城乡规划等主管部门，", .strengthen, "加强", "对历史文化建筑保护的宣传教育"⟩
theorem rule_6a7768162515_5 (e : Evidence) :
    review check_6a7768162515_5 e = .met ↔ fulfilled check_6a7768162515_5 e :=
  met_iff check_6a7768162515_5 e
example : tests check_6a7768162515_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第十五条（节选）　新区管委会应当统筹规划和管控产业布局，
统筹职责核对
-/
def check_f25e31399f35_15 : Rule := ⟨"新区管委会", .coordination, "统筹", "规划和管控产业布局"⟩
theorem rule_f25e31399f35_15 (e : Evidence) :
    review check_f25e31399f35_15 e = .met ↔ fulfilled check_f25e31399f35_15 e :=
  met_iff check_f25e31399f35_15 e
example : tests check_f25e31399f35_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第十六条（节选）　新区管委会应当加强特色国际文化旅游聚集区建设。
加强工作力度核对
-/
def check_f25e31399f35_16 : Rule := ⟨"新区管委会", .strengthen, "加强", "特色国际文化旅游聚集区建设"⟩
theorem rule_f25e31399f35_16 (e : Evidence) :
    review check_f25e31399f35_16 e = .met ↔ fulfilled check_f25e31399f35_16 e :=
  met_iff check_f25e31399f35_16 e
example : tests check_f25e31399f35_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第三十条（节选）　新区管委会应当支持各类所有制企业从事服务外包业务，
支持职责核对
-/
def check_f25e31399f35_30 : Rule := ⟨"新区管委会", .assistance, "支持", "各类所有制企业从事服务外包业务"⟩
theorem rule_f25e31399f35_30 (e : Evidence) :
    review check_f25e31399f35_30 e = .met ↔ fulfilled check_f25e31399f35_30 e :=
  met_iff check_f25e31399f35_30 e
example : tests check_f25e31399f35_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第十四条（节选）　城市、县城乡规划主管部门应当会同有关部门依据城市总体规划、县人民政府所在地镇总体规划，
会同职责核对
-/
def check_2f5df1a2147b_14 : Rule := ⟨"城市、县城乡规划主管部门", .coordination, "会同有关部门", "依据城市总体规划、县人民政府所在地镇总体规划"⟩
theorem rule_2f5df1a2147b_14 (e : Evidence) :
    review check_2f5df1a2147b_14 e = .met ↔ fulfilled check_2f5df1a2147b_14 e :=
  met_iff check_2f5df1a2147b_14 e
example : tests check_2f5df1a2147b_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第六条（节选）　各级人民代表大会及其常务委员会、人民政府制定有关法规、规章和公共政策，对于涉及妇女的政治权利、生命健康、劳动就业、文化教育、利益分配、婚姻家庭等重大问题，应当听取妇女联合会的意见。
听取职责核对
-/
def check_2e9ac0e0265f_6 : Rule := ⟨"各级人民代表大会及其常务委员会、人民政府制定有关法规、规章和公共政策，对于涉及妇女的政治权利、生命健康、劳动就业、文化教育、利益分配、婚姻家庭等重大问题，", .procedure, "听取", "妇女联合会的意见"⟩
theorem rule_2e9ac0e0265f_6 (e : Evidence) :
    review check_2e9ac0e0265f_6 e = .met ↔ fulfilled check_2e9ac0e0265f_6 e :=
  met_iff check_2e9ac0e0265f_6 e
example : tests check_2e9ac0e0265f_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二十条（节选）　县级以上人民政府水行政主管部门，应当加强水政监察，
加强工作力度核对
-/
def check_d2e42380659c_20 : Rule := ⟨"县级以上人民政府水行政主管部门，", .strengthen, "加强", "水政监察"⟩
theorem rule_d2e42380659c_20 (e : Evidence) :
    review check_d2e42380659c_20 e = .met ↔ fulfilled check_d2e42380659c_20 e :=
  met_iff check_d2e42380659c_20 e
example : tests check_d2e42380659c_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二十七条（节选）　山洪、泥石流易发地区的市、县人民政府，应当组织有关部门对山体滑坡、崩塌和泥石流隐患进行全面调查，
组织职责核对
-/
def check_d2e42380659c_27 : Rule := ⟨"山洪、泥石流易发地区的市、县人民政府，", .coordination, "组织", "有关部门对山体滑坡、崩塌和泥石流隐患进行全面调查"⟩
theorem rule_d2e42380659c_27 (e : Evidence) :
    review check_d2e42380659c_27 e = .met ↔ fulfilled check_d2e42380659c_27 e :=
  met_iff check_d2e42380659c_27 e
example : tests check_d2e42380659c_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第四条（节选）　工会应当加强对职工的思想政治引领，
加强工作力度核对
-/
def check_d15cef4cd80c_4 : Rule := ⟨"工会", .strengthen, "加强", "对职工的思想政治引领"⟩
theorem rule_d15cef4cd80c_4 (e : Evidence) :
    review check_d15cef4cd80c_4 e = .met ↔ fulfilled check_d15cef4cd80c_4 e :=
  met_iff check_d15cef4cd80c_4 e
example : tests check_d15cef4cd80c_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第二十一条（节选）　工会应当推动构建生育友好型就业环境，
推动职责核对
-/
def check_d15cef4cd80c_21 : Rule := ⟨"工会", .promotion, "推动", "构建生育友好型就业环境"⟩
theorem rule_d15cef4cd80c_21 (e : Evidence) :
    review check_d15cef4cd80c_21 e = .met ↔ fulfilled check_d15cef4cd80c_21 e :=
  met_iff check_d15cef4cd80c_21 e
example : tests check_d15cef4cd80c_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第十条（节选）　各类园区应当加强基础设施和配套服务设施建设，
加强工作力度核对
-/
def check_bd7007b3b854_10 : Rule := ⟨"各类园区", .strengthen, "加强", "基础设施和配套服务设施建设"⟩
theorem rule_bd7007b3b854_10 (e : Evidence) :
    review check_bd7007b3b854_10 e = .met ↔ fulfilled check_bd7007b3b854_10 e :=
  met_iff check_bd7007b3b854_10 e
example : tests check_bd7007b3b854_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第十四条（节选）　省、设区的市级人民政府应当强化数据基础设施建设，
加强工作力度核对
-/
def check_40d861e5aaf1_14 : Rule := ⟨"省、设区的市级人民政府", .strengthen, "强化", "数据基础设施建设"⟩
theorem rule_40d861e5aaf1_14 (e : Evidence) :
    review check_40d861e5aaf1_14 e = .met ↔ fulfilled check_40d861e5aaf1_14 e :=
  met_iff check_40d861e5aaf1_14 e
example : tests check_40d861e5aaf1_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第四十二条（节选）　县级以上人民政府及有关部门应当支持农产品特色产区与电子商务平台合作，
支持职责核对
-/
def check_40d861e5aaf1_42 : Rule := ⟨"县级以上人民政府及有关部门", .assistance, "支持", "农产品特色产区与电子商务平台合作"⟩
theorem rule_40d861e5aaf1_42 (e : Evidence) :
    review check_40d861e5aaf1_42 e = .met ↔ fulfilled check_40d861e5aaf1_42 e :=
  met_iff check_40d861e5aaf1_42 e
example : tests check_40d861e5aaf1_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第六十六条（节选）　县级以上人民政府及有关部门应当推进数字乡村建设，
推进职责核对
-/
def check_40d861e5aaf1_66 : Rule := ⟨"县级以上人民政府及有关部门", .promotion, "推进", "数字乡村建设"⟩
theorem rule_40d861e5aaf1_66 (e : Evidence) :
    review check_40d861e5aaf1_66 e = .met ↔ fulfilled check_40d861e5aaf1_66 e :=
  met_iff check_40d861e5aaf1_66 e
example : tests check_40d861e5aaf1_66 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第四条（节选）　县级以上人民政府以及宣传、史志、教育、科学技术、文化和旅游、新闻出版、广播电视等有关部门，应当加强档案宣传教育工作，
加强工作力度核对
-/
def check_ed81c7c294a7_4 : Rule := ⟨"县级以上人民政府以及宣传、史志、教育、科学技术、文化和旅游、新闻出版、广播电视等有关部门，", .strengthen, "加强", "档案宣传教育工作"⟩
theorem rule_ed81c7c294a7_4 (e : Evidence) :
    review check_ed81c7c294a7_4 e = .met ↔ fulfilled check_ed81c7c294a7_4 e :=
  met_iff check_ed81c7c294a7_4 e
example : tests check_ed81c7c294a7_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第二十九条（节选）　县级以上档案主管部门应当加强对档案开放审核工作的统筹协调。
加强工作力度核对
-/
def check_ed81c7c294a7_29 : Rule := ⟨"县级以上档案主管部门", .strengthen, "加强", "对档案开放审核工作的统筹协调"⟩
theorem rule_ed81c7c294a7_29 (e : Evidence) :
    review check_ed81c7c294a7_29 e = .met ↔ fulfilled check_ed81c7c294a7_29 e :=
  met_iff check_ed81c7c294a7_29 e
example : tests check_ed81c7c294a7_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第三十六条（节选）　县级以上国家档案馆应当加强馆藏档案的开发利用，
加强工作力度核对
-/
def check_ed81c7c294a7_36 : Rule := ⟨"县级以上国家档案馆", .strengthen, "加强", "馆藏档案的开发利用"⟩
theorem rule_ed81c7c294a7_36 (e : Evidence) :
    review check_ed81c7c294a7_36 e = .met ↔ fulfilled check_ed81c7c294a7_36 e :=
  met_iff check_ed81c7c294a7_36 e
example : tests check_ed81c7c294a7_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第九条（节选）　新闻媒体应当加强对救助残疾人和发展残疾人事业的宣传工作，
加强工作力度核对
-/
def check_0c10d98d54c1_9 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对救助残疾人和发展残疾人事业的宣传工作"⟩
theorem rule_0c10d98d54c1_9 (e : Evidence) :
    review check_0c10d98d54c1_9 e = .met ↔ fulfilled check_0c10d98d54c1_9 e :=
  met_iff check_0c10d98d54c1_9 e
example : tests check_0c10d98d54c1_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第十六条（节选）　制定招商引资政策，应当统筹兼顾吸引外来资本以及激发本地资本扩大投资，
统筹职责核对
-/
def check_ed5cd00fb3b2_16 : Rule := ⟨"制定招商引资政策，", .coordination, "统筹", "兼顾吸引外来资本以及激发本地资本扩大投资"⟩
theorem rule_ed5cd00fb3b2_16 (e : Evidence) :
    review check_ed5cd00fb3b2_16 e = .met ↔ fulfilled check_ed5cd00fb3b2_16 e :=
  met_iff check_ed5cd00fb3b2_16 e
example : tests check_ed5cd00fb3b2_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第二十三条（节选）　遇险船舶、浮动设施、民用航空器上的人员及其所有人、经营人应当配合水上搜寻救助行动。
配合职责核对
-/
def check_918676760e8d_23 : Rule := ⟨"遇险船舶、浮动设施、民用航空器上的人员及其所有人、经营人", .assistance, "配合", "水上搜寻救助行动"⟩
theorem rule_918676760e8d_23 (e : Evidence) :
    review check_918676760e8d_23 e = .met ↔ fulfilled check_918676760e8d_23 e :=
  met_iff check_918676760e8d_23 e
example : tests check_918676760e8d_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第三十三条（节选）　承担水上搜寻救助和险情值守的单位应当加强对有关人员水上搜寻救助知识和技能的培训。
加强工作力度核对
-/
def check_918676760e8d_33 : Rule := ⟨"承担水上搜寻救助和险情值守的单位", .strengthen, "加强", "对有关人员水上搜寻救助知识和技能的培训"⟩
theorem rule_918676760e8d_33 (e : Evidence) :
    review check_918676760e8d_33 e = .met ↔ fulfilled check_918676760e8d_33 e :=
  met_iff check_918676760e8d_33 e
example : tests check_918676760e8d_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第五十七条（节选）　人民法院应当支持消费者协会发挥消费纠纷调解的职能。
支持职责核对
-/
def check_5f56872ff003_57 : Rule := ⟨"人民法院", .assistance, "支持", "消费者协会发挥消费纠纷调解的职能"⟩
theorem rule_5f56872ff003_57 (e : Evidence) :
    review check_5f56872ff003_57 e = .met ↔ fulfilled check_5f56872ff003_57 e :=
  met_iff check_5f56872ff003_57 e
example : tests check_5f56872ff003_57 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第十一条（节选）　城市、城镇应当加强卫生基础设施建设，
加强工作力度核对
-/
def check_7ef417de5629_11 : Rule := ⟨"城市、城镇", .strengthen, "加强", "卫生基础设施建设"⟩
theorem rule_7ef417de5629_11 (e : Evidence) :
    review check_7ef417de5629_11 e = .met ↔ fulfilled check_7ef417de5629_11 e :=
  met_iff check_7ef417de5629_11 e
example : tests check_7ef417de5629_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第二十六条（节选）　物业服务企业、业主委员会、小区业主应当配合电信设施建设，
配合职责核对
-/
def check_dd381af9db56_26 : Rule := ⟨"物业服务企业、业主委员会、小区业主", .assistance, "配合", "电信设施建设"⟩
theorem rule_dd381af9db56_26 (e : Evidence) :
    review check_dd381af9db56_26 e = .met ↔ fulfilled check_dd381af9db56_26 e :=
  met_iff check_dd381af9db56_26 e
example : tests check_dd381af9db56_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第七条（节选）　电力发展规划的制定和修改，应当征求有关电力企业、部门和专家的意见。
征求职责核对
-/
def check_6609f2a8cf6b_7 : Rule := ⟨"电力发展规划的制定和修改，", .procedure, "征求", "有关电力企业、部门和专家的意见"⟩
theorem rule_6609f2a8cf6b_7 (e : Evidence) :
    review check_6609f2a8cf6b_7 e = .met ↔ fulfilled check_6609f2a8cf6b_7 e :=
  met_iff check_6609f2a8cf6b_7 e
example : tests check_6609f2a8cf6b_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第六十四条（节选）　县级以上人民政府应当鼓励、支持企业、科研单位、大专院校和个人开展节能产品开发、节能技术成果推广、节能科学技术研究、节能信息和技术交流；
鼓励支持职责核对
-/
def check_bfb2189f743e_64 : Rule := ⟨"县级以上人民政府", .combined, "鼓励、支持", "企业、科研单位、大专院校和个人开展节能产品开发、节能技术成果推广、节能科学技术研究、节能信息和技术交流"⟩
theorem rule_bfb2189f743e_64 (e : Evidence) :
    review check_bfb2189f743e_64 e = .met ↔ fulfilled check_bfb2189f743e_64 e :=
  met_iff check_bfb2189f743e_64 e
example : tests check_bfb2189f743e_64 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第六条（节选）　制定地方性法规确需设定行政许可的，制定省人民政府规章确需设定临时性的行政许可的，应当听取公众意见，
听取职责核对
-/
def check_5c0b07f7e66c_6 : Rule := ⟨"制定地方性法规确需设定行政许可的，制定省人民政府规章确需设定临时性的行政许可的，", .procedure, "听取", "公众意见"⟩
theorem rule_5c0b07f7e66c_6 (e : Evidence) :
    review check_5c0b07f7e66c_6 e = .met ↔ fulfilled check_5c0b07f7e66c_6 e :=
  met_iff check_5c0b07f7e66c_6 e
example : tests check_5c0b07f7e66c_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第二十七条（节选）　省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门应当统筹边境地区贸易、投资、通道和平台建设，
统筹职责核对
-/
def check_745591c921d2_27 : Rule := ⟨"省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门", .coordination, "统筹", "边境地区贸易、投资、通道和平台建设"⟩
theorem rule_745591c921d2_27 (e : Evidence) :
    review check_745591c921d2_27 e = .met ↔ fulfilled check_745591c921d2_27 e :=
  met_iff check_745591c921d2_27 e
example : tests check_745591c921d2_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第十四条（节选）　机场、火车站、道路旅客运输站（场）、客运码头的经营者应当会同道路运输管理机构合理规划、建设公交站点，
会同职责核对
-/
def check_12453068b92d_14 : Rule := ⟨"机场、火车站、道路旅客运输站（场）、客运码头的经营者", .coordination, "会同", "道路运输管理机构合理规划、建设公交站点"⟩
theorem rule_12453068b92d_14 (e : Evidence) :
    review check_12453068b92d_14 e = .met ↔ fulfilled check_12453068b92d_14 e :=
  met_iff check_12453068b92d_14 e
example : tests check_12453068b92d_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第十九条（节选）　县级以上人民代表大会举行会议，预算审查监督工作机构应当组织本级人民政府财政等部门为人大代表解读预算草案。
组织职责核对
-/
def check_8cc466d56f62_19 : Rule := ⟨"县级以上人民代表大会举行会议，预算审查监督工作机构", .coordination, "组织", "本级人民政府财政等部门为人大代表解读预算草案"⟩
theorem rule_8cc466d56f62_19 (e : Evidence) :
    review check_8cc466d56f62_19 e = .met ↔ fulfilled check_8cc466d56f62_19 e :=
  met_iff check_8cc466d56f62_19 e
example : tests check_8cc466d56f62_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第十八条（节选）　县级以上人民政府自然资源、农业农村、水行政、生态环境、林业和草原等主管部门，应当加强黑土地保护利用工作的信息共享。
加强工作力度核对
-/
def check_66727f392d76_18 : Rule := ⟨"县级以上人民政府自然资源、农业农村、水行政、生态环境、林业和草原等主管部门，", .strengthen, "加强", "黑土地保护利用工作的信息共享"⟩
theorem rule_66727f392d76_18 (e : Evidence) :
    review check_66727f392d76_18 e = .met ↔ fulfilled check_66727f392d76_18 e :=
  met_iff check_66727f392d76_18 e
example : tests check_66727f392d76_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

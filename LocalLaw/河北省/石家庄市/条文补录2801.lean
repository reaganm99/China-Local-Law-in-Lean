import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当支持央企以及拥有领先核心技术的企业与本市企业采取多种方式进行合作发展。
支持职责核对
-/
def check_cc0a9c3d7703_43 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "央企以及拥有领先核心技术的企业与本市企业采取多种方式进行合作发展"⟩
theorem rule_cc0a9c3d7703_43 (e : Evidence) :
    review check_cc0a9c3d7703_43 e = .met ↔ fulfilled check_cc0a9c3d7703_43 e :=
  met_iff check_cc0a9c3d7703_43 e
example : tests check_cc0a9c3d7703_43 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当加大对本地亟需产业的招商力度，
加强工作力度核对
-/
def check_cc0a9c3d7703_44 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "对本地亟需产业的招商力度"⟩
theorem rule_cc0a9c3d7703_44 (e : Evidence) :
    review check_cc0a9c3d7703_44 e = .met ↔ fulfilled check_cc0a9c3d7703_44 e :=
  met_iff check_cc0a9c3d7703_44 e
example : tests check_cc0a9c3d7703_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第三十条（节选）　植物园应当加强植物科学研究，
加强工作力度核对
-/
def check_89b2e074d9b3_30 : Rule := ⟨"植物园", .strengthen, "加强", "植物科学研究"⟩
theorem rule_89b2e074d9b3_30 (e : Evidence) :
    review check_89b2e074d9b3_30 e = .met ↔ fulfilled check_89b2e074d9b3_30 e :=
  met_iff check_89b2e074d9b3_30 e
example : tests check_89b2e074d9b3_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第十五条（节选）　居民委员会、村民委员会应当协助有关部门做好养犬管理和犬只免疫工作，
协助职责核对
-/
def check_f99258281e6d_15 : Rule := ⟨"居民委员会、村民委员会", .assistance, "协助", "有关部门做好养犬管理和犬只免疫工作"⟩
theorem rule_f99258281e6d_15 (e : Evidence) :
    review check_f99258281e6d_15 e = .met ↔ fulfilled check_f99258281e6d_15 e :=
  met_iff check_f99258281e6d_15 e
example : tests check_f99258281e6d_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第三十一条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_9c707c404940_31 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_9c707c404940_31 (e : Evidence) :
    review check_9c707c404940_31 e = .met ↔ fulfilled check_9c707c404940_31 e :=
  met_iff check_9c707c404940_31 e
example : tests check_9c707c404940_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第四十二条（节选）　常务委员会会议审议法规案时，应当邀请有关市人大代表列席会议，
邀请职责核对
-/
def check_9c707c404940_42 : Rule := ⟨"常务委员会会议审议法规案时，", .procedure, "邀请", "有关市人大代表列席会议"⟩
theorem rule_9c707c404940_42 (e : Evidence) :
    review check_9c707c404940_42 e = .met ↔ fulfilled check_9c707c404940_42 e :=
  met_iff check_9c707c404940_42 e
example : tests check_9c707c404940_42 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第十九条（节选）　总体规划、控制性详细规划的组织编制机关应当组织有关部门和专家对规划的实施情况定期进行评估。
组织职责核对
-/
def check_c9f8eb2faa87_19 : Rule := ⟨"总体规划、控制性详细规划的组织编制机关", .coordination, "组织", "有关部门和专家对规划的实施情况定期进行评估"⟩
theorem rule_c9f8eb2faa87_19 (e : Evidence) :
    review check_c9f8eb2faa87_19 e = .met ↔ fulfilled check_c9f8eb2faa87_19 e :=
  met_iff check_c9f8eb2faa87_19 e
example : tests check_c9f8eb2faa87_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第九条（节选）　人民政府应当鼓励节约和保护水资源，
鼓励职责核对
-/
def check_6b8c23510926_9 : Rule := ⟨"人民政府", .promotion, "鼓励", "节约和保护水资源"⟩
theorem rule_6b8c23510926_9 (e : Evidence) :
    review check_6b8c23510926_9 e = .met ↔ fulfilled check_6b8c23510926_9 e :=
  met_iff check_6b8c23510926_9 e
example : tests check_6b8c23510926_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强城市市容和环境卫生法律法规和科学知识的宣传教育，
加强工作力度核对
-/
def check_8483990dde02_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "城市市容和环境卫生法律法规和科学知识的宣传教育"⟩
theorem rule_8483990dde02_6 (e : Evidence) :
    review check_8483990dde02_6 e = .met ↔ fulfilled check_8483990dde02_6 e :=
  met_iff check_8483990dde02_6 e
example : tests check_8483990dde02_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第三十二条（节选）　城市管理部门发现架空管线出现折断、垂落、松动、倒塌、倾斜等情况后，应当督促架空管线管理人及时抢修，
督促职责核对
-/
def check_8483990dde02_32 : Rule := ⟨"城市管理部门发现架空管线出现折断、垂落、松动、倒塌、倾斜等情况后，", .procedure, "督促", "架空管线管理人及时抢修"⟩
theorem rule_8483990dde02_32 (e : Evidence) :
    review check_8483990dde02_32 e = .met ↔ fulfilled check_8483990dde02_32 e :=
  met_iff check_8483990dde02_32 e
example : tests check_8483990dde02_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第二十三条（节选）　更新项目实施中，应当加强对历史文化名城、历史文化街区、历史建筑等的保护和活化利用，
加强工作力度核对
-/
def check_f15c3b689913_23 : Rule := ⟨"更新项目实施中，", .strengthen, "加强", "对历史文化名城、历史文化街区、历史建筑等的保护和活化利用"⟩
theorem rule_f15c3b689913_23 (e : Evidence) :
    review check_f15c3b689913_23 e = .met ↔ fulfilled check_f15c3b689913_23 e :=
  met_iff check_f15c3b689913_23 e
example : tests check_f15c3b689913_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第十六条（节选）　自然资源和规划、住房和城乡建设、园林绿化等行政主管部门应当加强日常巡查，
加强工作力度核对
-/
def check_9a37abb5fb9a_16 : Rule := ⟨"自然资源和规划、住房和城乡建设、园林绿化等行政主管部门", .strengthen, "加强", "日常巡查"⟩
theorem rule_9a37abb5fb9a_16 (e : Evidence) :
    review check_9a37abb5fb9a_16 e = .met ↔ fulfilled check_9a37abb5fb9a_16 e :=
  met_iff check_9a37abb5fb9a_16 e
example : tests check_9a37abb5fb9a_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第十八条（节选）　县级以上人民政府制定国民经济和社会发展计划，对涉及职工利益的重大问题，应当听取同级工会意见。
听取职责核对
-/
def check_43637c5b48e4_18 : Rule := ⟨"县级以上人民政府制定国民经济和社会发展计划，对涉及职工利益的重大问题，", .procedure, "听取", "同级工会意见"⟩
theorem rule_43637c5b48e4_18 (e : Evidence) :
    review check_43637c5b48e4_18 e = .met ↔ fulfilled check_43637c5b48e4_18 e :=
  met_iff check_43637c5b48e4_18 e
example : tests check_43637c5b48e4_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第二十条（节选）　工会应当参加职工因工伤亡事故和其他严重危害职工安全健康问题的调查，
参加职责核对
-/
def check_43637c5b48e4_20 : Rule := ⟨"工会", .procedure, "参加", "职工因工伤亡事故和其他严重危害职工安全健康问题的调查"⟩
theorem rule_43637c5b48e4_20 (e : Evidence) :
    review check_43637c5b48e4_20 e = .met ↔ fulfilled check_43637c5b48e4_20 e :=
  met_iff check_43637c5b48e4_20 e
example : tests check_43637c5b48e4_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第三十条（节选）　机关工会应当协助机关加强民主制度建设，
协助职责核对
-/
def check_43637c5b48e4_30 : Rule := ⟨"机关工会", .assistance, "协助", "机关加强民主制度建设"⟩
theorem rule_43637c5b48e4_30 (e : Evidence) :
    review check_43637c5b48e4_30 e = .met ↔ fulfilled check_43637c5b48e4_30 e :=
  met_iff check_43637c5b48e4_30 e
example : tests check_43637c5b48e4_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第十条（节选）　市人民政府发展改革、科学技术、工业和信息化、数据资源管理等部门应当统筹推进人工智能、区块链、大数据、云计算、空天信息、卫星互联网等新技术基础设施建设。
统筹推进职责核对
-/
def check_fc1a52ed38b8_10 : Rule := ⟨"市人民政府发展改革、科学技术、工业和信息化、数据资源管理等部门", .combined, "统筹推进", "人工智能、区块链、大数据、云计算、空天信息、卫星互联网等新技术基础设施建设"⟩
theorem rule_fc1a52ed38b8_10 (e : Evidence) :
    review check_fc1a52ed38b8_10 e = .met ↔ fulfilled check_fc1a52ed38b8_10 e :=
  met_iff check_fc1a52ed38b8_10 e
example : tests check_fc1a52ed38b8_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第十八条（节选）　市、县（市、区）人民政府工业和信息化、发展改革、文化广电旅游、自然资源和规划、科学技术等部门应当推动软件与信息服务业创新发展，
推动职责核对
-/
def check_fc1a52ed38b8_18 : Rule := ⟨"市、县（市、区）人民政府工业和信息化、发展改革、文化广电旅游、自然资源和规划、科学技术等部门", .promotion, "推动", "软件与信息服务业创新发展"⟩
theorem rule_fc1a52ed38b8_18 (e : Evidence) :
    review check_fc1a52ed38b8_18 e = .met ↔ fulfilled check_fc1a52ed38b8_18 e :=
  met_iff check_fc1a52ed38b8_18 e
example : tests check_fc1a52ed38b8_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第二十四条（节选）　市、县（市、区）人民政府农业农村等部门应当推动物联网、数据挖掘、遥感监测、区块链、云计算、人工智能等技术及相关装备的应用，
推动职责核对
-/
def check_fc1a52ed38b8_24 : Rule := ⟨"市、县（市、区）人民政府农业农村等部门", .promotion, "推动", "物联网、数据挖掘、遥感监测、区块链、云计算、人工智能等技术及相关装备的应用"⟩
theorem rule_fc1a52ed38b8_24 (e : Evidence) :
    review check_fc1a52ed38b8_24 e = .met ↔ fulfilled check_fc1a52ed38b8_24 e :=
  met_iff check_fc1a52ed38b8_24 e
example : tests check_fc1a52ed38b8_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第三十条（节选）　市、县（市、区）人民政府地方金融监管等部门和所在地国家金融管理部门派出机构应当推动数字金融体系建设，
推动职责核对
-/
def check_fc1a52ed38b8_30 : Rule := ⟨"市、县（市、区）人民政府地方金融监管等部门和所在地国家金融管理部门派出机构", .promotion, "推动", "数字金融体系建设"⟩
theorem rule_fc1a52ed38b8_30 (e : Evidence) :
    review check_fc1a52ed38b8_30 e = .met ↔ fulfilled check_fc1a52ed38b8_30 e :=
  met_iff check_fc1a52ed38b8_30 e
example : tests check_fc1a52ed38b8_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第三十四条（节选）　市、县（市、区）人民政府教育部门应当推动发展智慧教育。
推动职责核对
-/
def check_fc1a52ed38b8_34 : Rule := ⟨"市、县（市、区）人民政府教育部门", .promotion, "推动", "发展智慧教育"⟩
theorem rule_fc1a52ed38b8_34 (e : Evidence) :
    review check_fc1a52ed38b8_34 e = .met ↔ fulfilled check_fc1a52ed38b8_34 e :=
  met_iff check_fc1a52ed38b8_34 e
example : tests check_fc1a52ed38b8_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第四十一条（节选）　市、县（市、区）人民政府生态环境部门应当会同有关部门推动建立市县乡一体化、智能化、精细化生态环境保护体系，
会同职责核对
-/
def check_fc1a52ed38b8_41 : Rule := ⟨"市、县（市、区）人民政府生态环境部门", .coordination, "会同有关部门", "推动建立市县乡一体化、智能化、精细化生态环境保护体系"⟩
theorem rule_fc1a52ed38b8_41 (e : Evidence) :
    review check_fc1a52ed38b8_41 e = .met ↔ fulfilled check_fc1a52ed38b8_41 e :=
  met_iff check_fc1a52ed38b8_41 e
example : tests check_fc1a52ed38b8_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第五十一条（节选）　市、县（市、区）人民政府科学技术部门应当加大数字经济领域科技创新资金支持力度，
加强工作力度核对
-/
def check_fc1a52ed38b8_51 : Rule := ⟨"市、县（市、区）人民政府科学技术部门", .strengthen, "加大", "数字经济领域科技创新资金支持力度"⟩
theorem rule_fc1a52ed38b8_51 (e : Evidence) :
    review check_fc1a52ed38b8_51 e = .met ↔ fulfilled check_fc1a52ed38b8_51 e :=
  met_iff check_fc1a52ed38b8_51 e
example : tests check_fc1a52ed38b8_51 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第三十六条（节选）　应当加强红色文化遗产及纪念性设施的保护，
加强工作力度核对
-/
def check_705e708effef_36 : Rule := ⟨"", .strengthen, "加强", "红色文化遗产及纪念性设施的保护"⟩
theorem rule_705e708effef_36 (e : Evidence) :
    review check_705e708effef_36 e = .met ↔ fulfilled check_705e708effef_36 e :=
  met_iff check_705e708effef_36 e
example : tests check_705e708effef_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第八条（节选）　各级人民政府及有关部门、新闻媒体应当加强河道保护的宣传教育，
加强工作力度核对
-/
def check_9f9076951686_8 : Rule := ⟨"各级人民政府及有关部门、新闻媒体", .strengthen, "加强", "河道保护的宣传教育"⟩
theorem rule_9f9076951686_8 (e : Evidence) :
    review check_9f9076951686_8 e = .met ↔ fulfilled check_9f9076951686_8 e :=
  met_iff check_9f9076951686_8 e
example : tests check_9f9076951686_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第九条（节选）　县级以上人民政府及其有关部门，乡镇人民政府、街道办事处，村民委员会、居民委员会（社区）应当加强生活垃圾分类的宣传教育，
加强工作力度核对
-/
def check_675c1008128c_9 : Rule := ⟨"县级以上人民政府及其有关部门，乡镇人民政府、街道办事处，村民委员会、居民委员会（社区）", .strengthen, "加强", "生活垃圾分类的宣传教育"⟩
theorem rule_675c1008128c_9 (e : Evidence) :
    review check_675c1008128c_9 e = .met ↔ fulfilled check_675c1008128c_9 e :=
  met_iff check_675c1008128c_9 e
example : tests check_675c1008128c_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第五条（节选）　窨井盖行业主管部门和机构、维护管理责任主体应当加强窨井盖安全和应急防灾知识宣传教育，
加强工作力度核对
-/
def check_3ebe4c897f91_5 : Rule := ⟨"窨井盖行业主管部门和机构、维护管理责任主体", .strengthen, "加强", "窨井盖安全和应急防灾知识宣传教育"⟩
theorem rule_3ebe4c897f91_5 (e : Evidence) :
    review check_3ebe4c897f91_5 e = .met ↔ fulfilled check_3ebe4c897f91_5 e :=
  met_iff check_3ebe4c897f91_5 e
example : tests check_3ebe4c897f91_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第十四条（节选）　畜禽定点屠宰厂（点）应当加强屠宰场所环境保护和卫生管理。
加强工作力度核对
-/
def check_05399d7e0318_14 : Rule := ⟨"畜禽定点屠宰厂（点）", .strengthen, "加强", "屠宰场所环境保护和卫生管理"⟩
theorem rule_05399d7e0318_14 (e : Evidence) :
    review check_05399d7e0318_14 e = .met ↔ fulfilled check_05399d7e0318_14 e :=
  met_iff check_05399d7e0318_14 e
example : tests check_05399d7e0318_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第十条（节选）　平山县人民政府、西柏坡纪念馆应当加强对西柏坡红色旅游资源的调查登记，
加强工作力度核对
-/
def check_529e4f948d9e_10 : Rule := ⟨"平山县人民政府、西柏坡纪念馆", .strengthen, "加强", "对西柏坡红色旅游资源的调查登记"⟩
theorem rule_529e4f948d9e_10 (e : Evidence) :
    review check_529e4f948d9e_10 e = .met ↔ fulfilled check_529e4f948d9e_10 e :=
  met_iff check_529e4f948d9e_10 e
example : tests check_529e4f948d9e_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第四条（节选）　高新区应当推动园区现代化建设，
推动职责核对
-/
def check_cddf7c614ada_4 : Rule := ⟨"高新区", .promotion, "推动", "园区现代化建设"⟩
theorem rule_cddf7c614ada_4 (e : Evidence) :
    review check_cddf7c614ada_4 e = .met ↔ fulfilled check_cddf7c614ada_4 e :=
  met_iff check_cddf7c614ada_4 e
example : tests check_cddf7c614ada_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

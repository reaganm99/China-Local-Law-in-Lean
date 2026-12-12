import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
-/
/- 原文节选　第七条　市人民政府应当落实四川省国土空间生态修复规划以及相关规划要求，编制实施本行政区域国土空间生态环境修复规划，持续推动实施岸线林打造、森林植被修复和湿地保护等项目，建设以嘉陵江绿色生态走廊为骨架的绿色生态廊道体系，提高生态系统完整性和连通性。 -/
def norm_ca9bca9bef45_7 : Norm := ⟨"市人民政府", "落实四川省国土空间生态修复规划以及相关规划要求，编制实施本行政区域国土空间生态环境修复规划，持续推动实施岸线林打造、森林植被修复和湿地保护等项目，建设以嘉陵江绿色生态走廊为骨架的绿色生态廊道体系，提高生态系统完整性和连通性", .require⟩
theorem cases_ca9bca9bef45_7 : Cases norm_ca9bca9bef45_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　水行政主管部门应当建立采砂信息化监管系统，会同自然资源和规划、生态环境、交通运输等主管部门对河道砂石开采、堆放、加工、装载实施全过程监管。 -/
def norm_ca9bca9bef45_14 : Norm := ⟨"水行政主管部门", "建立采砂信息化监管系统，会同自然资源和规划、生态环境、交通运输等主管部门对河道砂石开采、堆放、加工、装载实施全过程监管", .require⟩
theorem cases_ca9bca9bef45_14 : Cases norm_ca9bca9bef45_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生态环境主管部门应当对嘉陵江流域入河排污口开展溯源排查，建立排污口管理台账，明确入河排污口责任主体，加大日常巡查和随机检测，并依法公开相关信息。 -/
def norm_ca9bca9bef45_15 : Norm := ⟨"生态环境主管部门", "对嘉陵江流域入河排污口开展溯源排查，建立排污口管理台账，明确入河排污口责任主体，加大日常巡查和随机检测，并依法公开相关信息", .require⟩
theorem cases_ca9bca9bef45_15 : Cases norm_ca9bca9bef45_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城镇排水主管部门应当加强对污水处理厂污泥产生、贮存、运输、处置的监督管理。 -/
def norm_ca9bca9bef45_19 : Norm := ⟨"城镇排水主管部门", "加强对污水处理厂污泥产生、贮存、运输、处置的监督管理", .require⟩
theorem cases_ca9bca9bef45_19 : Cases norm_ca9bca9bef45_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　新建住宅建设单位应当确保项目用地红线内雨污分流，依照建设技术规范标准将阳台、露台排水管道接入污水管网。 -/
def norm_ca9bca9bef45_20 : Norm := ⟨"新建住宅建设单位", "确保项目用地红线内雨污分流，依照建设技术规范标准将阳台、露台排水管道接入污水管网", .require⟩
theorem cases_ca9bca9bef45_20 : Cases norm_ca9bca9bef45_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　园区管理单位应当加强对入园企业的环保监督管理，健全园区环境应急体系，强化园区循环化改造，推动企业循环生产，推进工业余热余压、废弃物资源化综合利用，促进园区绿色低碳数字化转型。 -/
def norm_ca9bca9bef45_26 : Norm := ⟨"园区管理单位", "加强对入园企业的环保监督管理，健全园区环境应急体系，强化园区循环化改造，推动企业循环生产，推进工业余热余压、废弃物资源化综合利用，促进园区绿色低碳数字化转型", .require⟩
theorem cases_ca9bca9bef45_26 : Cases norm_ca9bca9bef45_26 .aligned .opposed := obligation _ _

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
-/
/- 原文节选　第十一条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织和协调，发挥在确定立法项目、组织法规起草、重大问题协调、草案审议等方面的主导作用。 -/
def norm_d463517bf8b4_11 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织和协调，发挥在确定立法项目、组织法规起草、重大问题协调、草案审议等方面的主导作用", .require⟩
theorem cases_d463517bf8b4_11 : Cases norm_d463517bf8b4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民代表大会常务委员会应当通过编制、实施立法规划和年度立法计划等形式，加强对立法工作的统筹安排。 -/
def norm_d463517bf8b4_13 : Norm := ⟨"市人民代表大会常务委员会", "通过编制、实施立法规划和年度立法计划等形式，加强对立法工作的统筹安排", .require⟩
theorem cases_d463517bf8b4_13 : Cases norm_d463517bf8b4_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民代表大会常务委员会法制工作机构应当建立立法项目库，将未纳入立法规划项目的立法建议项目纳入立法项目库，实行动态管理。 -/
def norm_d463517bf8b4_19 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "建立立法项目库，将未纳入立法规划项目的立法建议项目纳入立法项目库，实行动态管理", .require⟩
theorem cases_d463517bf8b4_19 : Cases norm_d463517bf8b4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　起草责任单位应当成立地方性法规起草专班，做好法规草案起草工作，组织召开法规起草预备会，邀请有关的专门委员会、常务委员会工作机构和市人民政府法制机构等部门人员参加，就法规的立法目的、原则、思路、结构、主要内容等进行讨论研究。 -/
def norm_d463517bf8b4_23 : Norm := ⟨"起草责任单位", "成立地方性法规起草专班，做好法规草案起草工作，组织召开法规起草预备会，邀请有关的专门委员会、常务委员会工作机构和市人民政府法制机构等部门人员参加，就法规的立法目的、原则、思路、结构、主要内容等进行讨论研究", .require⟩
theorem cases_d463517bf8b4_23 : Cases norm_d463517bf8b4_23 .aligned .opposed := obligation _ _

/- 原文节选　第七十八条　市人民代表大会常务委员会应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_d463517bf8b4_78 : Norm := ⟨"市人民代表大会常务委员会", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_d463517bf8b4_78 : Cases norm_d463517bf8b4_78 .aligned .opposed := obligation _ _

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
-/
/- 原文节选　第十三条　市人民政府文化行政主管部门应当建立传统地方戏剧资源数据库和信息共享交流网络平台，采用文字、录音、录像、数字化多媒体等多种形式，对传统地方戏剧进行真实、系统、全面的记录、展示和传播，并妥善保存相关实物和资料。 -/
def norm_4b4f180cab7f_13 : Norm := ⟨"市人民政府文化行政主管部门", "建立传统地方戏剧资源数据库和信息共享交流网络平台，采用文字、录音、录像、数字化多媒体等多种形式，对传统地方戏剧进行真实、系统、全面的记录、展示和传播，并妥善保存相关实物和资料", .require⟩
theorem cases_4b4f180cab7f_13 : Cases norm_4b4f180cab7f_13 .aligned .opposed := obligation _ _

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
-/
/- 原文节选　第七条　任何单位和个人应当爱护绿化成果和绿化设施，对破坏园林绿化的行为予以劝阻、举报。 -/
def norm_76e0923632b9_7 : Norm := ⟨"任何单位和个人", "爱护绿化成果和绿化设施，对破坏园林绿化的行为予以劝阻、举报", .require⟩
theorem cases_76e0923632b9_7 : Cases norm_76e0923632b9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得擅自改变城市绿地系统规划、绿化专项规划和绿线。 -/
def norm_76e0923632b9_10 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地系统规划、绿化专项规划和绿线", .forbid⟩
theorem cases_76e0923632b9_10 : Cases norm_76e0923632b9_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　住房和城乡建设主管部门应当会同城市园林绿化主管部门，按照国家规定对城市绿化工程和建设项目附属绿化工程进行竣工验收。 -/
def norm_76e0923632b9_18 : Norm := ⟨"住房和城乡建设主管部门", "会同城市园林绿化主管部门，按照国家规定对城市绿化工程和建设项目附属绿化工程进行竣工验收", .require⟩
theorem cases_76e0923632b9_18 : Cases norm_76e0923632b9_18 .aligned .opposed := obligation _ _

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
-/
/- 原文节选　第六条　市人民政府应当组织编制和实施城市设计，明确城市景观风貌分区控制体系和管控要求，加强对城市景观风貌的规划引导。 -/
def norm_cff42ec3936d_6 : Norm := ⟨"市人民政府", "组织编制和实施城市设计，明确城市景观风貌分区控制体系和管控要求，加强对城市景观风貌的规划引导", .require⟩
theorem cases_cff42ec3936d_6 : Cases norm_cff42ec3936d_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当建立城市景观风貌保护名录制度，确定山体景观风貌保护名录、江河景观风貌保护名录、绿地景观风貌保护名录和历史文化景观风貌保护名录。 -/
def norm_cff42ec3936d_8 : Norm := ⟨"市人民政府", "建立城市景观风貌保护名录制度，确定山体景观风貌保护名录、江河景观风貌保护名录、绿地景观风貌保护名录和历史文化景观风貌保护名录", .require⟩
theorem cases_cff42ec3936d_8 : Cases norm_cff42ec3936d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当依法划定城市绿线、城市蓝线、城市紫线。 -/
def norm_cff42ec3936d_9 : Norm := ⟨"市人民政府", "依法划定城市绿线、城市蓝线、城市紫线", .require⟩
theorem cases_cff42ec3936d_9 : Cases norm_cff42ec3936d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府住房和城乡建设部门应当按照城市功能分区、建筑密集度和夜间经济活跃度，结合节能环保要求，突出区域特色，合理布局景观照明工程。 -/
def norm_cff42ec3936d_17 : Norm := ⟨"市人民政府住房和城乡建设部门", "按照城市功能分区、建筑密集度和夜间经济活跃度，结合节能环保要求，突出区域特色，合理布局景观照明工程", .require⟩
theorem cases_cff42ec3936d_17 : Cases norm_cff42ec3936d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府自然资源和规划部门应当按照城市景观风貌保护管控要求，合理确定重要观景点与主要山体之间的景观视线通廊，严格控制山体周边和景观视线通廊内建筑的高度、体量。 -/
def norm_cff42ec3936d_25 : Norm := ⟨"市人民政府自然资源和规划部门", "按照城市景观风貌保护管控要求，合理确定重要观景点与主要山体之间的景观视线通廊，严格控制山体周边和景观视线通廊内建筑的高度、体量", .require⟩
theorem cases_cff42ec3936d_25 : Cases norm_cff42ec3936d_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_cff42ec3936d_40 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_cff42ec3936d_40 : Cases norm_cff42ec3936d_40 .opposed .aligned := prohibition _ _

/- 原文节选　第四十九条　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。 -/
def norm_cff42ec3936d_49 : Norm := ⟨"任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", .forbid⟩
theorem cases_cff42ec3936d_49 : Cases norm_cff42ec3936d_49 .opposed .aligned := prohibition _ _

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
-/
/- 原文节选　第十条　任何单位和个人不得擅自设置、损毁、移动、占用交通信号灯、交通标志、交通标线等交通安全设施。 -/
def norm_6e3f3fc1d996_10 : Norm := ⟨"任何单位和个人", "擅自设置、损毁、移动、占用交通信号灯、交通标志、交通标线等交通安全设施", .forbid⟩
theorem cases_6e3f3fc1d996_10 : Cases norm_6e3f3fc1d996_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　任何单位和个人不得擅自占用城市道路从事摆摊设点、堆放物品等非交通活动。 -/
def norm_6e3f3fc1d996_11 : Norm := ⟨"任何单位和个人", "擅自占用城市道路从事摆摊设点、堆放物品等非交通活动", .forbid⟩
theorem cases_6e3f3fc1d996_11 : Cases norm_6e3f3fc1d996_11 .opposed .aligned := prohibition _ _

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
-/
/- 原文节选　第九条　任何单位和个人应当自觉维护城镇环境卫生，对破坏城镇环境卫生、损坏环境卫生设施的行为有权劝阻和举报。 -/
def norm_421bb1e539e8_9 : Norm := ⟨"任何单位和个人", "自觉维护城镇环境卫生，对破坏城镇环境卫生、损坏环境卫生设施的行为有权劝阻和举报", .require⟩
theorem cases_421bb1e539e8_9 : Cases norm_421bb1e539e8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　本市各级人民政府应当对在城镇环境卫生工作中成绩显著的单位和个人给予奖励。 -/
def norm_421bb1e539e8_11 : Norm := ⟨"本市各级人民政府", "对在城镇环境卫生工作中成绩显著的单位和个人给予奖励", .require⟩
theorem cases_421bb1e539e8_11 : Cases norm_421bb1e539e8_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上地方人民政府应当统筹推进生活垃圾分类，建立分类投放、分类收集、分类运输、分类处置的生活垃圾处理系统，实现生活垃圾分类制度有效覆盖。 -/
def norm_421bb1e539e8_22 : Norm := ⟨"县级以上地方人民政府", "统筹推进生活垃圾分类，建立分类投放、分类收集、分类运输、分类处置的生活垃圾处理系统，实现生活垃圾分类制度有效覆盖", .require⟩
theorem cases_421bb1e539e8_22 : Cases norm_421bb1e539e8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　产生生活垃圾的单位和个人应当按照价格主管部门批准的收费标准缴纳生活垃圾处理费。 -/
def norm_421bb1e539e8_27 : Norm := ⟨"产生生活垃圾的单位和个人", "按照价格主管部门批准的收费标准缴纳生活垃圾处理费", .require⟩
theorem cases_421bb1e539e8_27 : Cases norm_421bb1e539e8_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。 -/
def norm_421bb1e539e8_32 : Norm := ⟨"任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", .forbid⟩
theorem cases_421bb1e539e8_32 : Cases norm_421bb1e539e8_32 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　环境卫生主管部门应当根据城镇规划和环境卫生设施设置标准，编制城镇环境卫生设施建设专项规划和年度计划，按照规定程序报批后组织实施。 -/
def norm_421bb1e539e8_35 : Norm := ⟨"环境卫生主管部门", "根据城镇规划和环境卫生设施设置标准，编制城镇环境卫生设施建设专项规划和年度计划，按照规定程序报批后组织实施", .require⟩
theorem cases_421bb1e539e8_35 : Cases norm_421bb1e539e8_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　环境卫生主管部门应当建立健全城镇环境卫生设施档案制度。 -/
def norm_421bb1e539e8_42 : Norm := ⟨"环境卫生主管部门", "建立健全城镇环境卫生设施档案制度", .require⟩
theorem cases_421bb1e539e8_42 : Cases norm_421bb1e539e8_42 .aligned .opposed := obligation _ _

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
-/
/- 原文节选　第六条　单位和个人应当结合自身实际，积极支持、参与文明行为促进活动。 -/
def norm_8d200477b451_6 : Norm := ⟨"单位和个人", "结合自身实际，积极支持、参与文明行为促进活动", .require⟩
theorem cases_8d200477b451_6 : Cases norm_8d200477b451_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　行政执法部门应当规范执法行为，加强队伍培训和管理，提升执法人员执法能力和水平。 -/
def norm_8d200477b451_20 : Norm := ⟨"行政执法部门", "规范执法行为，加强队伍培训和管理，提升执法人员执法能力和水平", .require⟩
theorem cases_8d200477b451_20 : Cases norm_8d200477b451_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　交通运输主管部门应当加强对公交车、出租车、网约车等运营单位的监督管理，督促其加强行业培训，提升从业人员职业道德、文明素质和服务水平。 -/
def norm_8d200477b451_22 : Norm := ⟨"交通运输主管部门", "加强对公交车、出租车、网约车等运营单位的监督管理，督促其加强行业培训，提升从业人员职业道德、文明素质和服务水平", .require⟩
theorem cases_8d200477b451_22 : Cases norm_8d200477b451_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　教育主管部门和学校应当将文明行为培养纳入教育教学内容，培养学生良好行为习惯。 -/
def norm_8d200477b451_23 : Norm := ⟨"教育主管部门和学校", "将文明行为培养纳入教育教学内容，培养学生良好行为习惯", .require⟩
theorem cases_8d200477b451_23 : Cases norm_8d200477b451_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　网信部门应当会同公安、教育等主管部门推动网络文明建设，完善互联网信息监测管理机制，加强对网络不文明行为的监测、预警和治理。 -/
def norm_8d200477b451_24 : Norm := ⟨"网信部门", "会同公安、教育等主管部门推动网络文明建设，完善互联网信息监测管理机制，加强对网络不文明行为的监测、预警和治理", .require⟩
theorem cases_8d200477b451_24 : Cases norm_8d200477b451_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　志愿服务主管部门应当建立完善志愿服务激励和保障机制，为志愿服务活动提供必要的便利和保障，维护其合法权益。 -/
def norm_8d200477b451_30 : Norm := ⟨"志愿服务主管部门", "建立完善志愿服务激励和保障机制，为志愿服务活动提供必要的便利和保障，维护其合法权益", .require⟩
theorem cases_8d200477b451_30 : Cases norm_8d200477b451_30 .aligned .opposed := obligation _ _

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
-/
/- 原文节选　第十六条　仪陇县人民政府交通运输主管部门应当会同朱德纪念地管理机构、公安机关交通管理部门，优化朱德纪念地及周边交通网络，完善公共交通服务体系。 -/
def norm_2e0867b974c7_16 : Norm := ⟨"仪陇县人民政府交通运输主管部门", "会同朱德纪念地管理机构、公安机关交通管理部门，优化朱德纪念地及周边交通网络，完善公共交通服务体系", .require⟩
theorem cases_2e0867b974c7_16 : Cases norm_2e0867b974c7_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　朱德纪念地管理机构应当会同文物行政、农业农村、自然资源和规划、住房和城乡建设等部门，根据朱德纪念地风貌管控要求，为村民新建、翻建、改建、扩建住房提供参考设计图集。 -/
def norm_2e0867b974c7_17 : Norm := ⟨"朱德纪念地管理机构", "会同文物行政、农业农村、自然资源和规划、住房和城乡建设等部门，根据朱德纪念地风貌管控要求，为村民新建、翻建、改建、扩建住房提供参考设计图集", .require⟩
theorem cases_2e0867b974c7_17 : Cases norm_2e0867b974c7_17 .aligned .opposed := obligation _ _

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
-/
/- 原文节选　第十一条　市人民政府应当组织相关部门按照海绵城市建设要求，依法编制或者修编建筑、道路、绿地等有关行业规划设计导则、规划管理技术规定、行业技术指引、施工技术规范、运行维护规程等文件，完善本市海绵城市技术标准体系。 -/
def norm_5e3af66f11c0_11 : Norm := ⟨"市人民政府", "组织相关部门按照海绵城市建设要求，依法编制或者修编建筑、道路、绿地等有关行业规划设计导则、规划管理技术规定、行业技术指引、施工技术规范、运行维护规程等文件，完善本市海绵城市技术标准体系", .require⟩
theorem cases_5e3af66f11c0_11 : Cases norm_5e3af66f11c0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建设单位应当对海绵城市项目建设负首要责任，组织勘察、设计、施工图审查、施工、监理、工程质量检测等单位严格落实海绵城市建设要求和技术标准，实施立项、设计、施工、竣工验收等建设全过程管控。 -/
def norm_5e3af66f11c0_18 : Norm := ⟨"建设单位", "对海绵城市项目建设负首要责任，组织勘察、设计、施工图审查、施工、监理、工程质量检测等单位严格落实海绵城市建设要求和技术标准，实施立项、设计、施工、竣工验收等建设全过程管控", .require⟩
theorem cases_5e3af66f11c0_18 : Cases norm_5e3af66f11c0_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当制定海绵城市建设豁免清单管理办法。 -/
def norm_5e3af66f11c0_22 : Norm := ⟨"市人民政府", "制定海绵城市建设豁免清单管理办法", .require⟩
theorem cases_5e3af66f11c0_22 : Cases norm_5e3af66f11c0_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　住房和城乡建设部门应当建立海绵城市监测管控信息化平台。 -/
def norm_5e3af66f11c0_30 : Norm := ⟨"住房和城乡建设部门", "建立海绵城市监测管控信息化平台", .require⟩
theorem cases_5e3af66f11c0_30 : Cases norm_5e3af66f11c0_30 .aligned .opposed := obligation _ _

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
-/
/- 原文节选　第二十三条　物业服务人和业主委员会应当每半年至少公示一次业主共有资金收支情况，公示期不少于三十日。 -/
def norm_9f4dbcbcf9e2_23 : Norm := ⟨"物业服务人和业主委员会", "每半年至少公示一次业主共有资金收支情况，公示期不少于三十日", .require⟩
theorem cases_9f4dbcbcf9e2_23 : Cases norm_9f4dbcbcf9e2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　建设单位应当将车位（库）纳入商品房预售方案。 -/
def norm_9f4dbcbcf9e2_27 : Norm := ⟨"建设单位", "将车位（库）纳入商品房预售方案", .require⟩
theorem cases_9f4dbcbcf9e2_27 : Cases norm_9f4dbcbcf9e2_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　建筑物及其附属设施的维修资金管理机构应当建立维修资金专户存储和增值收益统筹机制，编制并公告维修资金申报流程和操作指南，在物业管理信息共享平台建立维修资金管理信息系统。 -/
def norm_9f4dbcbcf9e2_36 : Norm := ⟨"建筑物及其附属设施的维修资金管理机构", "建立维修资金专户存储和增值收益统筹机制，编制并公告维修资金申报流程和操作指南，在物业管理信息共享平台建立维修资金管理信息系统", .require⟩
theorem cases_9f4dbcbcf9e2_36 : Cases norm_9f4dbcbcf9e2_36 .aligned .opposed := obligation _ _

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
-/
/- 原文节选　第八条　单位和个人应当依法遵守生活垃圾管理的相关规定，履行源头减量和分类投放义务。 -/
def norm_5c8363c90964_8 : Norm := ⟨"单位和个人", "依法遵守生活垃圾管理的相关规定，履行源头减量和分类投放义务", .require⟩
theorem cases_5c8363c90964_8 : Cases norm_5c8363c90964_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府城市管理主管部门应当根据国民经济和社会发展规划，科学编制本市生活垃圾治理规划，报市人民政府批准后实施。 -/
def norm_5c8363c90964_10 : Norm := ⟨"市人民政府城市管理主管部门", "根据国民经济和社会发展规划，科学编制本市生活垃圾治理规划，报市人民政府批准后实施", .require⟩
theorem cases_5c8363c90964_10 : Cases norm_5c8363c90964_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府城市管理主管部门应当会同发展和改革、自然资源和规划、住房和城乡建设等部门，编制建设工程配套生活垃圾分类设施建设规范。 -/
def norm_5c8363c90964_11 : Norm := ⟨"市人民政府城市管理主管部门", "会同发展和改革、自然资源和规划、住房和城乡建设等部门，编制建设工程配套生活垃圾分类设施建设规范", .require⟩
theorem cases_5c8363c90964_11 : Cases norm_5c8363c90964_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府城市管理主管部门应当根据国家和省有关规定，制定生活垃圾分类收集设施设备设置规范，并向社会公布。 -/
def norm_5c8363c90964_12 : Norm := ⟨"市人民政府城市管理主管部门", "根据国家和省有关规定，制定生活垃圾分类收集设施设备设置规范，并向社会公布", .require⟩
theorem cases_5c8363c90964_12 : Cases norm_5c8363c90964_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　生产经营者应当减少使用一次性用品。 -/
def norm_5c8363c90964_16 : Norm := ⟨"生产经营者", "减少使用一次性用品", .require⟩
theorem cases_5c8363c90964_16 : Cases norm_5c8363c90964_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府城市管理主管部门应当会同发展和改革、商务、生态环境等部门，根据国家和省有关规定编制生活垃圾分类投放操作指南，明确分类指导目录、标志、标识、投放规则等，并向社会公布。 -/
def norm_5c8363c90964_19 : Norm := ⟨"市人民政府城市管理主管部门", "会同发展和改革、商务、生态环境等部门，根据国家和省有关规定编制生活垃圾分类投放操作指南，明确分类指导目录、标志、标识、投放规则等，并向社会公布", .require⟩
theorem cases_5c8363c90964_19 : Cases norm_5c8363c90964_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市管理主管部门应当采取多种方式向社会公众普及生活垃圾分类知识，设立生活垃圾分类科普教育实践基地，开展教育实践活动和公众开放活动。 -/
def norm_5c8363c90964_27 : Norm := ⟨"城市管理主管部门", "采取多种方式向社会公众普及生活垃圾分类知识，设立生活垃圾分类科普教育实践基地，开展教育实践活动和公众开放活动", .require⟩
theorem cases_5c8363c90964_27 : Cases norm_5c8363c90964_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市管理主管部门应当会同有关部门采取生活垃圾分类激励措施，鼓励单位和个人正确分类投放生活垃圾。 -/
def norm_5c8363c90964_31 : Norm := ⟨"城市管理主管部门", "会同有关部门采取生活垃圾分类激励措施，鼓励单位和个人正确分类投放生活垃圾", .require⟩
theorem cases_5c8363c90964_31 : Cases norm_5c8363c90964_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府城市管理主管部门应当会同市数据、商务、生态环境等主管部门建设生活垃圾分类管理信息系统，实现全流程监管，免费向公众和回收经营者提供查询咨询、预约回收等服务，并与商务、生态环境等管理信息系统互联互通、数据资源共享。 -/
def norm_5c8363c90964_34 : Norm := ⟨"市人民政府城市管理主管部门", "会同市数据、商务、生态环境等主管部门建设生活垃圾分类管理信息系统，实现全流程监管，免费向公众和回收经营者提供查询咨询、预约回收等服务，并与商务、生态环境等管理信息系统互联互通、数据资源共享", .require⟩
theorem cases_5c8363c90964_34 : Cases norm_5c8363c90964_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市管理主管部门应当会同有关部门建立生活垃圾收集、运输和处理应急机制，制定生活垃圾管理应急预案。 -/
def norm_5c8363c90964_37 : Norm := ⟨"城市管理主管部门", "会同有关部门建立生活垃圾收集、运输和处理应急机制，制定生活垃圾管理应急预案", .require⟩
theorem cases_5c8363c90964_37 : Cases norm_5c8363c90964_37 .aligned .opposed := obligation _ _

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
-/
/- 原文节选　第十七条　市人民政府文物行政主管部门应当会同退役军人事务行政主管部门，对属于本条例第三条（一）（二）（三）项列入红色资源名录的红色资源保护标识提出统一设计方案，经联席会议审定后，由市、县（市、区）人民政府组织统一设置。 -/
def norm_fc50e20508c1_17 : Norm := ⟨"市人民政府文物行政主管部门", "会同退役军人事务行政主管部门，对属于本条例第三条（一）（二）（三）项列入红色资源名录的红色资源保护标识提出统一设计方案，经联席会议审定后，由市、县（市、区）人民政府组织统一设置", .require⟩
theorem cases_fc50e20508c1_17 : Cases norm_fc50e20508c1_17 .aligned .opposed := obligation _ _

end LocalLaw.Duty

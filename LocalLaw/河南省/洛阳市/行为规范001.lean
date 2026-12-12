import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
-/
/- 原文节选　第十七条　企业应当建立平等协商制度，依法签订集体合同。 -/
def norm_7cbb41a6faf5_17 : Norm := ⟨"企业", "建立平等协商制度，依法签订集体合同", .require⟩
theorem cases_7cbb41a6faf5_17 : Cases norm_7cbb41a6faf5_17 .aligned .opposed := obligation _ _

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
-/
/- 原文节选　第十八条　公安机关交通管理部门应当在中小学校、幼儿园正门、侧门前的道路上，设置规范的机动车减速缓行设施，并保持清晰完好，保证交通安全。 -/
def norm_9ad8c88dbd6b_18 : Norm := ⟨"公安机关交通管理部门", "在中小学校、幼儿园正门、侧门前的道路上，设置规范的机动车减速缓行设施，并保持清晰完好，保证交通安全", .require⟩
theorem cases_9ad8c88dbd6b_18 : Cases norm_9ad8c88dbd6b_18 .aligned .opposed := obligation _ _

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
-/
/- 原文节选　第十一条　建设单位应当依据经审批的可行性研究报告委托有相应资质的设计单位进行初步设计和概算。 -/
def norm_7af87f512e5e_11 : Norm := ⟨"建设单位", "依据经审批的可行性研究报告委托有相应资质的设计单位进行初步设计和概算", .require⟩
theorem cases_7af87f512e5e_11 : Cases norm_7af87f512e5e_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建立政府投资项目的后评价和绩效评价制度。 -/
def norm_7af87f512e5e_25 : Norm := ⟨"市人民政府", "建立政府投资项目的后评价和绩效评价制度", .require⟩
theorem cases_7af87f512e5e_25 : Cases norm_7af87f512e5e_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府有关部门应当建立政府投资项目社会监督制度，设置并公布举报电话、网站和信箱等，接受公众和新闻媒体的监督。 -/
def norm_7af87f512e5e_30 : Norm := ⟨"市人民政府有关部门", "建立政府投资项目社会监督制度，设置并公布举报电话、网站和信箱等，接受公众和新闻媒体的监督", .require⟩
theorem cases_7af87f512e5e_30 : Cases norm_7af87f512e5e_30 .aligned .opposed := obligation _ _

/- 《洛阳市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d
-/
/- 原文节选　第七条　市人民政府林业行政主管部门应当会同有关部门，根据全市生态建设和经济社会发展需要，编制全市森林公园建设发展规划，报市人民政府批准后实施。 -/
def norm_1e94a356f417_7 : Norm := ⟨"市人民政府林业行政主管部门", "会同有关部门，根据全市生态建设和经济社会发展需要，编制全市森林公园建设发展规划，报市人民政府批准后实施", .require⟩
theorem cases_1e94a356f417_7 : Cases norm_1e94a356f417_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　森林公园经营管理机构应当依照有关规定及技术规范编制森林公园总体规划，报原批准设立森林公园的林业行政主管部门批准后实施。 -/
def norm_1e94a356f417_17 : Norm := ⟨"森林公园经营管理机构", "依照有关规定及技术规范编制森林公园总体规划，报原批准设立森林公园的林业行政主管部门批准后实施", .require⟩
theorem cases_1e94a356f417_17 : Cases norm_1e94a356f417_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　森林公园经营管理机构应当加强森林旅游安全管理，完善安全事故处理应急措施。 -/
def norm_1e94a356f417_20 : Norm := ⟨"森林公园经营管理机构", "加强森林旅游安全管理，完善安全事故处理应急措施", .require⟩
theorem cases_1e94a356f417_20 : Cases norm_1e94a356f417_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　森林公园经营管理机构应当根据森林生态环境的承受能力，确定环境容量和接待规模，合理组织森林旅游活动。 -/
def norm_1e94a356f417_21 : Norm := ⟨"森林公园经营管理机构", "根据森林生态环境的承受能力，确定环境容量和接待规模，合理组织森林旅游活动", .require⟩
theorem cases_1e94a356f417_21 : Cases norm_1e94a356f417_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　森林公园经营管理机构应当定期组织对森林公园内的森林资源进行清查，并建立档案。 -/
def norm_1e94a356f417_26 : Norm := ⟨"森林公园经营管理机构", "定期组织对森林公园内的森林资源进行清查，并建立档案", .require⟩
theorem cases_1e94a356f417_26 : Cases norm_1e94a356f417_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自占用、征收、征用森林公园地。 -/
def norm_1e94a356f417_27 : Norm := ⟨"任何单位和个人", "擅自占用、征收、征用森林公园地", .forbid⟩
theorem cases_1e94a356f417_27 : Cases norm_1e94a356f417_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　森林公园经营管理机构应当建立护林防火责任制度，配备防火设施、设备，划定禁火区和防火责任区，定期开展防火检查，消除火灾隐患。 -/
def norm_1e94a356f417_31 : Norm := ⟨"森林公园经营管理机构", "建立护林防火责任制度，配备防火设施、设备，划定禁火区和防火责任区，定期开展防火检查，消除火灾隐患", .require⟩
theorem cases_1e94a356f417_31 : Cases norm_1e94a356f417_31 .aligned .opposed := obligation _ _

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
-/
/- 原文节选　第十一条　教育行政部门应当把法制教育列入各级各类学校的教学计划，认真组织实施，加强督促检查。 -/
def norm_745bc3093c10_11 : Norm := ⟨"教育行政部门", "把法制教育列入各级各类学校的教学计划，认真组织实施，加强督促检查", .require⟩
theorem cases_745bc3093c10_11 : Cases norm_745bc3093c10_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　企业应当加强对企业生产、经营、管理人员的法制宣传教育，增强其法制观念，促进企业依法生产、经营和管理。 -/
def norm_745bc3093c10_12 : Norm := ⟨"企业", "加强对企业生产、经营、管理人员的法制宣传教育，增强其法制观念，促进企业依法生产、经营和管理", .require⟩
theorem cases_745bc3093c10_12 : Cases norm_745bc3093c10_12 .aligned .opposed := obligation _ _

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
-/
/- 原文节选　第七条　各级人民政府应当组织实施环境保护的宣传教育和知识普及工作。 -/
def norm_bc61a6a7e48a_7 : Norm := ⟨"各级人民政府", "组织实施环境保护的宣传教育和知识普及工作", .require⟩
theorem cases_bc61a6a7e48a_7 : Cases norm_bc61a6a7e48a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　教育行政管理部门应当将环境保护教育纳入中小学课程，指导学校开展环境保护教育工作，对学校环境保护教育进行监督检查。 -/
def norm_bc61a6a7e48a_12 : Norm := ⟨"教育行政管理部门", "将环境保护教育纳入中小学课程，指导学校开展环境保护教育工作，对学校环境保护教育进行监督检查", .require⟩
theorem cases_bc61a6a7e48a_12 : Cases norm_bc61a6a7e48a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　人力资源和社会保障主管部门应当将环境保护教育纳入机关、事业单位工作人员初任培训以及专业技术人员继续教育、职业技能培训内容。 -/
def norm_bc61a6a7e48a_13 : Norm := ⟨"人力资源和社会保障主管部门", "将环境保护教育纳入机关、事业单位工作人员初任培训以及专业技术人员继续教育、职业技能培训内容", .require⟩
theorem cases_bc61a6a7e48a_13 : Cases norm_bc61a6a7e48a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　司法行政部门应当将环境保护法律、法规纳入普法规划、计划，并组织实施。 -/
def norm_bc61a6a7e48a_14 : Norm := ⟨"司法行政部门", "将环境保护法律、法规纳入普法规划、计划，并组织实施", .require⟩
theorem cases_bc61a6a7e48a_14 : Cases norm_bc61a6a7e48a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　中小学校应当将环境保护教育内容纳入教学计划，每学年安排适量的环境保护教育课程，组织学生参加环境保护教育实践活动，增强环境保护意识。 -/
def norm_bc61a6a7e48a_16 : Norm := ⟨"中小学校", "将环境保护教育内容纳入教学计划，每学年安排适量的环境保护教育课程，组织学生参加环境保护教育实践活动，增强环境保护意识", .require⟩
theorem cases_bc61a6a7e48a_16 : Cases norm_bc61a6a7e48a_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　企业应当将环境保护教育纳入员工教育、培训计划，并结合实际做好管理人员、环境保护设施运行管理人员和其他员工的经常性环境保护教育。 -/
def norm_bc61a6a7e48a_20 : Norm := ⟨"企业", "将环境保护教育纳入员工教育、培训计划，并结合实际做好管理人员、环境保护设施运行管理人员和其他员工的经常性环境保护教育", .require⟩
theorem cases_bc61a6a7e48a_20 : Cases norm_bc61a6a7e48a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生态环境主管部门应当免费组织环境保护教育培训。 -/
def norm_bc61a6a7e48a_21 : Norm := ⟨"生态环境主管部门", "免费组织环境保护教育培训", .require⟩
theorem cases_bc61a6a7e48a_21 : Cases norm_bc61a6a7e48a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生态环境主管部门应当建立环境保护教育资源和公共服务平台，编制环境保护教育资料，为国家机关、企事业单位、社会团体和其他组织开展环境保护教育提供法律、信息等方面的支持和服务。 -/
def norm_bc61a6a7e48a_22 : Norm := ⟨"生态环境主管部门", "建立环境保护教育资源和公共服务平台，编制环境保护教育资料，为国家机关、企事业单位、社会团体和其他组织开展环境保护教育提供法律、信息等方面的支持和服务", .require⟩
theorem cases_bc61a6a7e48a_22 : Cases norm_bc61a6a7e48a_22 .aligned .opposed := obligation _ _

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
-/
/- 原文节选　第七条　探矿权人应当自领取勘查许可证之日起六个月内开始施工。 -/
def norm_5a6081d19124_7 : Norm := ⟨"探矿权人", "自领取勘查许可证之日起六个月内开始施工", .require⟩
theorem cases_5a6081d19124_7 : Cases norm_5a6081d19124_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　采矿权人应当自领取采矿许可证之日起六个月内组织进行建矿、采矿活动。 -/
def norm_5a6081d19124_10 : Norm := ⟨"采矿权人", "自领取采矿许可证之日起六个月内组织进行建矿、采矿活动", .require⟩
theorem cases_5a6081d19124_10 : Cases norm_5a6081d19124_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　采矿权人必须按照发证机关核准的矿区范围和开采方案进行开采活动。 -/
def norm_5a6081d19124_12 : Norm := ⟨"采矿权人", "按照发证机关核准的矿区范围和开采方案进行开采活动", .require⟩
theorem cases_5a6081d19124_12 : Cases norm_5a6081d19124_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　地质矿产行政主管部门和有关部门应当加强对矿产资源采、选活动的监督管理。 -/
def norm_5a6081d19124_17 : Norm := ⟨"地质矿产行政主管部门和有关部门", "加强对矿产资源采、选活动的监督管理", .require⟩
theorem cases_5a6081d19124_17 : Cases norm_5a6081d19124_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　地质矿产行政主管部门和有关部门应当加强对尾矿资源的管理、保护和综合利用。 -/
def norm_5a6081d19124_18 : Norm := ⟨"地质矿产行政主管部门和有关部门", "加强对尾矿资源的管理、保护和综合利用", .require⟩
theorem cases_5a6081d19124_18 : Cases norm_5a6081d19124_18 .aligned .opposed := obligation _ _

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
-/
/- 原文节选　第六条　市人民政府应当建立科学技术奖励制度，对在科学技术进步活动中做出突出贡献的组织和个人给予表彰和奖励。 -/
def norm_9bd25fc7e989_6 : Norm := ⟨"市人民政府", "建立科学技术奖励制度，对在科学技术进步活动中做出突出贡献的组织和个人给予表彰和奖励", .require⟩
theorem cases_9bd25fc7e989_6 : Cases norm_9bd25fc7e989_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当设立引进高层次科技人才发展专项资金，重点资助引进海外研发团队和实施高层次人才特殊支持计划。 -/
def norm_9bd25fc7e989_23 : Norm := ⟨"市人民政府", "设立引进高层次科技人才发展专项资金，重点资助引进海外研发团队和实施高层次人才特殊支持计划", .require⟩
theorem cases_9bd25fc7e989_23 : Cases norm_9bd25fc7e989_23 .aligned .opposed := obligation _ _

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
-/
/- 原文节选　第六条　管理专利工作的部门及其他有关部门应当加强专利知识的宣传普及。 -/
def norm_a1bbd7e17e95_6 : Norm := ⟨"管理专利工作的部门及其他有关部门", "加强专利知识的宣传普及", .require⟩
theorem cases_a1bbd7e17e95_6 : Cases norm_a1bbd7e17e95_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当将县（市）区专利指标纳入责任目标考核体系。 -/
def norm_a1bbd7e17e95_7 : Norm := ⟨"市人民政府", "将县（市）区专利指标纳入责任目标考核体系", .require⟩
theorem cases_a1bbd7e17e95_7 : Cases norm_a1bbd7e17e95_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　管理专利工作的部门应当建立专利信息公共服务平台，鼓励、支持相关行业协会和企业、事业单位建设各类专题专利信息数据库，开展专利信息加工和预警分析，促进专利信息的共享、开发和利用。 -/
def norm_a1bbd7e17e95_16 : Norm := ⟨"管理专利工作的部门", "建立专利信息公共服务平台，鼓励、支持相关行业协会和企业、事业单位建设各类专题专利信息数据库，开展专利信息加工和预警分析，促进专利信息的共享、开发和利用", .require⟩
theorem cases_a1bbd7e17e95_16 : Cases norm_a1bbd7e17e95_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　管理专利工作的部门应当健全专利执法机构，建立专利执法队伍，及时依法处理专利侵权纠纷，查处假冒专利行为，调解专利纠纷，保护专利权人的合法权益。 -/
def norm_a1bbd7e17e95_19 : Norm := ⟨"管理专利工作的部门", "健全专利执法机构，建立专利执法队伍，及时依法处理专利侵权纠纷，查处假冒专利行为，调解专利纠纷，保护专利权人的合法权益", .require⟩
theorem cases_a1bbd7e17e95_19 : Cases norm_a1bbd7e17e95_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　管理专利工作的部门应当建立专利维权援助机制，依法开展专利维权服务，为单位和个人提供专利维权的信息、法律、技术等帮助。 -/
def norm_a1bbd7e17e95_21 : Norm := ⟨"管理专利工作的部门", "建立专利维权援助机制，依法开展专利维权服务，为单位和个人提供专利维权的信息、法律、技术等帮助", .require⟩
theorem cases_a1bbd7e17e95_21 : Cases norm_a1bbd7e17e95_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　管理专利工作的部门应当加强对展览会、展示会、推广会、交易会、招投标会、拍卖会等活动中参会专利产品或者技术的监督管理，现场受理并及时处理专利纠纷。 -/
def norm_a1bbd7e17e95_22 : Norm := ⟨"管理专利工作的部门", "加强对展览会、展示会、推广会、交易会、招投标会、拍卖会等活动中参会专利产品或者技术的监督管理，现场受理并及时处理专利纠纷", .require⟩
theorem cases_a1bbd7e17e95_22 : Cases norm_a1bbd7e17e95_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　管理专利工作的部门应当加强对企业、事业单位专利工作的指导。 -/
def norm_a1bbd7e17e95_27 : Norm := ⟨"管理专利工作的部门", "加强对企业、事业单位专利工作的指导", .require⟩
theorem cases_a1bbd7e17e95_27 : Cases norm_a1bbd7e17e95_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　管理专利工作的部门应当依法加强对专利中介服务机构的指导和监督，规范专利中介服务机构行为，建立专利中介服务机构及其从业人员的诚信管理及评价体系。 -/
def norm_a1bbd7e17e95_30 : Norm := ⟨"管理专利工作的部门", "依法加强对专利中介服务机构的指导和监督，规范专利中介服务机构行为，建立专利中介服务机构及其从业人员的诚信管理及评价体系", .require⟩
theorem cases_a1bbd7e17e95_30 : Cases norm_a1bbd7e17e95_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　管理专利工作的部门应当指导并推动有关部门、行业组织和企业开展专利预警，监测重点行业、重点企业和重点技术领域内的国内外专利状况，制定应急预案，防范和化解专利风险。 -/
def norm_a1bbd7e17e95_31 : Norm := ⟨"管理专利工作的部门", "指导并推动有关部门、行业组织和企业开展专利预警，监测重点行业、重点企业和重点技术领域内的国内外专利状况，制定应急预案，防范和化解专利风险", .require⟩
theorem cases_a1bbd7e17e95_31 : Cases norm_a1bbd7e17e95_31 .aligned .opposed := obligation _ _

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
-/
/- 原文节选　第四条　市人民政府应当加强对二里头遗址保护工作的领导，协调解决二里头遗址保护工作中的重大问题。 -/
def norm_025ef944d995_4 : Norm := ⟨"市人民政府", "加强对二里头遗址保护工作的领导，协调解决二里头遗址保护工作中的重大问题", .require⟩
theorem cases_025ef944d995_4 : Cases norm_025ef944d995_4 .aligned .opposed := obligation _ _

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
-/
/- 原文节选　第六条　市人民代表大会常务委员会应当编制本届地方立法规划和年度地方立法计划，经常务委员会主任会议同意，并报省人民代表大会常务委员会。 -/
def norm_16dfab14d359_6 : Norm := ⟨"市人民代表大会常务委员会", "编制本届地方立法规划和年度地方立法计划，经常务委员会主任会议同意，并报省人民代表大会常务委员会", .require⟩
theorem cases_16dfab14d359_6 : Cases norm_16dfab14d359_6 .aligned .opposed := obligation _ _

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
-/
/- 原文节选　第十九条　城市管理主管部门应当定期组织清理雨水管网中的垃圾、沉积物等。 -/
def norm_935c4c01bb83_19 : Norm := ⟨"城市管理主管部门", "定期组织清理雨水管网中的垃圾、沉积物等", .require⟩
theorem cases_935c4c01bb83_19 : Cases norm_935c4c01bb83_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　农业农村主管部门和其他有关部门应当加强农业面源污染治理工作，指导农业生产者科学、合理地施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量使用，防止造成水污染。 -/
def norm_935c4c01bb83_21 : Norm := ⟨"农业农村主管部门和其他有关部门", "加强农业面源污染治理工作，指导农业生产者科学、合理地施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量使用，防止造成水污染", .require⟩
theorem cases_935c4c01bb83_21 : Cases norm_935c4c01bb83_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农业农村等有关主管部门应当加强对水产养殖的监督管理，鼓励和支持水产生态健康养殖。 -/
def norm_935c4c01bb83_23 : Norm := ⟨"农业农村等有关主管部门", "加强对水产养殖的监督管理，鼓励和支持水产生态健康养殖", .require⟩
theorem cases_935c4c01bb83_23 : Cases norm_935c4c01bb83_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　水行政主管部门应当根据国家、省确定的控制断面生态流量管控指标，会同生态环境、自然资源和规划等主管部门确定本行政区域伊洛河控制断面生态流量管控指标，制定保障方案并组织实施。 -/
def norm_935c4c01bb83_27 : Norm := ⟨"水行政主管部门", "根据国家、省确定的控制断面生态流量管控指标，会同生态环境、自然资源和规划等主管部门确定本行政区域伊洛河控制断面生态流量管控指标，制定保障方案并组织实施", .require⟩
theorem cases_935c4c01bb83_27 : Cases norm_935c4c01bb83_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　水行政主管部门应当定期监测河道淤积情况，制定河道清淤疏浚计划，并征求上一级水行政主管部门意见，经本级人民政府批准后组织实施。 -/
def norm_935c4c01bb83_31 : Norm := ⟨"水行政主管部门", "定期监测河道淤积情况，制定河道清淤疏浚计划，并征求上一级水行政主管部门意见，经本级人民政府批准后组织实施", .require⟩
theorem cases_935c4c01bb83_31 : Cases norm_935c4c01bb83_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　应急管理主管部门应当会同有关部门加强尾矿库安全生产的监督管理，建立尾矿库联合巡查和隐患排查制度。 -/
def norm_935c4c01bb83_35 : Norm := ⟨"应急管理主管部门", "会同有关部门加强尾矿库安全生产的监督管理，建立尾矿库联合巡查和隐患排查制度", .require⟩
theorem cases_935c4c01bb83_35 : Cases norm_935c4c01bb83_35 .aligned .opposed := obligation _ _

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
-/
/- 原文节选　第九条　物业管理行业协会应当依法实行自律管理，协助物业管理行政主管部门编制行业服务标准，规范从业行为，调解行业纠纷，提高物业服务水平。 -/
def norm_f5f9713e0230_9 : Norm := ⟨"物业管理行业协会", "依法实行自律管理，协助物业管理行政主管部门编制行业服务标准，规范从业行为，调解行业纠纷，提高物业服务水平", .require⟩
theorem cases_f5f9713e0230_9 : Cases norm_f5f9713e0230_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　建设单位应当依照有关法律、法规的规定，通过招投标或者竞争性谈判方式选聘前期物业服务人，签订前期物业服务合同后及时向街道办事处、乡镇人民政府、物业管理行政主管部门备案。 -/
def norm_f5f9713e0230_26 : Norm := ⟨"建设单位", "依照有关法律、法规的规定，通过招投标或者竞争性谈判方式选聘前期物业服务人，签订前期物业服务合同后及时向街道办事处、乡镇人民政府、物业管理行政主管部门备案", .require⟩
theorem cases_f5f9713e0230_26 : Cases norm_f5f9713e0230_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　建设单位应当按照国家规定的保修期限和保修范围承担物业的保修责任，及时处理解决物业质量缺陷、配套设施设备不完善问题。 -/
def norm_f5f9713e0230_31 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围承担物业的保修责任，及时处理解决物业质量缺陷、配套设施设备不完善问题", .require⟩
theorem cases_f5f9713e0230_31 : Cases norm_f5f9713e0230_31 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市人民政府应当梳理涉及物业管理的行政处罚事项和执法主体，列出清单，并予以公布。 -/
def norm_f5f9713e0230_51 : Norm := ⟨"市人民政府", "梳理涉及物业管理的行政处罚事项和执法主体，列出清单，并予以公布", .require⟩
theorem cases_f5f9713e0230_51 : Cases norm_f5f9713e0230_51 .aligned .opposed := obligation _ _

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
-/
/- 原文节选　第五条　市人民政府应当加强对停车管理工作的领导，建立健全工作协调机制，及时解决停车管理中的重大问题。 -/
def norm_baf0b35fe86c_5 : Norm := ⟨"市人民政府", "加强对停车管理工作的领导，建立健全工作协调机制，及时解决停车管理中的重大问题", .require⟩
theorem cases_baf0b35fe86c_5 : Cases norm_baf0b35fe86c_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　有关部门应当公布投诉、举报电话和线上举报等监督方式，鼓励单位和个人投诉、举报。 -/
def norm_baf0b35fe86c_8 : Norm := ⟨"有关部门", "公布投诉、举报电话和线上举报等监督方式，鼓励单位和个人投诉、举报", .require⟩
theorem cases_baf0b35fe86c_8 : Cases norm_baf0b35fe86c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市城市管理部门应当根据停车设施专项规划，会同发展和改革、财政、自然资源和规划、公安机关交通管理、国防动员等部门编制公共停车设施年度建设计划，报市人民政府批准后实施。 -/
def norm_baf0b35fe86c_10 : Norm := ⟨"市城市管理部门", "根据停车设施专项规划，会同发展和改革、财政、自然资源和规划、公安机关交通管理、国防动员等部门编制公共停车设施年度建设计划，报市人民政府批准后实施", .require⟩
theorem cases_baf0b35fe86c_10 : Cases norm_baf0b35fe86c_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市城市管理部门应当运用智慧停车综合管理服务平台采集、整理停车信息，提供停车引导、无感支付等服务。 -/
def norm_baf0b35fe86c_25 : Norm := ⟨"市城市管理部门", "运用智慧停车综合管理服务平台采集、整理停车信息，提供停车引导、无感支付等服务", .require⟩
theorem cases_baf0b35fe86c_25 : Cases norm_baf0b35fe86c_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市管理部门应当会同交通运输、公安机关交通管理部门加强互联网租赁非机动车停放管理。 -/
def norm_baf0b35fe86c_36 : Norm := ⟨"城市管理部门", "会同交通运输、公安机关交通管理部门加强互联网租赁非机动车停放管理", .require⟩
theorem cases_baf0b35fe86c_36 : Cases norm_baf0b35fe86c_36 .aligned .opposed := obligation _ _

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
-/
/- 原文节选　第九条　自然资源和规划部门应当会同公园和广场主管部门、住房城乡建设、文物等部门，根据国民经济和社会发展规划、国土空间规划、城市绿地系统规划、文物保护规划等上位规划以及应急避难需求，编制公园和广场规划，并依法报批。 -/
def norm_9884e0b93c7b_9 : Norm := ⟨"自然资源和规划部门", "会同公园和广场主管部门、住房城乡建设、文物等部门，根据国民经济和社会发展规划、国土空间规划、城市绿地系统规划、文物保护规划等上位规划以及应急避难需求，编制公园和广场规划，并依法报批", .require⟩
theorem cases_9884e0b93c7b_9 : Cases norm_9884e0b93c7b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自改变公园和广场用地性质和用途，或者擅自占用公共绿地。 -/
def norm_9884e0b93c7b_14 : Norm := ⟨"任何单位和个人", "擅自改变公园和广场用地性质和用途，或者擅自占用公共绿地", .forbid⟩
theorem cases_9884e0b93c7b_14 : Cases norm_9884e0b93c7b_14 .opposed .aligned := prohibition _ _

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
-/
/- 原文节选　第四条　市人民政府应当加强对关林保护工作的领导，组织编制关林保护规划，统筹解决关林保护工作中的重大问题。 -/
def norm_d1fe0527a545_4 : Norm := ⟨"市人民政府", "加强对关林保护工作的领导，组织编制关林保护规划，统筹解决关林保护工作中的重大问题", .require⟩
theorem cases_d1fe0527a545_4 : Cases norm_d1fe0527a545_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　关林保护管理机构应当建立健全管理制度，对关林进行日常维护和监测，建立文物保护档案。 -/
def norm_d1fe0527a545_11 : Norm := ⟨"关林保护管理机构", "建立健全管理制度，对关林进行日常维护和监测，建立文物保护档案", .require⟩
theorem cases_d1fe0527a545_11 : Cases norm_d1fe0527a545_11 .aligned .opposed := obligation _ _

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
-/
/- 原文节选　第十三条　自然资源和规划主管部门应当定期会同文物、住房和城乡建设等主管部门对历史文化名城资源开展普查。 -/
def norm_1729a8f7a203_13 : Norm := ⟨"自然资源和规划主管部门", "定期会同文物、住房和城乡建设等主管部门对历史文化名城资源开展普查", .require⟩
theorem cases_1729a8f7a203_13 : Cases norm_1729a8f7a203_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市自然资源和规划主管部门应当会同文物、住房和城乡建设等主管部门组织编制历史建筑的修缮技术规范，并定期开展技术指导和培训。 -/
def norm_1729a8f7a203_33 : Norm := ⟨"市自然资源和规划主管部门", "会同文物、住房和城乡建设等主管部门组织编制历史建筑的修缮技术规范，并定期开展技术指导和培训", .require⟩
theorem cases_1729a8f7a203_33 : Cases norm_1729a8f7a203_33 .aligned .opposed := obligation _ _

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
-/
/- 原文节选　第十条　市人民政府应当依据城市总体规划负责组织编制城市分区规划，对城市土地利用、人口分布和公共服务设施、基础设施的配置做出安排，对控制性详细规划的编制提出指导性要求。 -/
def norm_a3a759068a4b_10 : Norm := ⟨"市人民政府", "依据城市总体规划负责组织编制城市分区规划，对城市土地利用、人口分布和公共服务设施、基础设施的配置做出安排，对控制性详细规划的编制提出指导性要求", .require⟩
theorem cases_a3a759068a4b_10 : Cases norm_a3a759068a4b_10 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　建设单位应当在施工现场公示经审定的修建性详细规划、建设工程设计方案总平面图，接受公众监督。 -/
def norm_a3a759068a4b_51 : Norm := ⟨"建设单位", "在施工现场公示经审定的修建性详细规划、建设工程设计方案总平面图，接受公众监督", .require⟩
theorem cases_a3a759068a4b_51 : Cases norm_a3a759068a4b_51 .aligned .opposed := obligation _ _

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
-/
/- 原文节选　第十五条　公交企业应当按照国家有关技术标准和规范建设公交设施，并设置相关标志。 -/
def norm_f26ccb379476_15 : Norm := ⟨"公交企业", "按照国家有关技术标准和规范建设公交设施，并设置相关标志", .require⟩
theorem cases_f26ccb379476_15 : Cases norm_f26ccb379476_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公交企业应当按照规定定期检查、养护和维修公交设施，确保其性能完好和正常运行。 -/
def norm_f26ccb379476_16 : Norm := ⟨"公交企业", "按照规定定期检查、养护和维修公交设施，确保其性能完好和正常运行", .require⟩
theorem cases_f26ccb379476_16 : Cases norm_f26ccb379476_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公交企业不得转让、出租经营权或者采取承包、挂靠、联营等方式变相转让经营权。 -/
def norm_f26ccb379476_24 : Norm := ⟨"公交企业", "转让、出租经营权或者采取承包、挂靠、联营等方式变相转让经营权", .forbid⟩
theorem cases_f26ccb379476_24 : Cases norm_f26ccb379476_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　公交主管部门应当根据城市公共交通专项规划或者道路交通流向变化设置、调整城市公共交通线路，并广泛听取社会公众和有关方面的意见。 -/
def norm_f26ccb379476_25 : Norm := ⟨"公交主管部门", "根据城市公共交通专项规划或者道路交通流向变化设置、调整城市公共交通线路，并广泛听取社会公众和有关方面的意见", .require⟩
theorem cases_f26ccb379476_25 : Cases norm_f26ccb379476_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　公交企业应当按照特许经营协议和行业服务规范，诚信经营、规范服务、安全运营、文明行车。 -/
def norm_f26ccb379476_30 : Norm := ⟨"公交企业", "按照特许经营协议和行业服务规范，诚信经营、规范服务、安全运营、文明行车", .require⟩
theorem cases_f26ccb379476_30 : Cases norm_f26ccb379476_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公交企业应当按照有关规定定期维护和检测运营车辆，使其符合机动车安全、环保、节能等标准。 -/
def norm_f26ccb379476_31 : Norm := ⟨"公交企业", "按照有关规定定期维护和检测运营车辆，使其符合机动车安全、环保、节能等标准", .require⟩
theorem cases_f26ccb379476_31 : Cases norm_f26ccb379476_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　公交企业应当保证运营安全资金投入，设立相应的安全管理机构，配备专职安全管理人员。 -/
def norm_f26ccb379476_36 : Norm := ⟨"公交企业", "保证运营安全资金投入，设立相应的安全管理机构，配备专职安全管理人员", .require⟩
theorem cases_f26ccb379476_36 : Cases norm_f26ccb379476_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　公交企业应当利用电子报站设备等多种形式，向乘客宣传安全文明乘车知识。 -/
def norm_f26ccb379476_37 : Norm := ⟨"公交企业", "利用电子报站设备等多种形式，向乘客宣传安全文明乘车知识", .require⟩
theorem cases_f26ccb379476_37 : Cases norm_f26ccb379476_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　公交主管部门应当制定城市公共交通突发事件应急预案。 -/
def norm_f26ccb379476_38 : Norm := ⟨"公交主管部门", "制定城市公共交通突发事件应急预案", .require⟩
theorem cases_f26ccb379476_38 : Cases norm_f26ccb379476_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　公交主管部门应当定期对公交企业运营服务状况进行评议，其评议结果向社会公布，并作为经营者特许经营权期满是否重新授予经营权的依据。 -/
def norm_f26ccb379476_39 : Norm := ⟨"公交主管部门", "定期对公交企业运营服务状况进行评议，其评议结果向社会公布，并作为经营者特许经营权期满是否重新授予经营权的依据", .require⟩
theorem cases_f26ccb379476_39 : Cases norm_f26ccb379476_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　公安机关应当积极预防和处置交通事故、治安案件和刑事案件，保障城市公共交通运营秩序。 -/
def norm_f26ccb379476_41 : Norm := ⟨"公安机关", "积极预防和处置交通事故、治安案件和刑事案件，保障城市公共交通运营秩序", .require⟩
theorem cases_f26ccb379476_41 : Cases norm_f26ccb379476_41 .aligned .opposed := obligation _ _

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
-/
/- 原文节选　第二十六条　市容环境卫生行政主管部门应当根据市容和环境卫生事业发展需要，编制环境卫生设施专项规划，纳入城乡规划并组织实施。 -/
def norm_093afb1bf54f_26 : Norm := ⟨"市容环境卫生行政主管部门", "根据市容和环境卫生事业发展需要，编制环境卫生设施专项规划，纳入城乡规划并组织实施", .require⟩
theorem cases_093afb1bf54f_26 : Cases norm_093afb1bf54f_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　工程施工单位应当编制建筑垃圾处理方案，采取污染防治措施，并报市、县、区人民政府环境卫生主管部门备案。 -/
def norm_093afb1bf54f_34 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，采取污染防治措施，并报市、县、区人民政府环境卫生主管部门备案", .require⟩
theorem cases_093afb1bf54f_34 : Cases norm_093afb1bf54f_34 .aligned .opposed := obligation _ _

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
-/
/- 原文节选　第十一条　市水行政主管部门应当会同市自然资源和规划、住房和城乡建设、城市管理、生态环境、农业农村等部门，编制城市河渠保护管理规划，并依法报批。 -/
def norm_cb13cb02385b_11 : Norm := ⟨"市水行政主管部门", "会同市自然资源和规划、住房和城乡建设、城市管理、生态环境、农业农村等部门，编制城市河渠保护管理规划，并依法报批", .require⟩
theorem cases_cb13cb02385b_11 : Cases norm_cb13cb02385b_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市水行政主管部门应当根据保障生活、生产和生态环境用水的基本需要，坚持以水定城、以水定地、以水定人、以水定产，制定和实施水量调度方案，采取先进的技术和工程措施进行调水补水，促进城市河渠水体流动，改善水质，做好水量调度和景观水位控制管理工作。 -/
def norm_cb13cb02385b_20 : Norm := ⟨"市水行政主管部门", "根据保障生活、生产和生态环境用水的基本需要，坚持以水定城、以水定地、以水定人、以水定产，制定和实施水量调度方案，采取先进的技术和工程措施进行调水补水，促进城市河渠水体流动，改善水质，做好水量调度和景观水位控制管理工作", .require⟩
theorem cases_cb13cb02385b_20 : Cases norm_cb13cb02385b_20 .aligned .opposed := obligation _ _

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
-/
/- 原文节选　第十条　城乡规划行政主管部门应当会同城市绿化行政主管部门根据城市绿地系统规划、控制性详细规划和城市绿化的现状，确定各类绿地界线坐标，划定绿线。 -/
def norm_c00ed16539d1_10 : Norm := ⟨"城乡规划行政主管部门", "会同城市绿化行政主管部门根据城市绿地系统规划、控制性详细规划和城市绿化的现状，确定各类绿地界线坐标，划定绿线", .require⟩
theorem cases_c00ed16539d1_10 : Cases norm_c00ed16539d1_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　绿地养护责任单位应当按照绿化养护技术规范对城市绿地进行养护管理，保持树木花草繁茂，设施完好。 -/
def norm_c00ed16539d1_20 : Norm := ⟨"绿地养护责任单位", "按照绿化养护技术规范对城市绿地进行养护管理，保持树木花草繁茂，设施完好", .require⟩
theorem cases_c00ed16539d1_20 : Cases norm_c00ed16539d1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市绿化行政主管部门应当会同有关部门建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预警预防控制体系，加强绿化植物的检疫和有害生物防治。 -/
def norm_c00ed16539d1_21 : Norm := ⟨"城市绿化行政主管部门", "会同有关部门建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预警预防控制体系，加强绿化植物的检疫和有害生物防治", .require⟩
theorem cases_c00ed16539d1_21 : Cases norm_c00ed16539d1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市绿化行政主管部门应当建立绿化资源定期普查制度，会同有关部门每五年对绿地种类、分布、权属、养护情况及古树名木普查一次，建立绿化资源档案，完善绿化管理信息系统。 -/
def norm_c00ed16539d1_22 : Norm := ⟨"城市绿化行政主管部门", "建立绿化资源定期普查制度，会同有关部门每五年对绿地种类、分布、权属、养护情况及古树名木普查一次，建立绿化资源档案，完善绿化管理信息系统", .require⟩
theorem cases_c00ed16539d1_22 : Cases norm_c00ed16539d1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自改变规划绿地性质和用途。 -/
def norm_c00ed16539d1_23 : Norm := ⟨"任何单位和个人", "擅自改变规划绿地性质和用途", .forbid⟩
theorem cases_c00ed16539d1_23 : Cases norm_c00ed16539d1_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_c00ed16539d1_25 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_c00ed16539d1_25 : Cases norm_c00ed16539d1_25 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　城市绿化行政主管部门应当对建设工程项目附属绿化工程建设、绿化工程质量，以及相关单位对城市绿化的保护和管理情况进行监督检查。 -/
def norm_c00ed16539d1_32 : Norm := ⟨"城市绿化行政主管部门", "对建设工程项目附属绿化工程建设、绿化工程质量，以及相关单位对城市绿化的保护和管理情况进行监督检查", .require⟩
theorem cases_c00ed16539d1_32 : Cases norm_c00ed16539d1_32 .aligned .opposed := obligation _ _

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
-/
/- 原文节选　第三条　市人民政府应当建立政府统一领导、部门联动的城市绿线管理体制。 -/
def norm_5c446d6390f4_3 : Norm := ⟨"市人民政府", "建立政府统一领导、部门联动的城市绿线管理体制", .require⟩
theorem cases_5c446d6390f4_3 : Cases norm_5c446d6390f4_3 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当建立城市绿线管理信息系统，实施城市绿线的数字化管理。 -/
def norm_5c446d6390f4_14 : Norm := ⟨"市人民政府", "建立城市绿线管理信息系统，实施城市绿线的数字化管理", .require⟩
theorem cases_5c446d6390f4_14 : Cases norm_5c446d6390f4_14 .aligned .opposed := obligation _ _

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
-/
/- 原文节选　第五条　市人民政府应当加强对城市轨道交通工作的领导，建立综合协调机制，统筹协调解决规划、投资、建设、运营和管理等重大事项。 -/
def norm_cbeff2c52096_5 : Norm := ⟨"市人民政府", "加强对城市轨道交通工作的领导，建立综合协调机制，统筹协调解决规划、投资、建设、运营和管理等重大事项", .require⟩
theorem cases_cbeff2c52096_5 : Cases norm_cbeff2c52096_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市自然资源和规划主管部门应当按照城市轨道交通规划实施城市轨道交通及其配套设施用地的控制管理，优先安排建设用地。 -/
def norm_cbeff2c52096_12 : Norm := ⟨"市自然资源和规划主管部门", "按照城市轨道交通规划实施城市轨道交通及其配套设施用地的控制管理，优先安排建设用地", .require⟩
theorem cases_cbeff2c52096_12 : Cases norm_cbeff2c52096_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市轨道交通经营单位应当收集、整理工程档案，在工程竣工验收备案后，按照规定向市住房和城乡建设档案管理机构移交。 -/
def norm_cbeff2c52096_22 : Norm := ⟨"城市轨道交通经营单位", "收集、整理工程档案，在工程竣工验收备案后，按照规定向市住房和城乡建设档案管理机构移交", .require⟩
theorem cases_cbeff2c52096_22 : Cases norm_cbeff2c52096_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市交通运输主管部门应当依法制定城市轨道交通运营服务规范和乘客守则。 -/
def norm_cbeff2c52096_30 : Norm := ⟨"市交通运输主管部门", "依法制定城市轨道交通运营服务规范和乘客守则", .require⟩
theorem cases_cbeff2c52096_30 : Cases norm_cbeff2c52096_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市轨道交通经营单位应当建立公共卫生管理制度，健全卫生管理档案，落实卫生管理措施，保持车站、车厢的整洁卫生，保证车站、车厢等公共场所的空气质量和卫生状况符合国家标准。 -/
def norm_cbeff2c52096_32 : Norm := ⟨"城市轨道交通经营单位", "建立公共卫生管理制度，健全卫生管理档案，落实卫生管理措施，保持车站、车厢的整洁卫生，保证车站、车厢等公共场所的空气质量和卫生状况符合国家标准", .require⟩
theorem cases_cbeff2c52096_32 : Cases norm_cbeff2c52096_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市轨道交通经营单位应当根据城市轨道交通沿线乘客出行规律及网络化运输组织要求，合理编制运行图，并报市交通运输主管部门备案。 -/
def norm_cbeff2c52096_34 : Norm := ⟨"城市轨道交通经营单位", "根据城市轨道交通沿线乘客出行规律及网络化运输组织要求，合理编制运行图，并报市交通运输主管部门备案", .require⟩
theorem cases_cbeff2c52096_34 : Cases norm_cbeff2c52096_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市轨道交通经营单位应当在车站醒目位置公布首末班车时间、城市轨道交通线网示意图、进出站指示、换乘指示和票价信息。 -/
def norm_cbeff2c52096_35 : Norm := ⟨"城市轨道交通经营单位", "在车站醒目位置公布首末班车时间、城市轨道交通线网示意图、进出站指示、换乘指示和票价信息", .require⟩
theorem cases_cbeff2c52096_35 : Cases norm_cbeff2c52096_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　城市轨道交通经营单位应当加强治安、消防安全和疫情防控检查，及时发现和消除安全隐患。 -/
def norm_cbeff2c52096_40 : Norm := ⟨"城市轨道交通经营单位", "加强治安、消防安全和疫情防控检查，及时发现和消除安全隐患", .require⟩
theorem cases_cbeff2c52096_40 : Cases norm_cbeff2c52096_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　城市轨道交通经营单位应当按照消防管理、事故救援和疫情防控的有关规定，配置消防、防爆、防毒、报警、救援、疏散照明、逃生、防护监视等器材和设备，并定期检查、维护、更新，保证其正常使用。 -/
def norm_cbeff2c52096_48 : Norm := ⟨"城市轨道交通经营单位", "按照消防管理、事故救援和疫情防控的有关规定，配置消防、防爆、防毒、报警、救援、疏散照明、逃生、防护监视等器材和设备，并定期检查、维护、更新，保证其正常使用", .require⟩
theorem cases_cbeff2c52096_48 : Cases norm_cbeff2c52096_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府应当组织有关部门制定城市轨道交通突发事件综合应急预案，建立应急处置联动机制，并定期组织演练。 -/
def norm_cbeff2c52096_49 : Norm := ⟨"市人民政府", "组织有关部门制定城市轨道交通突发事件综合应急预案，建立应急处置联动机制，并定期组织演练", .require⟩
theorem cases_cbeff2c52096_49 : Cases norm_cbeff2c52096_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　城市轨道交通经营单位应当储备必要的应急物资，配备专业应急救援装备，建立应急救援队伍，配齐应急人员，完善应急值守和报告制度，加强应急培训，提高应急救援能力。 -/
def norm_cbeff2c52096_53 : Norm := ⟨"城市轨道交通经营单位", "储备必要的应急物资，配备专业应急救援装备，建立应急救援队伍，配齐应急人员，完善应急值守和报告制度，加强应急培训，提高应急救援能力", .require⟩
theorem cases_cbeff2c52096_53 : Cases norm_cbeff2c52096_53 .aligned .opposed := obligation _ _

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
-/
/- 原文节选　第四条　各级人民政府应当对本行政区域内的大气环境质量负责。 -/
def norm_93b9ec6be6c3_4 : Norm := ⟨"各级人民政府", "对本行政区域内的大气环境质量负责", .require⟩
theorem cases_93b9ec6be6c3_4 : Cases norm_93b9ec6be6c3_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当将省人民政府下达的重点大气污染物排放总量控制指标分解到县、区人民政府。 -/
def norm_93b9ec6be6c3_10 : Norm := ⟨"市人民政府", "将省人民政府下达的重点大气污染物排放总量控制指标分解到县、区人民政府", .require⟩
theorem cases_93b9ec6be6c3_10 : Cases norm_93b9ec6be6c3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　实行排污许可重点管理的企业事业单位和其他生产经营者应当安装、使用、维护大气污染物排放自动监测设备和运行管理监控平台，与生态环境主管部门监控设备联网，并确保大气污染物排放自动监测设备正常运行，监测数据真实准确。 -/
def norm_93b9ec6be6c3_14 : Norm := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者", "安装、使用、维护大气污染物排放自动监测设备和运行管理监控平台，与生态环境主管部门监控设备联网，并确保大气污染物排放自动监测设备正常运行，监测数据真实准确", .require⟩
theorem cases_93b9ec6be6c3_14 : Cases norm_93b9ec6be6c3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市工业和信息化部门应当会同市发展改革、生态环境等部门依据产业结构调整指导目录，制定产业转型升级计划和严重污染大气环境工业项目退出计划，报市人民政府批准并公布实施。 -/
def norm_93b9ec6be6c3_15 : Norm := ⟨"市工业和信息化部门", "会同市发展改革、生态环境等部门依据产业结构调整指导目录，制定产业转型升级计划和严重污染大气环境工业项目退出计划，报市人民政府批准并公布实施", .require⟩
theorem cases_93b9ec6be6c3_15 : Cases norm_93b9ec6be6c3_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　施工单位应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。 -/
def norm_93b9ec6be6c3_31 : Norm := ⟨"施工单位", "在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施", .require⟩
theorem cases_93b9ec6be6c3_31 : Cases norm_93b9ec6be6c3_31 .aligned .opposed := obligation _ _

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
-/
/- 原文节选　第八条　市政设施行政主管部门应当严格市政设施临时占（利）用和挖掘审批制度，加强市政设施的养护管理，保持设施完好，维护城市道路景观。 -/
def norm_9ed1898c7425_8 : Norm := ⟨"市政设施行政主管部门", "严格市政设施临时占（利）用和挖掘审批制度，加强市政设施的养护管理，保持设施完好，维护城市道路景观", .require⟩
theorem cases_9ed1898c7425_8 : Cases norm_9ed1898c7425_8 .aligned .opposed := obligation _ _

/- 《洛阳市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
-/
/- 原文节选　第十一条　旅游主管部门应当对本行政区域内的旅游资源进行普查、评估，建立旅游资源数据库，并实施动态管理。 -/
def norm_e01f23aefe45_11 : Norm := ⟨"旅游主管部门", "对本行政区域内的旅游资源进行普查、评估，建立旅游资源数据库，并实施动态管理", .require⟩
theorem cases_e01f23aefe45_11 : Cases norm_e01f23aefe45_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　旅游经营者应当按照国家和省、市有关规定，建立健全安全责任制，制定应急处置预案，配备必要的设施设备和安全管理人员，保证设施设备完好和正常运转。 -/
def norm_e01f23aefe45_14 : Norm := ⟨"旅游经营者", "按照国家和省、市有关规定，建立健全安全责任制，制定应急处置预案，配备必要的设施设备和安全管理人员，保证设施设备完好和正常运转", .require⟩
theorem cases_e01f23aefe45_14 : Cases norm_e01f23aefe45_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　导游人员应当在取得国家导游资格证书并领取导游证后，方可从事导游活动。 -/
def norm_e01f23aefe45_20 : Norm := ⟨"导游人员", "在取得国家导游资格证书并领取导游证后，方可从事导游活动", .require⟩
theorem cases_e01f23aefe45_20 : Cases norm_e01f23aefe45_20 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　旅游行业协会应当完善行业自律制度，发挥服务、引导、协调和监督作用。 -/
def norm_e01f23aefe45_41 : Norm := ⟨"旅游行业协会", "完善行业自律制度，发挥服务、引导、协调和监督作用", .require⟩
theorem cases_e01f23aefe45_41 : Cases norm_e01f23aefe45_41 .aligned .opposed := obligation _ _

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
-/
/- 原文节选　第十一条　村民委员会应当根据《中华人民共和国村民委员会组织法》的有关规定，将村级道路管理养护的内容列入村规民约，并报乡（镇）人民政府备案。 -/
def norm_51c67d151935_11 : Norm := ⟨"村民委员会", "根据《中华人民共和国村民委员会组织法》的有关规定，将村级道路管理养护的内容列入村规民约，并报乡（镇）人民政府备案", .require⟩
theorem cases_51c67d151935_11 : Cases norm_51c67d151935_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得截留、挤占和挪用村级道路养护资金。 -/
def norm_51c67d151935_17 : Norm := ⟨"任何单位和个人", "截留、挤占和挪用村级道路养护资金", .forbid⟩
theorem cases_51c67d151935_17 : Cases norm_51c67d151935_17 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　乡（镇）人民政府和公安机关交通管理部门应当根据国家《道路交通标志和标线》的规定，在村级道路上设置警告、禁令、指示、指路等道路交通标志。 -/
def norm_51c67d151935_19 : Norm := ⟨"乡（镇）人民政府和公安机关交通管理部门", "根据国家《道路交通标志和标线》的规定，在村级道路上设置警告、禁令、指示、指路等道路交通标志", .require⟩
theorem cases_51c67d151935_19 : Cases norm_51c67d151935_19 .aligned .opposed := obligation _ _

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
-/
/- 原文节选　第九条　景区管委会等景区管理部门应当会同有关部门统筹景区内民宿的规划布局，加强服务引导与风貌管控，完善景区内民宿基础设施，探索民宿运营管理机制，打造高品质民宿集群。 -/
def norm_b15aa76890a7_9 : Norm := ⟨"景区管委会等景区管理部门", "会同有关部门统筹景区内民宿的规划布局，加强服务引导与风貌管控，完善景区内民宿基础设施，探索民宿运营管理机制，打造高品质民宿集群", .require⟩
theorem cases_b15aa76890a7_9 : Cases norm_b15aa76890a7_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　民宿经营者应当承担安全生产和消防安全的主体责任，建立健全安全管理制度，制定安全应急预案并定期演练，配备安全管理人员，履行日常安全检查等职责。 -/
def norm_b15aa76890a7_25 : Norm := ⟨"民宿经营者", "承担安全生产和消防安全的主体责任，建立健全安全管理制度，制定安全应急预案并定期演练，配备安全管理人员，履行日常安全检查等职责", .require⟩
theorem cases_b15aa76890a7_25 : Cases norm_b15aa76890a7_25 .aligned .opposed := obligation _ _

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
-/
/- 原文节选　第六条　市人民政府水行政主管部门应当根据黄河、淮河、长江等流域规划，会同有关部门编制本行政区域的水资源综合规划，报本级人民政府批准后实施。 -/
def norm_a9d4d3f23301_6 : Norm := ⟨"市人民政府水行政主管部门", "根据黄河、淮河、长江等流域规划，会同有关部门编制本行政区域的水资源综合规划，报本级人民政府批准后实施", .require⟩
theorem cases_a9d4d3f23301_6 : Cases norm_a9d4d3f23301_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府水行政主管部门应当会同生态环境部门和有关部门，根据水功能区及相应的水质标准，编制本市水资源保护规划，报市人民政府批准后实施。 -/
def norm_a9d4d3f23301_7 : Norm := ⟨"市人民政府水行政主管部门", "会同生态环境部门和有关部门，根据水功能区及相应的水质标准，编制本市水资源保护规划，报市人民政府批准后实施", .require⟩
theorem cases_a9d4d3f23301_7 : Cases norm_a9d4d3f23301_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　用水单位应当采取循环用水、一水多用、综合利用及废水处理回用等措施，降低用水单耗，提高水的重复利用率。 -/
def norm_a9d4d3f23301_23 : Norm := ⟨"用水单位", "采取循环用水、一水多用、综合利用及废水处理回用等措施，降低用水单耗，提高水的重复利用率", .require⟩
theorem cases_a9d4d3f23301_23 : Cases norm_a9d4d3f23301_23 .aligned .opposed := obligation _ _

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
-/
/- 原文节选　第九条　市人民政府应当将汉魏故城的保护和管理纳入国民经济和社会发展规划，编制汉魏故城保护规划并将其纳入本市土地利用和城市总体规划。 -/
def norm_2788ff0531ad_9 : Norm := ⟨"市人民政府", "将汉魏故城的保护和管理纳入国民经济和社会发展规划，编制汉魏故城保护规划并将其纳入本市土地利用和城市总体规划", .require⟩
theorem cases_2788ff0531ad_9 : Cases norm_2788ff0531ad_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当将汉魏故城保护经费列入市财政年度预算，并及时拨付。 -/
def norm_2788ff0531ad_14 : Norm := ⟨"市人民政府", "将汉魏故城保护经费列入市财政年度预算，并及时拨付", .require⟩
theorem cases_2788ff0531ad_14 : Cases norm_2788ff0531ad_14 .aligned .opposed := obligation _ _

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
-/
/- 原文节选　第四条　市人民政府应当加强对公园保护管理工作的领导，建立联席会议制度，协调解决公园规划、建设、保护、管理工作中存在的问题。 -/
def norm_2c8faa8e105d_4 : Norm := ⟨"市人民政府", "加强对公园保护管理工作的领导，建立联席会议制度，协调解决公园规划、建设、保护、管理工作中存在的问题", .require⟩
theorem cases_2c8faa8e105d_4 : Cases norm_2c8faa8e105d_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当将公园的规划、建设、保护和管理纳入国民经济和社会发展规划，保障公园建设和管理所需的经费。 -/
def norm_2c8faa8e105d_6 : Norm := ⟨"市人民政府", "将公园的规划、建设、保护和管理纳入国民经济和社会发展规划，保障公园建设和管理所需的经费", .require⟩
theorem cases_2c8faa8e105d_6 : Cases norm_2c8faa8e105d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得侵占公园用地或者擅自改变其使用性质。 -/
def norm_2c8faa8e105d_10 : Norm := ⟨"任何单位和个人", "侵占公园用地或者擅自改变其使用性质", .forbid⟩
theorem cases_2c8faa8e105d_10 : Cases norm_2c8faa8e105d_10 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　公园管理机构应当根据公园范围设置界桩和公告牌。 -/
def norm_2c8faa8e105d_23 : Norm := ⟨"公园管理机构", "根据公园范围设置界桩和公告牌", .require⟩
theorem cases_2c8faa8e105d_23 : Cases norm_2c8faa8e105d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得向公园内排放烟尘、有毒有害气体、污废水，倾倒杂物、垃圾、工程渣土等废弃物及其他污染物。 -/
def norm_2c8faa8e105d_25 : Norm := ⟨"任何单位和个人", "向公园内排放烟尘、有毒有害气体、污废水，倾倒杂物、垃圾、工程渣土等废弃物及其他污染物", .forbid⟩
theorem cases_2c8faa8e105d_25 : Cases norm_2c8faa8e105d_25 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　市园林行政主管部门应当建立监督机制，向社会公布受理投诉、举报的电话，接受社会公众和新闻媒体的监督。 -/
def norm_2c8faa8e105d_31 : Norm := ⟨"市园林行政主管部门", "建立监督机制，向社会公布受理投诉、举报的电话，接受社会公众和新闻媒体的监督", .require⟩
theorem cases_2c8faa8e105d_31 : Cases norm_2c8faa8e105d_31 .aligned .opposed := obligation _ _

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
-/
/- 原文节选　第五条　市和相关县级人民政府应当加强本行政区域内洛阳三彩保护与发展工作的组织领导，将洛阳三彩保护与发展纳入国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_5bb76533898f_5 : Norm := ⟨"市和相关县级人民政府", "加强本行政区域内洛阳三彩保护与发展工作的组织领导，将洛阳三彩保护与发展纳入国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_5bb76533898f_5 : Cases norm_5bb76533898f_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　洛阳三彩相关行业协会应当加强行业指导和行业自律，参与制定行业标准，规范经营行为，调解行业内部争议，维护会员合法权益，组织开展洛阳三彩技艺交流、产品展览展示等活动，促进行业健康发展。 -/
def norm_5bb76533898f_7 : Norm := ⟨"洛阳三彩相关行业协会", "加强行业指导和行业自律，参与制定行业标准，规范经营行为，调解行业内部争议，维护会员合法权益，组织开展洛阳三彩技艺交流、产品展览展示等活动，促进行业健康发展", .require⟩
theorem cases_5bb76533898f_7 : Cases norm_5bb76533898f_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和相关县级人民政府应当加强对洛阳三彩文化的保护与传承，在研究、创作、宣传、展示、交流等方面制定扶持政策。 -/
def norm_5bb76533898f_9 : Norm := ⟨"市和相关县级人民政府", "加强对洛阳三彩文化的保护与传承，在研究、创作、宣传、展示、交流等方面制定扶持政策", .require⟩
theorem cases_5bb76533898f_9 : Cases norm_5bb76533898f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和相关县级人民政府应当根据洛阳三彩文化传承特点和区域功能定位，规划建设保护区域。 -/
def norm_5bb76533898f_10 : Norm := ⟨"市和相关县级人民政府", "根据洛阳三彩文化传承特点和区域功能定位，规划建设保护区域", .require⟩
theorem cases_5bb76533898f_10 : Cases norm_5bb76533898f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市和相关县级人民政府应当开展洛阳三彩文化资源普查，并建立洛阳三彩文化资源保护名录制度。 -/
def norm_5bb76533898f_11 : Norm := ⟨"市和相关县级人民政府", "开展洛阳三彩文化资源普查，并建立洛阳三彩文化资源保护名录制度", .require⟩
theorem cases_5bb76533898f_11 : Cases norm_5bb76533898f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市和相关县级人民政府应当根据洛阳三彩文化保护传承利用工作需要，加强洛阳三彩文化博物馆和传承场所等文化设施建设，开展馆藏文物和传承技艺数字化展示，依托人工智能等新科技建立线上展示平台。 -/
def norm_5bb76533898f_16 : Norm := ⟨"市和相关县级人民政府", "根据洛阳三彩文化保护传承利用工作需要，加强洛阳三彩文化博物馆和传承场所等文化设施建设，开展馆藏文物和传承技艺数字化展示，依托人工智能等新科技建立线上展示平台", .require⟩
theorem cases_5bb76533898f_16 : Cases norm_5bb76533898f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市和相关县级人民政府应当制定洛阳三彩产业高质量发展措施，优化洛阳三彩产业布局，支持洛阳三彩产业园区、原材料储备基地、技术创新研发基地等建设，发展衍生产业，培育发展洛阳三彩产业新质生产力。 -/
def norm_5bb76533898f_18 : Norm := ⟨"市和相关县级人民政府", "制定洛阳三彩产业高质量发展措施，优化洛阳三彩产业布局，支持洛阳三彩产业园区、原材料储备基地、技术创新研发基地等建设，发展衍生产业，培育发展洛阳三彩产业新质生产力", .require⟩
theorem cases_5bb76533898f_18 : Cases norm_5bb76533898f_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市和相关县级人民政府应当支持企业开发、使用环保可持续的新型原材料，替代传统材料，减少资源消耗。 -/
def norm_5bb76533898f_19 : Norm := ⟨"市和相关县级人民政府", "支持企业开发、使用环保可持续的新型原材料，替代传统材料，减少资源消耗", .require⟩
theorem cases_5bb76533898f_19 : Cases norm_5bb76533898f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市市场监督管理部门应当会同行业协会、企业推动洛阳三彩产品制作标准的制定、完善和实施，建立、完善洛阳三彩产品生产技术规范和管理规范，监督指导生产单位和个人按照技术规范要求和质量技术标准规范生产洛阳三彩产品。 -/
def norm_5bb76533898f_22 : Norm := ⟨"市市场监督管理部门", "会同行业协会、企业推动洛阳三彩产品制作标准的制定、完善和实施，建立、完善洛阳三彩产品生产技术规范和管理规范，监督指导生产单位和个人按照技术规范要求和质量技术标准规范生产洛阳三彩产品", .require⟩
theorem cases_5bb76533898f_22 : Cases norm_5bb76533898f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市和相关县级人民政府应当加强洛阳三彩知识产权的保护工作，引导、鼓励和支持洛阳三彩企业申请注册商标，保护创新性制作工艺、技艺和器型设计等方面的专利权、著作权，依法查处侵害企业知识产权的行为。 -/
def norm_5bb76533898f_23 : Norm := ⟨"市和相关县级人民政府", "加强洛阳三彩知识产权的保护工作，引导、鼓励和支持洛阳三彩企业申请注册商标，保护创新性制作工艺、技艺和器型设计等方面的专利权、著作权，依法查处侵害企业知识产权的行为", .require⟩
theorem cases_5bb76533898f_23 : Cases norm_5bb76533898f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市和相关县级人民政府应当支持洛阳三彩相关地理标志保护申请，支持围绕地理标志保护开展产品技术标准制定、产品质量管控等知识产权规范管理工作。 -/
def norm_5bb76533898f_24 : Norm := ⟨"市和相关县级人民政府", "支持洛阳三彩相关地理标志保护申请，支持围绕地理标志保护开展产品技术标准制定、产品质量管控等知识产权规范管理工作", .require⟩
theorem cases_5bb76533898f_24 : Cases norm_5bb76533898f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和相关县级人民政府应当在规划和建设中结合实际建设洛阳三彩商贸市集、集中交易消费场所，打造洛阳三彩沉浸式体验消费集聚区，促进洛阳三彩文旅融合发展。 -/
def norm_5bb76533898f_25 : Norm := ⟨"市和相关县级人民政府", "在规划和建设中结合实际建设洛阳三彩商贸市集、集中交易消费场所，打造洛阳三彩沉浸式体验消费集聚区，促进洛阳三彩文旅融合发展", .require⟩
theorem cases_5bb76533898f_25 : Cases norm_5bb76533898f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市和相关县级人民政府应当在规划和建设中彰显洛阳三彩文化特色元素，支持开发具有洛阳三彩特色的项目，将三彩小镇、三彩陶艺村等特色小镇和洛阳三彩主题商业街区、博物馆、企业、研学基地等纳入市、县全域旅游地图，开设旅游线路。 -/
def norm_5bb76533898f_26 : Norm := ⟨"市和相关县级人民政府", "在规划和建设中彰显洛阳三彩文化特色元素，支持开发具有洛阳三彩特色的项目，将三彩小镇、三彩陶艺村等特色小镇和洛阳三彩主题商业街区、博物馆、企业、研学基地等纳入市、县全域旅游地图，开设旅游线路", .require⟩
theorem cases_5bb76533898f_26 : Cases norm_5bb76533898f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市和相关县级人民政府应当监督、引导和推动洛阳三彩企业依法履行生态环境保护主体责任。 -/
def norm_5bb76533898f_27 : Norm := ⟨"市和相关县级人民政府", "监督、引导和推动洛阳三彩企业依法履行生态环境保护主体责任", .require⟩
theorem cases_5bb76533898f_27 : Cases norm_5bb76533898f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市和相关县级人民政府应当在政策优惠、资金投入和基础设施建设等方面给予洛阳三彩文化和产业项目支持和保障，推动洛阳三彩文化和产业高质量发展。 -/
def norm_5bb76533898f_28 : Norm := ⟨"市和相关县级人民政府", "在政策优惠、资金投入和基础设施建设等方面给予洛阳三彩文化和产业项目支持和保障，推动洛阳三彩文化和产业高质量发展", .require⟩
theorem cases_5bb76533898f_28 : Cases norm_5bb76533898f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当设立专项资金，用于洛阳三彩保护与发展工作，发挥财政资金带动社会投资等作用。 -/
def norm_5bb76533898f_29 : Norm := ⟨"市人民政府", "设立专项资金，用于洛阳三彩保护与发展工作，发挥财政资金带动社会投资等作用", .require⟩
theorem cases_5bb76533898f_29 : Cases norm_5bb76533898f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市和相关县级人民政府应当制定、完善洛阳三彩人才培养、引进政策，通过项目合作、实践基地、学术交流等方式培养和引进高层次、技能型人才。 -/
def norm_5bb76533898f_31 : Norm := ⟨"市和相关县级人民政府", "制定、完善洛阳三彩人才培养、引进政策，通过项目合作、实践基地、学术交流等方式培养和引进高层次、技能型人才", .require⟩
theorem cases_5bb76533898f_31 : Cases norm_5bb76533898f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人力资源和社会保障等部门应当健全人才评价标准，规范洛阳三彩从艺人员职业技能等级、专业技术职务任职资格等认定、评审工作。 -/
def norm_5bb76533898f_32 : Norm := ⟨"市人力资源和社会保障等部门", "健全人才评价标准，规范洛阳三彩从艺人员职业技能等级、专业技术职务任职资格等认定、评审工作", .require⟩
theorem cases_5bb76533898f_32 : Cases norm_5bb76533898f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市和相关县级人民政府应当加强洛阳三彩保护与发展工作的监督检查。 -/
def norm_5bb76533898f_33 : Norm := ⟨"市和相关县级人民政府", "加强洛阳三彩保护与发展工作的监督检查", .require⟩
theorem cases_5bb76533898f_33 : Cases norm_5bb76533898f_33 .aligned .opposed := obligation _ _

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
-/
/- 原文节选　第六条　牡丹行业协会应当加强行业自律和人才培养，规范行业行为，引导行业生产经营主体公平参与市场竞争，推动洛阳牡丹及其相关产业健康有序发展。 -/
def norm_7028c42ba2d4_6 : Norm := ⟨"牡丹行业协会", "加强行业自律和人才培养，规范行业行为，引导行业生产经营主体公平参与市场竞争，推动洛阳牡丹及其相关产业健康有序发展", .require⟩
theorem cases_7028c42ba2d4_6 : Cases norm_7028c42ba2d4_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市林业部门应当建立濒危品种、珍稀品种、特色植株、野生植株以及四十年以上株龄牡丹等档案，制定分类保护措施。 -/
def norm_7028c42ba2d4_11 : Norm := ⟨"市林业部门", "建立濒危品种、珍稀品种、特色植株、野生植株以及四十年以上株龄牡丹等档案，制定分类保护措施", .require⟩
theorem cases_7028c42ba2d4_11 : Cases norm_7028c42ba2d4_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　商务部门应当支持电子商务与牡丹产业深度融合，改造传统营销渠道，推动牡丹交易线上线下融合发展。 -/
def norm_7028c42ba2d4_26 : Norm := ⟨"商务部门", "支持电子商务与牡丹产业深度融合，改造传统营销渠道，推动牡丹交易线上线下融合发展", .require⟩
theorem cases_7028c42ba2d4_26 : Cases norm_7028c42ba2d4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当开发推广牡丹文化旅游项目，推动牡丹文化的展示、宣传和对外交流，持续提高“中国洛阳牡丹文化节”国际知名度。 -/
def norm_7028c42ba2d4_29 : Norm := ⟨"市人民政府", "开发推广牡丹文化旅游项目，推动牡丹文化的展示、宣传和对外交流，持续提高“中国洛阳牡丹文化节”国际知名度", .require⟩
theorem cases_7028c42ba2d4_29 : Cases norm_7028c42ba2d4_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市文化广电和旅游部门应当加强洛阳牡丹相关非物质文化遗产的保护、传承和发展工作，对列入非物质文化遗产名录的项目或者代表性传承人给予保护、奖励。 -/
def norm_7028c42ba2d4_31 : Norm := ⟨"市文化广电和旅游部门", "加强洛阳牡丹相关非物质文化遗产的保护、传承和发展工作，对列入非物质文化遗产名录的项目或者代表性传承人给予保护、奖励", .require⟩
theorem cases_7028c42ba2d4_31 : Cases norm_7028c42ba2d4_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市文物部门应当加大对洛阳牡丹元素相关文物藏品的征集力度，丰富博物馆的馆藏，全方位、多角度展示洛阳牡丹文物藏品，传承弘扬洛阳牡丹历史文化。 -/
def norm_7028c42ba2d4_32 : Norm := ⟨"市文物部门", "加大对洛阳牡丹元素相关文物藏品的征集力度，丰富博物馆的馆藏，全方位、多角度展示洛阳牡丹文物藏品，传承弘扬洛阳牡丹历史文化", .require⟩
theorem cases_7028c42ba2d4_32 : Cases norm_7028c42ba2d4_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　相关部门和单位应当加强对洛阳牡丹农耕文化遗产、文物、民俗实物、牡丹书画、牡丹雕刻、诗词典籍、民间传说等的挖掘、征集、整理、保护、研究和展示工作。 -/
def norm_7028c42ba2d4_33 : Norm := ⟨"相关部门和单位", "加强对洛阳牡丹农耕文化遗产、文物、民俗实物、牡丹书画、牡丹雕刻、诗词典籍、民间传说等的挖掘、征集、整理、保护、研究和展示工作", .require⟩
theorem cases_7028c42ba2d4_33 : Cases norm_7028c42ba2d4_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当出台激励措施，引导社会资本加大牡丹种植、加工、流通、科研、文化传承等方面资金投入。 -/
def norm_7028c42ba2d4_42 : Norm := ⟨"市人民政府", "出台激励措施，引导社会资本加大牡丹种植、加工、流通、科研、文化传承等方面资金投入", .require⟩
theorem cases_7028c42ba2d4_42 : Cases norm_7028c42ba2d4_42 .aligned .opposed := obligation _ _

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
-/
/- 原文节选　第二十一条　管道燃气经营企业应当每年至少对燃气用户免费进行一次入户安全检查，建立完整的检查档案。 -/
def norm_615ac503356b_21 : Norm := ⟨"管道燃气经营企业", "每年至少对燃气用户免费进行一次入户安全检查，建立完整的检查档案", .require⟩
theorem cases_615ac503356b_21 : Cases norm_615ac503356b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气管理部门应当建立监督管理制度，对燃气经营企业的经营活动、服务情况、安全管理等状况进行年度考核评价，并向社会公布，督促燃气经营企业对存在的问题进行限期整改。 -/
def norm_615ac503356b_23 : Norm := ⟨"燃气管理部门", "建立监督管理制度，对燃气经营企业的经营活动、服务情况、安全管理等状况进行年度考核评价，并向社会公布，督促燃气经营企业对存在的问题进行限期整改", .require⟩
theorem cases_615ac503356b_23 : Cases norm_615ac503356b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　管道燃气经营企业应当在批准的供气区域内向符合用气条件的单位和个人提供供气服务，并与燃气用户依法签订供用气合同，明确双方的权利和义务,落实用户服务制度，并建立健全用户档案，保证安全稳定供气。 -/
def norm_615ac503356b_25 : Norm := ⟨"管道燃气经营企业", "在批准的供气区域内向符合用气条件的单位和个人提供供气服务，并与燃气用户依法签订供用气合同，明确双方的权利和义务,落实用户服务制度，并建立健全用户档案，保证安全稳定供气", .require⟩
theorem cases_615ac503356b_25 : Cases norm_615ac503356b_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气经营企业应当建立安全责任制，定期对燃气设施进行巡查、检测、维护、更新和改造，并及时消除安全隐患。 -/
def norm_615ac503356b_32 : Norm := ⟨"燃气经营企业", "建立安全责任制，定期对燃气设施进行巡查、检测、维护、更新和改造，并及时消除安全隐患", .require⟩
theorem cases_615ac503356b_32 : Cases norm_615ac503356b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　燃气经营企业应当委托有相应资质的安全评价机构，对燃气设施和安全生产条件每三年进行一次安全评价，并将安全评价报告报燃气管理部门备案。 -/
def norm_615ac503356b_33 : Norm := ⟨"燃气经营企业", "委托有相应资质的安全评价机构，对燃气设施和安全生产条件每三年进行一次安全评价，并将安全评价报告报燃气管理部门备案", .require⟩
theorem cases_615ac503356b_33 : Cases norm_615ac503356b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　燃气经营企业应当按照规定在燃气设施所在地、地下燃气管道上方及地面和重要燃气设施的显著位置设置明显的安全警示标志。 -/
def norm_615ac503356b_36 : Norm := ⟨"燃气经营企业", "按照规定在燃气设施所在地、地下燃气管道上方及地面和重要燃气设施的显著位置设置明显的安全警示标志", .require⟩
theorem cases_615ac503356b_36 : Cases norm_615ac503356b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　燃气管理部门应当会同有关部门制定燃气安全事故应急预案，明确应急机构的组成、职责、应急行动方案等内容，报同级人民政府批准。 -/
def norm_615ac503356b_38 : Norm := ⟨"燃气管理部门", "会同有关部门制定燃气安全事故应急预案，明确应急机构的组成、职责、应急行动方案等内容，报同级人民政府批准", .require⟩
theorem cases_615ac503356b_38 : Cases norm_615ac503356b_38 .aligned .opposed := obligation _ _

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
-/
/- 原文节选　第十五条　节约用水管理机构应当将年度用水计划指标及调整情况向社会公开，接受社会监督。 -/
def norm_e0e9044255aa_15 : Norm := ⟨"节约用水管理机构", "将年度用水计划指标及调整情况向社会公开，接受社会监督", .require⟩
theorem cases_e0e9044255aa_15 : Cases norm_e0e9044255aa_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　计划用水单位应当制定节约用水措施，建立节约用水管理制度，做好用水记录和统计台帐，加强对用水状况的日常管理，按月向节约用水管理机构报送节水统计报表。 -/
def norm_e0e9044255aa_18 : Norm := ⟨"计划用水单位", "制定节约用水措施，建立节约用水管理制度，做好用水记录和统计台帐，加强对用水状况的日常管理，按月向节约用水管理机构报送节水统计报表", .require⟩
theorem cases_e0e9044255aa_18 : Cases norm_e0e9044255aa_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　用水单位应当经常对用水设施、设备进行检修保养，减少水的漏损量。 -/
def norm_e0e9044255aa_30 : Norm := ⟨"用水单位", "经常对用水设施、设备进行检修保养，减少水的漏损量", .require⟩
theorem cases_e0e9044255aa_30 : Cases norm_e0e9044255aa_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　水行政主管部门应当督促、指导用水量超出下达年度用水计划百分之三十以上的计划用水单位进行水平衡测试，查找超量原因，制定节约用水方案和措施。 -/
def norm_e0e9044255aa_33 : Norm := ⟨"水行政主管部门", "督促、指导用水量超出下达年度用水计划百分之三十以上的计划用水单位进行水平衡测试，查找超量原因，制定节约用水方案和措施", .require⟩
theorem cases_e0e9044255aa_33 : Cases norm_e0e9044255aa_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　供水企业应当加强供水管网的检查、维护，并向社会公布抢修电话。 -/
def norm_e0e9044255aa_34 : Norm := ⟨"供水企业", "加强供水管网的检查、维护，并向社会公布抢修电话", .require⟩
theorem cases_e0e9044255aa_34 : Cases norm_e0e9044255aa_34 .aligned .opposed := obligation _ _

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
-/
/- 原文节选　第二十一条　农业机械管理部门应当和公安机关交通管理部门建立拖拉机以及驾驶人的登记、检验、考试、发证、交通违法和交通事故处理等信息互通机制。 -/
def norm_1a070ede4f66_21 : Norm := ⟨"农业机械管理部门", "和公安机关交通管理部门建立拖拉机以及驾驶人的登记、检验、考试、发证、交通违法和交通事故处理等信息互通机制", .require⟩
theorem cases_1a070ede4f66_21 : Cases norm_1a070ede4f66_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　教育行政管理部门应当督促学校、幼儿园加强学生和学龄前儿童的交通安全教育，严格校车安全管理，落实交通安全责任。 -/
def norm_1a070ede4f66_33 : Norm := ⟨"教育行政管理部门", "督促学校、幼儿园加强学生和学龄前儿童的交通安全教育，严格校车安全管理，落实交通安全责任", .require⟩
theorem cases_1a070ede4f66_33 : Cases norm_1a070ede4f66_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市公安机关交通管理部门应当与市保险监督管理机构建立信息共享交换机制，在依法保护公民隐私和确保信息安全的基础上，交换机动车基本信息、交通事故处理信息、交通违法信息和机动车保险数据。 -/
def norm_1a070ede4f66_41 : Norm := ⟨"市公安机关交通管理部门", "与市保险监督管理机构建立信息共享交换机制，在依法保护公民隐私和确保信息安全的基础上，交换机动车基本信息、交通事故处理信息、交通违法信息和机动车保险数据", .require⟩
theorem cases_1a070ede4f66_41 : Cases norm_1a070ede4f66_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　公安机关交通管理部门应当及时发布路况信息和道路交通拥堵预警，引导交通出行，疏解道路交通拥堵。 -/
def norm_1a070ede4f66_42 : Norm := ⟨"公安机关交通管理部门", "及时发布路况信息和道路交通拥堵预警，引导交通出行，疏解道路交通拥堵", .require⟩
theorem cases_1a070ede4f66_42 : Cases norm_1a070ede4f66_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　公安机关交通管理部门应当推行行政指导，公开办事制度和办事程序，建立执法质量考核评议和执法过错追究制度，加强对交通警察执法活动的监督，防止和纠正道路交通执法中的违法违纪行为。 -/
def norm_1a070ede4f66_46 : Norm := ⟨"公安机关交通管理部门", "推行行政指导，公开办事制度和办事程序，建立执法质量考核评议和执法过错追究制度，加强对交通警察执法活动的监督，防止和纠正道路交通执法中的违法违纪行为", .require⟩
theorem cases_1a070ede4f66_46 : Cases norm_1a070ede4f66_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　公安机关交通管理部门应当公开举报电话，接受社会和公民的监督。 -/
def norm_1a070ede4f66_48 : Norm := ⟨"公安机关交通管理部门", "公开举报电话，接受社会和公民的监督", .require⟩
theorem cases_1a070ede4f66_48 : Cases norm_1a070ede4f66_48 .aligned .opposed := obligation _ _

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
-/
/- 原文节选　第五条　市人民政府应当加强对邙山陵墓群保护工作的领导。 -/
def norm_662c775b5d3c_5 : Norm := ⟨"市人民政府", "加强对邙山陵墓群保护工作的领导", .require⟩
theorem cases_662c775b5d3c_5 : Cases norm_662c775b5d3c_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当将邙山陵墓群的保护纳入国民经济和社会发展规划，编制邙山陵墓群保护规划，并将其纳入本市土地利用规划和城市总体规划。 -/
def norm_662c775b5d3c_6 : Norm := ⟨"市人民政府", "将邙山陵墓群的保护纳入国民经济和社会发展规划，编制邙山陵墓群保护规划，并将其纳入本市土地利用规划和城市总体规划", .require⟩
theorem cases_662c775b5d3c_6 : Cases norm_662c775b5d3c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府和邙山陵墓群所在地的县级人民政府应当将邙山陵墓群保护经费列入本级财政年度预算，并及时拨付。 -/
def norm_662c775b5d3c_7 : Norm := ⟨"市人民政府和邙山陵墓群所在地的县级人民政府", "将邙山陵墓群保护经费列入本级财政年度预算，并及时拨付", .require⟩
theorem cases_662c775b5d3c_7 : Cases norm_662c775b5d3c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市文物行政部门应当在邙山陵墓群重要墓葬和遗址、保护范围、建设控制地带设立保护标志、界桩等保护设施。 -/
def norm_662c775b5d3c_13 : Norm := ⟨"市文物行政部门", "在邙山陵墓群重要墓葬和遗址、保护范围、建设控制地带设立保护标志、界桩等保护设施", .require⟩
theorem cases_662c775b5d3c_13 : Cases norm_662c775b5d3c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　邙山陵墓群所在地的各级人民政府应当合理利用邙山陵墓群文物资源，积极发展文化事业、文化产业、文化旅游业，促进经济社会协调发展。 -/
def norm_662c775b5d3c_19 : Norm := ⟨"邙山陵墓群所在地的各级人民政府", "合理利用邙山陵墓群文物资源，积极发展文化事业、文化产业、文化旅游业，促进经济社会协调发展", .require⟩
theorem cases_662c775b5d3c_19 : Cases norm_662c775b5d3c_19 .aligned .opposed := obligation _ _

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
-/
/- 原文节选　第七条　市人民政府应当建立陆浑水库饮用水水源保护的投入和补偿机制，将饮用水水源地保护经费纳入本级财政预算，设立水源涵养林、水土保持林、环境综合治理等专项资金。 -/
def norm_3cf0aa85e823_7 : Norm := ⟨"市人民政府", "建立陆浑水库饮用水水源保护的投入和补偿机制，将饮用水水源地保护经费纳入本级财政预算，设立水源涵养林、水土保持林、环境综合治理等专项资金", .require⟩
theorem cases_3cf0aa85e823_7 : Cases norm_3cf0aa85e823_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市生态环境主管部门应当会同其他有关部门和嵩县、栾川县人民政府编制陆浑水库饮用水水源生态环境保护总体方案，报市人民政府批准并公布实施。 -/
def norm_3cf0aa85e823_10 : Norm := ⟨"市生态环境主管部门", "会同其他有关部门和嵩县、栾川县人民政府编制陆浑水库饮用水水源生态环境保护总体方案，报市人民政府批准并公布实施", .require⟩
theorem cases_3cf0aa85e823_10 : Cases norm_3cf0aa85e823_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市生态环境主管部门应当依据国家技术规范，对陆浑水库和汇入水库的河流断面的水质状况进行监测，监测情况定期向社会公开。 -/
def norm_3cf0aa85e823_17 : Norm := ⟨"市生态环境主管部门", "依据国家技术规范，对陆浑水库和汇入水库的河流断面的水质状况进行监测，监测情况定期向社会公开", .require⟩
theorem cases_3cf0aa85e823_17 : Cases norm_3cf0aa85e823_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府卫生健康部门应当对陆浑水库饮用水水源水质进行定期检测，并制订水库饮用水污染突发公共卫生事件应急预案，报市人民政府批准。 -/
def norm_3cf0aa85e823_20 : Norm := ⟨"市人民政府卫生健康部门", "对陆浑水库饮用水水源水质进行定期检测，并制订水库饮用水污染突发公共卫生事件应急预案，报市人民政府批准", .require⟩
theorem cases_3cf0aa85e823_20 : Cases norm_3cf0aa85e823_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　陆浑水库饮用水供水单位应当做好取水口和出水口的水质检测，并定期向有关部门报送供水水质检测资料。 -/
def norm_3cf0aa85e823_21 : Norm := ⟨"陆浑水库饮用水供水单位", "做好取水口和出水口的水质检测，并定期向有关部门报送供水水质检测资料", .require⟩
theorem cases_3cf0aa85e823_21 : Cases norm_3cf0aa85e823_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　嵩县人民政府应当制订陆浑水库饮用水水源保护区、伊河嵩县段突发生态环境事件应急预案并按照规定备案，做好应急准备和演练工作。 -/
def norm_3cf0aa85e823_22 : Norm := ⟨"嵩县人民政府", "制订陆浑水库饮用水水源保护区、伊河嵩县段突发生态环境事件应急预案并按照规定备案，做好应急准备和演练工作", .require⟩
theorem cases_3cf0aa85e823_22 : Cases norm_3cf0aa85e823_22 .aligned .opposed := obligation _ _

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
-/
/- 原文节选　第九条　市人民政府应当将隋唐洛阳城遗址的保护和管理纳入国民经济和社会发展规划，编制隋唐洛阳城遗址保护规划并将其纳入本市土地利用规划和城乡总体规划。 -/
def norm_8c0e0afa0314_9 : Norm := ⟨"市人民政府", "将隋唐洛阳城遗址的保护和管理纳入国民经济和社会发展规划，编制隋唐洛阳城遗址保护规划并将其纳入本市土地利用规划和城乡总体规划", .require⟩
theorem cases_8c0e0afa0314_9 : Cases norm_8c0e0afa0314_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市文物行政部门应当对隋唐洛阳城重要遗址、遗址保护范围和建设控制地带设立保护标志、界桩等保护设施并予以公示。 -/
def norm_8c0e0afa0314_10 : Norm := ⟨"市文物行政部门", "对隋唐洛阳城重要遗址、遗址保护范围和建设控制地带设立保护标志、界桩等保护设施并予以公示", .require⟩
theorem cases_8c0e0afa0314_10 : Cases norm_8c0e0afa0314_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当将隋唐洛阳城遗址保护经费列入市财政年度预算，并随着财政收入的增长而增加。 -/
def norm_8c0e0afa0314_17 : Norm := ⟨"市人民政府", "将隋唐洛阳城遗址保护经费列入市财政年度预算，并随着财政收入的增长而增加", .require⟩
theorem cases_8c0e0afa0314_17 : Cases norm_8c0e0afa0314_17 .aligned .opposed := obligation _ _

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
-/
/- 原文节选　第二十六条　热经营企业应当建立供热智能管理平台，在线监测和调节热源、供热管网、换热站等供热设施的相关参数，完善用户查询、预约、投诉、交费等操作系统，提高供热服务水平。 -/
def norm_1a591a385af0_26 : Norm := ⟨"热经营企业", "建立供热智能管理平台，在线监测和调节热源、供热管网、换热站等供热设施的相关参数，完善用户查询、预约、投诉、交费等操作系统，提高供热服务水平", .require⟩
theorem cases_1a591a385af0_26 : Cases norm_1a591a385af0_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　供热行政主管部门应当建立、健全供热督导、监管制度，对热经营企业的运营活动进行定期检查、考核。 -/
def norm_1a591a385af0_40 : Norm := ⟨"供热行政主管部门", "建立、健全供热督导、监管制度，对热经营企业的运营活动进行定期检查、考核", .require⟩
theorem cases_1a591a385af0_40 : Cases norm_1a591a385af0_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　供热行政主管部门应当建立供热信息监管平台，对供热项目的建设、供热企业运营情况、供热设施运行情况实行实时远程监测，实现供热信息共享和网络化监督管理。 -/
def norm_1a591a385af0_41 : Norm := ⟨"供热行政主管部门", "建立供热信息监管平台，对供热项目的建设、供热企业运营情况、供热设施运行情况实行实时远程监测，实现供热信息共享和网络化监督管理", .require⟩
theorem cases_1a591a385af0_41 : Cases norm_1a591a385af0_41 .aligned .opposed := obligation _ _

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
-/
/- 原文节选　第三条　本市各级人民政府应当依法保障公民行使集会、游行、示威的权利。 -/
def norm_75a7336ad78d_3 : Norm := ⟨"本市各级人民政府", "依法保障公民行使集会、游行、示威的权利", .require⟩
theorem cases_75a7336ad78d_3 : Cases norm_75a7336ad78d_3 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　国家机关工作人员不得组织或者参加违背有关法律、法规规定的国家机关工作人员职责、义务的集会、游行、示威。 -/
def norm_75a7336ad78d_15 : Norm := ⟨"国家机关工作人员", "组织或者参加违背有关法律、法规规定的国家机关工作人员职责、义务的集会、游行、示威", .forbid⟩
theorem cases_75a7336ad78d_15 : Cases norm_75a7336ad78d_15 .opposed .aligned := prohibition _ _

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
-/
/- 原文节选　第六条　文化主管部门应当组织编制本行政区域内非物质文化遗产保护规划，报本级人民政府批准后实施，并报上一级人民政府文化主管部门备案。 -/
def norm_aef6dd94e169_6 : Norm := ⟨"文化主管部门", "组织编制本行政区域内非物质文化遗产保护规划，报本级人民政府批准后实施，并报上一级人民政府文化主管部门备案", .require⟩
theorem cases_aef6dd94e169_6 : Cases norm_aef6dd94e169_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　文化主管部门应当每二年对本级非物质文化遗产代表性项目的保护情况进行评估。 -/
def norm_aef6dd94e169_20 : Norm := ⟨"文化主管部门", "每二年对本级非物质文化遗产代表性项目的保护情况进行评估", .require⟩
theorem cases_aef6dd94e169_20 : Cases norm_aef6dd94e169_20 .aligned .opposed := obligation _ _

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
-/
/- 原文节选　第八条　市人民政府应当依法加强对龙门石窟和龙门景区的保护和管理，并将其纳入国民经济和社会发展规划。 -/
def norm_6b80aebe99ad_8 : Norm := ⟨"市人民政府", "依法加强对龙门石窟和龙门景区的保护和管理，并将其纳入国民经济和社会发展规划", .require⟩
theorem cases_6b80aebe99ad_8 : Cases norm_6b80aebe99ad_8 .aligned .opposed := obligation _ _

end LocalLaw.Duty

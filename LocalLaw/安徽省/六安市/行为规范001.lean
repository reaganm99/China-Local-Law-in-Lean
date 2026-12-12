import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
-/
/- 原文节选　第十二条　市住房和城乡建设部门应当会同有关部门，对受特殊地质、特殊工程类型等因素约束，不能落实海绵城市管控指标的项目，依法拟定海绵城市建设豁免清单，报市人民政府批准并公布。 -/
def norm_f5a665315370_12 : Norm := ⟨"市住房和城乡建设部门", "会同有关部门，对受特殊地质、特殊工程类型等因素约束，不能落实海绵城市管控指标的项目，依法拟定海绵城市建设豁免清单，报市人民政府批准并公布", .require⟩
theorem cases_f5a665315370_12 : Cases norm_f5a665315370_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建设单位应当在设计、施工、工程监理等招标文件和合同中明确建设项目海绵城市设施建设的具体内容、标准、技术规范，并组织设计、施工、工程监理等参建单位予以落实。 -/
def norm_f5a665315370_14 : Norm := ⟨"建设单位", "在设计、施工、工程监理等招标文件和合同中明确建设项目海绵城市设施建设的具体内容、标准、技术规范，并组织设计、施工、工程监理等参建单位予以落实", .require⟩
theorem cases_f5a665315370_14 : Cases norm_f5a665315370_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　设计单位应当按照海绵城市建设技术标准和规范，开展规划方案设计、初步设计和施工图设计，编制海绵城市专篇。 -/
def norm_f5a665315370_15 : Norm := ⟨"设计单位", "按照海绵城市建设技术标准和规范，开展规划方案设计、初步设计和施工图设计，编制海绵城市专篇", .require⟩
theorem cases_f5a665315370_15 : Cases norm_f5a665315370_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　工程监理单位应当履行海绵城市设施施工监理职责，重点做好地下管网、调蓄设施等隐蔽工程的质量检查和记录，以及海绵城市设施原材料的见证取样检测。 -/
def norm_f5a665315370_17 : Norm := ⟨"工程监理单位", "履行海绵城市设施施工监理职责，重点做好地下管网、调蓄设施等隐蔽工程的质量检查和记录，以及海绵城市设施原材料的见证取样检测", .require⟩
theorem cases_f5a665315370_17 : Cases norm_f5a665315370_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　住房和城乡建设部门应当建立海绵城市信息管理系统，实现海绵城市监测数据的融合应用，提升海绵城市建设和管理信息化水平。 -/
def norm_f5a665315370_20 : Norm := ⟨"住房和城乡建设部门", "建立海绵城市信息管理系统，实现海绵城市监测数据的融合应用，提升海绵城市建设和管理信息化水平", .require⟩
theorem cases_f5a665315370_20 : Cases norm_f5a665315370_20 .aligned .opposed := obligation _ _

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
-/
/- 原文节选　第二条　各级人民政府应当加强对优化营商环境工作的组织领导，完善优化营商环境政策措施，建立健全工作协调和激励机制，及时研究解决涉及营商环境的重大问题，营造全民优化营商环境的浓厚氛围。 -/
def norm_48e94eece620_2 : Norm := ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，完善优化营商环境政策措施，建立健全工作协调和激励机制，及时研究解决涉及营商环境的重大问题，营造全民优化营商环境的浓厚氛围", .require⟩
theorem cases_48e94eece620_2 : Cases norm_48e94eece620_2 .aligned .opposed := obligation _ _

/- 原文节选　第四条　各级人民政府和有关部门应当构建亲清新型政商关系，开展干部联系企业、走访企业等活动，主动收集企业诉求，帮助解决生产经营中遇到的难题。 -/
def norm_48e94eece620_4 : Norm := ⟨"各级人民政府和有关部门", "构建亲清新型政商关系，开展干部联系企业、走访企业等活动，主动收集企业诉求，帮助解决生产经营中遇到的难题", .require⟩
theorem cases_48e94eece620_4 : Cases norm_48e94eece620_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府和有关部门应当推进政务服务标准化，建立健全政务服务事项管理和动态调整机制，细化量化政务服务标准，规范自由裁量权，推进政务服务事项、办事指南等线上线下同步更新，实现同一事项在市内无差别受理、同标准办理。 -/
def norm_48e94eece620_11 : Norm := ⟨"各级人民政府和有关部门", "推进政务服务标准化，建立健全政务服务事项管理和动态调整机制，细化量化政务服务标准，规范自由裁量权，推进政务服务事项、办事指南等线上线下同步更新，实现同一事项在市内无差别受理、同标准办理", .require⟩
theorem cases_48e94eece620_11 : Cases norm_48e94eece620_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　不动产登记机构应当与有关单位加强业务协同、数据共享，实行不动产登记、交易、税费缴纳一套材料、一窗受理、一次办结。 -/
def norm_48e94eece620_20 : Norm := ⟨"不动产登记机构", "与有关单位加强业务协同、数据共享，实行不动产登记、交易、税费缴纳一套材料、一窗受理、一次办结", .require⟩
theorem cases_48e94eece620_20 : Cases norm_48e94eece620_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　行政执法机关应当执行行政执法公示、行政执法全过程记录、重大行政执法决定法制审核制度，严格规范公正文明执法，维护市场主体的合法权益。 -/
def norm_48e94eece620_26 : Norm := ⟨"行政执法机关", "执行行政执法公示、行政执法全过程记录、重大行政执法决定法制审核制度，严格规范公正文明执法，维护市场主体的合法权益", .require⟩
theorem cases_48e94eece620_26 : Cases norm_48e94eece620_26 .aligned .opposed := obligation _ _

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
-/
/- 原文节选　第十五条　公安机关应当建立养犬管理信息系统，与城市管理、农业农村、市场监督管理、卫生健康等部门实现信息共享。 -/
def norm_eca105f5abf1_15 : Norm := ⟨"公安机关", "建立养犬管理信息系统，与城市管理、农业农村、市场监督管理、卫生健康等部门实现信息共享", .require⟩
theorem cases_eca105f5abf1_15 : Cases norm_eca105f5abf1_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市管理部门应当根据实际需要，通过建设、委托、购买服务等方式设立犬只收容场所，收容流浪犬、养犬人送交的犬只和有关管理部门没收的犬只等。 -/
def norm_eca105f5abf1_22 : Norm := ⟨"城市管理部门", "根据实际需要，通过建设、委托、购买服务等方式设立犬只收容场所，收容流浪犬、养犬人送交的犬只和有关管理部门没收的犬只等", .require⟩
theorem cases_eca105f5abf1_22 : Cases norm_eca105f5abf1_22 .aligned .opposed := obligation _ _

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
-/
/- 原文节选　第九条　城市管理执法人员应当取得行政执法证件。 -/
def norm_dd412df72c76_9 : Norm := ⟨"城市管理执法人员", "取得行政执法证件", .require⟩
theorem cases_dd412df72c76_9 : Cases norm_dd412df72c76_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市管理行政执法部门应当执行行政执法公示、行政执法全过程记录、重大执法决定法制审核与集体讨论等制度。 -/
def norm_dd412df72c76_11 : Norm := ⟨"城市管理行政执法部门", "执行行政执法公示、行政执法全过程记录、重大执法决定法制审核与集体讨论等制度", .require⟩
theorem cases_dd412df72c76_11 : Cases norm_dd412df72c76_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城市管理行政执法部门应当按照法定程序开展执法活动，全面、客观、公正地调查，收集有关证据。 -/
def norm_dd412df72c76_13 : Norm := ⟨"城市管理行政执法部门", "按照法定程序开展执法活动，全面、客观、公正地调查，收集有关证据", .require⟩
theorem cases_dd412df72c76_13 : Cases norm_dd412df72c76_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市管理行政执法部门和有关行政管理部门应当互相通报行政执法信息和相关行政管理信息。 -/
def norm_dd412df72c76_25 : Norm := ⟨"城市管理行政执法部门和有关行政管理部门", "互相通报行政执法信息和相关行政管理信息", .require⟩
theorem cases_dd412df72c76_25 : Cases norm_dd412df72c76_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理行政执法部门应当建立健全法律顾问和公职律师制度，提高城市管理依法行政水平。 -/
def norm_dd412df72c76_30 : Norm := ⟨"城市管理行政执法部门", "建立健全法律顾问和公职律师制度，提高城市管理依法行政水平", .require⟩
theorem cases_dd412df72c76_30 : Cases norm_dd412df72c76_30 .aligned .opposed := obligation _ _

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
-/
/- 原文节选　第十条　城市绿化行政主管部门应当根据本地气候、土壤等自然条件，编制符合地域特色的城市绿化植物名录，确定适宜种植的城市绿化树种和植物配置原则。 -/
def norm_82f56865cb01_10 : Norm := ⟨"城市绿化行政主管部门", "根据本地气候、土壤等自然条件，编制符合地域特色的城市绿化植物名录，确定适宜种植的城市绿化树种和植物配置原则", .require⟩
theorem cases_82f56865cb01_10 : Cases norm_82f56865cb01_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位应当按照批准的城市绿化工程设计方案进行规范施工。 -/
def norm_82f56865cb01_13 : Norm := ⟨"建设单位", "按照批准的城市绿化工程设计方案进行规范施工", .require⟩
theorem cases_82f56865cb01_13 : Cases norm_82f56865cb01_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_82f56865cb01_21 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_82f56865cb01_21 : Cases norm_82f56865cb01_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自砍伐城市树木。 -/
def norm_82f56865cb01_23 : Norm := ⟨"任何单位和个人", "擅自砍伐城市树木", .forbid⟩
theorem cases_82f56865cb01_23 : Cases norm_82f56865cb01_23 .opposed .aligned := prohibition _ _

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
-/
/- 原文节选　第八条　单位和个人应当积极参加文明行为促进活动，抵制不文明行为。 -/
def norm_31e7b31fb763_8 : Norm := ⟨"单位和个人", "积极参加文明行为促进活动，抵制不文明行为", .require⟩
theorem cases_31e7b31fb763_8 : Cases norm_31e7b31fb763_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　教育行政部门和学校应当将文明行为培养寓于教育教学之中，制定文明行为守则，加强师德师风建设，开展文明行为教育和实践活动，提升学生文明素养。 -/
def norm_31e7b31fb763_28 : Norm := ⟨"教育行政部门和学校", "将文明行为培养寓于教育教学之中，制定文明行为守则，加强师德师风建设，开展文明行为教育和实践活动，提升学生文明素养", .require⟩
theorem cases_31e7b31fb763_28 : Cases norm_31e7b31fb763_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公安机关应当会同有关部门建设完善道路监控系统，科学设置道路交通信号灯、交通标志、交通标线等交通安全设施，并保持清晰、醒目、准确、完好，加强交通管理和文明出行宣传，及时制止交通不文明行为，依法查处交通违法行为。 -/
def norm_31e7b31fb763_29 : Norm := ⟨"公安机关", "会同有关部门建设完善道路监控系统，科学设置道路交通信号灯、交通标志、交通标线等交通安全设施，并保持清晰、醒目、准确、完好，加强交通管理和文明出行宣传，及时制止交通不文明行为，依法查处交通违法行为", .require⟩
theorem cases_31e7b31fb763_29 : Cases norm_31e7b31fb763_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理部门应当对城市管理中的不文明行为加强监督管理，依法查处影响市容环境卫生、损坏公共设施等违法行为。 -/
def norm_31e7b31fb763_30 : Norm := ⟨"城市管理部门", "对城市管理中的不文明行为加强监督管理，依法查处影响市容环境卫生、损坏公共设施等违法行为", .require⟩
theorem cases_31e7b31fb763_30 : Cases norm_31e7b31fb763_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　交通运输部门应当加强对公共交通工具运营单位的监督管理，推进从业者职业道德、文明素质教育，提升文明服务水平。 -/
def norm_31e7b31fb763_31 : Norm := ⟨"交通运输部门", "加强对公共交通工具运营单位的监督管理，推进从业者职业道德、文明素质教育，提升文明服务水平", .require⟩
theorem cases_31e7b31fb763_31 : Cases norm_31e7b31fb763_31 .aligned .opposed := obligation _ _

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
-/
/- 原文节选　第四条　县级以上人民政府应当加强对本行政区域内物业管理工作的领导，将物业管理工作纳入政府目标管理、现代服务业发展规划、社区建设和社区治理体系，保障物业管理工作所需经费，建立和完善专业化、社会化、市场化的物业管理机制。 -/
def norm_f884e4c798b8_4 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内物业管理工作的领导，将物业管理工作纳入政府目标管理、现代服务业发展规划、社区建设和社区治理体系，保障物业管理工作所需经费，建立和完善专业化、社会化、市场化的物业管理机制", .require⟩
theorem cases_f884e4c798b8_4 : Cases norm_f884e4c798b8_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　物业管理协会应当加强行业自律，规范行业经营行为，协助主管部门做好行业管理工作，促进物业服务企业提高服务质量和水平。 -/
def norm_f884e4c798b8_10 : Norm := ⟨"物业管理协会", "加强行业自律，规范行业经营行为，协助主管部门做好行业管理工作，促进物业服务企业提高服务质量和水平", .require⟩
theorem cases_f884e4c798b8_10 : Cases norm_f884e4c798b8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　物业服务企业应当执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作。 -/
def norm_f884e4c798b8_11 : Norm := ⟨"物业服务企业", "执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作", .require⟩
theorem cases_f884e4c798b8_11 : Cases norm_f884e4c798b8_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　物业服务企业应当在物业管理区域内统一物业服务的标识、标志、标牌。 -/
def norm_f884e4c798b8_31 : Norm := ⟨"物业服务企业", "在物业管理区域内统一物业服务的标识、标志、标牌", .require⟩
theorem cases_f884e4c798b8_31 : Cases norm_f884e4c798b8_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　业主应当遵守（临时）管理规约，按照物业服务合同约定履行交费义务。 -/
def norm_f884e4c798b8_33 : Norm := ⟨"业主", "遵守（临时）管理规约，按照物业服务合同约定履行交费义务", .require⟩
theorem cases_f884e4c798b8_33 : Cases norm_f884e4c798b8_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　物业服务企业不得以业主拖欠物业服务费用等理由，中断或者以限时限量等方式限制或者变相限制供水、供电、供气、供热，以及实施其他损害业主合法权益的行为。 -/
def norm_f884e4c798b8_34 : Norm := ⟨"物业服务企业", "以业主拖欠物业服务费用等理由，中断或者以限时限量等方式限制或者变相限制供水、供电、供气、供热，以及实施其他损害业主合法权益的行为", .forbid⟩
theorem cases_f884e4c798b8_34 : Cases norm_f884e4c798b8_34 .opposed .aligned := prohibition _ _

/- 原文节选　第四十八条　县级人民政府应当统筹推进未实行物业管理的安置小区、老旧小区逐步开展基本物业服务。 -/
def norm_f884e4c798b8_48 : Norm := ⟨"县级人民政府", "统筹推进未实行物业管理的安置小区、老旧小区逐步开展基本物业服务", .require⟩
theorem cases_f884e4c798b8_48 : Cases norm_f884e4c798b8_48 .aligned .opposed := obligation _ _

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
-/
/- 原文节选　第九条　生活垃圾分类监督管理部门应当会同自然资源和规划、生态环境、商务等部门，编制生活垃圾处理专项规划，报本级人民政府批准后公布实施。 -/
def norm_fd6373e643ed_9 : Norm := ⟨"生活垃圾分类监督管理部门", "会同自然资源和规划、生态环境、商务等部门，编制生活垃圾处理专项规划，报本级人民政府批准后公布实施", .require⟩
theorem cases_fd6373e643ed_9 : Cases norm_fd6373e643ed_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生活垃圾分类监督管理部门应当会同有关部门建立生活垃圾分类管理监督检查制度，加强对生活垃圾分类投放、收集、运输、处理等活动的监督检查，并依法向社会公开检查情况和处理结果。 -/
def norm_fd6373e643ed_20 : Norm := ⟨"生活垃圾分类监督管理部门", "会同有关部门建立生活垃圾分类管理监督检查制度，加强对生活垃圾分类投放、收集、运输、处理等活动的监督检查，并依法向社会公开检查情况和处理结果", .require⟩
theorem cases_fd6373e643ed_20 : Cases norm_fd6373e643ed_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生活垃圾分类监督管理部门应当会同有关部门制定生活垃圾管理应急预案，建立生活垃圾应急处理机制。 -/
def norm_fd6373e643ed_21 : Norm := ⟨"生活垃圾分类监督管理部门", "会同有关部门制定生活垃圾管理应急预案，建立生活垃圾应急处理机制", .require⟩
theorem cases_fd6373e643ed_21 : Cases norm_fd6373e643ed_21 .aligned .opposed := obligation _ _

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
-/
/- 原文节选　第十六条　市场监督管理部门应当建立健全电梯安全信息化监管系统，定期分析电梯应急处置、困人救援等情况，提升安全管理水平。 -/
def norm_20a50979c7ae_16 : Norm := ⟨"市场监督管理部门", "建立健全电梯安全信息化监管系统，定期分析电梯应急处置、困人救援等情况，提升安全管理水平", .require⟩
theorem cases_20a50979c7ae_16 : Cases norm_20a50979c7ae_16 .aligned .opposed := obligation _ _

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
-/
/- 原文节选　第十七条　综治统筹协调部门应当推动综治中心规范化建设，整合各方工作力量，建立登记受理、分流交办、会商研判、监测预警、协同联动等工作制度，运用多种化解方式，及时化解各类矛盾纠纷。 -/
def norm_9f4c4a6d8c16_17 : Norm := ⟨"综治统筹协调部门", "推动综治中心规范化建设，整合各方工作力量，建立登记受理、分流交办、会商研判、监测预警、协同联动等工作制度，运用多种化解方式，及时化解各类矛盾纠纷", .require⟩
theorem cases_9f4c4a6d8c16_17 : Cases norm_9f4c4a6d8c16_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　司法行政部门应当加强人民调解工作品牌建设，制定并实施人民调解员培训规划，推广调解工作方法经验。 -/
def norm_9f4c4a6d8c16_19 : Norm := ⟨"司法行政部门", "加强人民调解工作品牌建设，制定并实施人民调解员培训规划，推广调解工作方法经验", .require⟩
theorem cases_9f4c4a6d8c16_19 : Cases norm_9f4c4a6d8c16_19 .aligned .opposed := obligation _ _

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
-/
/- 原文节选　第二十一条　有关部门应当指导、帮助、资助、培训保护责任人依法合理使用革命遗址遗迹。 -/
def norm_11cf1ac2f1c6_21 : Norm := ⟨"有关部门", "指导、帮助、资助、培训保护责任人依法合理使用革命遗址遗迹", .require⟩
theorem cases_11cf1ac2f1c6_21 : Cases norm_11cf1ac2f1c6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　文化和旅游部门应当指导开发红色旅游线路，培育红色旅游品牌，深化红色旅游区域合作，促进革命遗址遗迹资源利用与旅游融合发展。 -/
def norm_11cf1ac2f1c6_28 : Norm := ⟨"文化和旅游部门", "指导开发红色旅游线路，培育红色旅游品牌，深化红色旅游区域合作，促进革命遗址遗迹资源利用与旅游融合发展", .require⟩
theorem cases_11cf1ac2f1c6_28 : Cases norm_11cf1ac2f1c6_28 .aligned .opposed := obligation _ _

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
-/
/- 原文节选　第六条　各级人民政府应当组织开展饮用水水源环境保护的宣传教育，增强公民的饮用水水源环境保护意识。 -/
def norm_6db625576631_6 : Norm := ⟨"各级人民政府", "组织开展饮用水水源环境保护的宣传教育，增强公民的饮用水水源环境保护意识", .require⟩
theorem cases_6db625576631_6 : Cases norm_6db625576631_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当根据本行政区域经济社会发展需要和水资源开发利用现状，遵循优先保障城乡居民生活饮用水的原则，将水质良好、水量稳定的河流、湖泊、水库、渠道等优先选择确定为饮用水水源。 -/
def norm_6db625576631_7 : Norm := ⟨"县级以上人民政府", "根据本行政区域经济社会发展需要和水资源开发利用现状，遵循优先保障城乡居民生活饮用水的原则，将水质良好、水量稳定的河流、湖泊、水库、渠道等优先选择确定为饮用水水源", .require⟩
theorem cases_6db625576631_7 : Cases norm_6db625576631_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当按照饮用水水源保护区标志技术要求，在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志。 -/
def norm_6db625576631_13 : Norm := ⟨"县级以上人民政府", "按照饮用水水源保护区标志技术要求，在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志", .require⟩
theorem cases_6db625576631_13 : Cases norm_6db625576631_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当加强饮用水水源保护区以及相关流域、区域的生态建设工作，加强水土保持、水源涵养、湿地建设，保障饮用水水源安全。 -/
def norm_6db625576631_14 : Norm := ⟨"县级以上人民政府", "加强饮用水水源保护区以及相关流域、区域的生态建设工作，加强水土保持、水源涵养、湿地建设，保障饮用水水源安全", .require⟩
theorem cases_6db625576631_14 : Cases norm_6db625576631_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当加强饮用水水源保护区以及周边环境综合整治，完善城乡生活污水、生活垃圾处理设施，推进深度处理和再生利用，防止生活污水、生活垃圾污染饮用水水源环境。 -/
def norm_6db625576631_15 : Norm := ⟨"各级人民政府", "加强饮用水水源保护区以及周边环境综合整治，完善城乡生活污水、生活垃圾处理设施，推进深度处理和再生利用，防止生活污水、生活垃圾污染饮用水水源环境", .require⟩
theorem cases_6db625576631_15 : Cases norm_6db625576631_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty

import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
-/
/- 原文节选　第十一条　管理专利工作的部门应当加强对企事业单位专利工作的指导，协助企事业单位建立专利制度，鼓励其申请国外专利，组织和推进重大专利技术的推广实施。 -/
def norm_9e9baa383560_11 : Norm := ⟨"管理专利工作的部门", "加强对企事业单位专利工作的指导，协助企事业单位建立专利制度，鼓励其申请国外专利，组织和推进重大专利技术的推广实施", .require⟩
theorem cases_9e9baa383560_11 : Cases norm_9e9baa383560_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　管理专利工作的部门应当建立专利信息网络、专利研究开发、专利技术交易等公共服务平台，为社会提供专利政策法规、政务服务、预警发布、案件举报、技术交易等专利信息服务，促进专利技术的开发和利用。 -/
def norm_9e9baa383560_12 : Norm := ⟨"管理专利工作的部门", "建立专利信息网络、专利研究开发、专利技术交易等公共服务平台，为社会提供专利政策法规、政务服务、预警发布、案件举报、技术交易等专利信息服务，促进专利技术的开发和利用", .require⟩
theorem cases_9e9baa383560_12 : Cases norm_9e9baa383560_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　政府有关部门应当鼓励专利技术的实施与转化。 -/
def norm_9e9baa383560_15 : Norm := ⟨"政府有关部门", "鼓励专利技术的实施与转化", .require⟩
theorem cases_9e9baa383560_15 : Cases norm_9e9baa383560_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当建立专利保护维权援助机制，保护专利权人、发明人、设计人及其他利害关系人的合法利益，解决涉及专利的行业性或者区域性经济安全问题，提供专利维权服务。 -/
def norm_9e9baa383560_17 : Norm := ⟨"市人民政府", "建立专利保护维权援助机制，保护专利权人、发明人、设计人及其他利害关系人的合法利益，解决涉及专利的行业性或者区域性经济安全问题，提供专利维权服务", .require⟩
theorem cases_9e9baa383560_17 : Cases norm_9e9baa383560_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　专利中介服务机构应当依法开展专利的申报、咨询、查询、诉讼、维权援助等服务，接受管理专利工作的部门的指导和监督。 -/
def norm_9e9baa383560_20 : Norm := ⟨"专利中介服务机构", "依法开展专利的申报、咨询、查询、诉讼、维权援助等服务，接受管理专利工作的部门的指导和监督", .require⟩
theorem cases_9e9baa383560_20 : Cases norm_9e9baa383560_20 .aligned .opposed := obligation _ _

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
-/
/- 原文节选　第六条　各级人民政府应当把农业投资纳入本地区国民经济和社会发展计划以及财政预算，组织编制农业投资规划和年度投资计划，保障财政支出优先支持农业发展，预算内固定资产投资优先投向农业基础设施建设。 -/
def norm_d4abce5eb44e_6 : Norm := ⟨"各级人民政府", "把农业投资纳入本地区国民经济和社会发展计划以及财政预算，组织编制农业投资规划和年度投资计划，保障财政支出优先支持农业发展，预算内固定资产投资优先投向农业基础设施建设", .require⟩
theorem cases_d4abce5eb44e_6 : Cases norm_d4abce5eb44e_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府对在农业投资工作中取得显着成绩的单位和个人应当给予表彰或奖励。 -/
def norm_d4abce5eb44e_8 : Norm := ⟨"各级人民政府对在农业投资工作中取得显着成绩的单位和个人", "给予表彰或奖励", .require⟩
theorem cases_d4abce5eb44e_8 : Cases norm_d4abce5eb44e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当建立、完善包括财政投资、农业生产经营组织和农业劳动者投资、信贷投资、社会投资和利用外资等在内的多层次、多渠道、多元化农业投资体系。 -/
def norm_d4abce5eb44e_9 : Norm := ⟨"各级人民政府", "建立、完善包括财政投资、农业生产经营组织和农业劳动者投资、信贷投资、社会投资和利用外资等在内的多层次、多渠道、多元化农业投资体系", .require⟩
theorem cases_d4abce5eb44e_9 : Cases norm_d4abce5eb44e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　金融机构应当拓宽信贷领域，及时为农业发展提供服务，并按照国家有关规定，做好农业贷款的发放工作。 -/
def norm_d4abce5eb44e_14 : Norm := ⟨"金融机构", "拓宽信贷领域，及时为农业发展提供服务，并按照国家有关规定，做好农业贷款的发放工作", .require⟩
theorem cases_d4abce5eb44e_14 : Cases norm_d4abce5eb44e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府及有关部门应当根据国家有关规定，制定优惠政策，鼓励、引导各类经济组织、社会团体及个人增加农业投资，扩大利用境内外投资的范围和规模。 -/
def norm_d4abce5eb44e_16 : Norm := ⟨"各级人民政府及有关部门", "根据国家有关规定，制定优惠政策，鼓励、引导各类经济组织、社会团体及个人增加农业投资，扩大利用境内外投资的范围和规模", .require⟩
theorem cases_d4abce5eb44e_16 : Cases norm_d4abce5eb44e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当落实农业补贴制度，完善农资综合补贴动态调整机制，增加对农业的补贴性投资。 -/
def norm_d4abce5eb44e_19 : Norm := ⟨"各级人民政府", "落实农业补贴制度，完善农资综合补贴动态调整机制，增加对农业的补贴性投资", .require⟩
theorem cases_d4abce5eb44e_19 : Cases norm_d4abce5eb44e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　统计部门应当建立和完善农业投资统计制度，对农业资金和农业基本建设投资项目进行统计调查和统计监督。 -/
def norm_d4abce5eb44e_28 : Norm := ⟨"统计部门", "建立和完善农业投资统计制度，对农业资金和农业基本建设投资项目进行统计调查和统计监督", .require⟩
theorem cases_d4abce5eb44e_28 : Cases norm_d4abce5eb44e_28 .aligned .opposed := obligation _ _

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
-/
/- 原文节选　第二十八条　国有企业的管理委员会应当有工会及其女职工委员会代表参加。 -/
def norm_f4fa7755f77a_28 : Norm := ⟨"国有企业的管理委员会", "有工会及其女职工委员会代表参加", .require⟩
theorem cases_f4fa7755f77a_28 : Cases norm_f4fa7755f77a_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　工会工作人员应当忠于职守，勤奋工作，自觉接受工会会员代表大会和职工的监督。 -/
def norm_f4fa7755f77a_44 : Norm := ⟨"工会工作人员", "忠于职守，勤奋工作，自觉接受工会会员代表大会和职工的监督", .require⟩
theorem cases_f4fa7755f77a_44 : Cases norm_f4fa7755f77a_44 .aligned .opposed := obligation _ _

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
-/
/- 原文节选　第二十一条　建设单位应当依据施工图设计编制工程预算。 -/
def norm_e6eb2030c465_21 : Norm := ⟨"建设单位", "依据施工图设计编制工程预算", .require⟩
theorem cases_e6eb2030c465_21 : Cases norm_e6eb2030c465_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市财政部门应当根据政府投资项目计划，按工程建设进度或者自筹资金到位比例分期向建设单位拨付建设资金。 -/
def norm_e6eb2030c465_23 : Norm := ⟨"市财政部门", "根据政府投资项目计划，按工程建设进度或者自筹资金到位比例分期向建设单位拨付建设资金", .require⟩
theorem cases_e6eb2030c465_23 : Cases norm_e6eb2030c465_23 .aligned .opposed := obligation _ _

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
-/
/- 原文节选　第十一条　公民应当爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献。 -/
def norm_e743afd45c70_11 : Norm := ⟨"公民", "爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献", .require⟩
theorem cases_e743afd45c70_11 : Cases norm_e743afd45c70_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公民应当文明上网。 -/
def norm_e743afd45c70_19 : Norm := ⟨"公民", "文明上网", .require⟩
theorem cases_e743afd45c70_19 : Cases norm_e743afd45c70_19 .aligned .opposed := obligation _ _

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
-/
/- 原文节选　第十四条　学校及其他教育机构应当充分发挥教育在科普工作中的作用，有计划地组织开展多种形式的科普活动。 -/
def norm_0ed205d25778_14 : Norm := ⟨"学校及其他教育机构", "充分发挥教育在科普工作中的作用，有计划地组织开展多种形式的科普活动", .require⟩
theorem cases_0ed205d25778_14 : Cases norm_0ed205d25778_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　企业应当组织职工开展岗位技能培训、技术竞赛等活动，普及与生产经营、职业卫生、安全防护等有关的科学技术知识，促进技术革新、新产品开发和新技术、新工艺的推广应用。 -/
def norm_0ed205d25778_18 : Norm := ⟨"企业", "组织职工开展岗位技能培训、技术竞赛等活动，普及与生产经营、职业卫生、安全防护等有关的科学技术知识，促进技术革新、新产品开发和新技术、新工艺的推广应用", .require⟩
theorem cases_0ed205d25778_18 : Cases norm_0ed205d25778_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当采取措施，鼓励境内外组织和个人捐助建立科普基金，捐助或者投资建设科普设施，发展科普事业。 -/
def norm_0ed205d25778_37 : Norm := ⟨"各级人民政府", "采取措施，鼓励境内外组织和个人捐助建立科普基金，捐助或者投资建设科普设施，发展科普事业", .require⟩
theorem cases_0ed205d25778_37 : Cases norm_0ed205d25778_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府和有关部门应当采取措施，逐步提高科普工作者的待遇，改善科普工作者的工作和生活条件。 -/
def norm_0ed205d25778_38 : Norm := ⟨"各级人民政府和有关部门", "采取措施，逐步提高科普工作者的待遇，改善科普工作者的工作和生活条件", .require⟩
theorem cases_0ed205d25778_38 : Cases norm_0ed205d25778_38 .aligned .opposed := obligation _ _

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
-/
/- 原文节选　第四条　市人民政府应当加强对郑州商代都城遗址保护工作的领导，建立协调保障机制，研究解决遗址保护、管理、展示和利用等方面的重大问题。 -/
def norm_842378fc4b13_4 : Norm := ⟨"市人民政府", "加强对郑州商代都城遗址保护工作的领导，建立协调保障机制，研究解决遗址保护、管理、展示和利用等方面的重大问题", .require⟩
theorem cases_842378fc4b13_4 : Cases norm_842378fc4b13_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府以及遗址所在地的区人民政府应当将郑州商代都城遗址保护工作纳入国民经济和社会发展规划，所需经费列入本级财政预算，并根据文物抢救、修缮、征集、收购、陈列展览和安全设施建设等特殊需要核拨专项经费。 -/
def norm_842378fc4b13_7 : Norm := ⟨"市人民政府以及遗址所在地的区人民政府", "将郑州商代都城遗址保护工作纳入国民经济和社会发展规划，所需经费列入本级财政预算，并根据文物抢救、修缮、征集、收购、陈列展览和安全设施建设等特殊需要核拨专项经费", .require⟩
theorem cases_842378fc4b13_7 : Cases norm_842378fc4b13_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　考古发掘单位应当对郑州商代都城遗址考古出土的文物，登记造册、妥善保管并按照有关规定及时移交。 -/
def norm_842378fc4b13_16 : Norm := ⟨"考古发掘单位", "对郑州商代都城遗址考古出土的文物，登记造册、妥善保管并按照有关规定及时移交", .require⟩
theorem cases_842378fc4b13_16 : Cases norm_842378fc4b13_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　遗址保护管理机构应当科学核定游客最大承载量，制定游客流量控制预案，合理设置游览线路，确保游客和文物安全。 -/
def norm_842378fc4b13_17 : Norm := ⟨"遗址保护管理机构", "科学核定游客最大承载量，制定游客流量控制预案，合理设置游览线路，确保游客和文物安全", .require⟩
theorem cases_842378fc4b13_17 : Cases norm_842378fc4b13_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　遗址保护管理机构应当建立智慧化监测管理系统，对遗址本体保护状况和周边环境实施智慧监测。 -/
def norm_842378fc4b13_18 : Norm := ⟨"遗址保护管理机构", "建立智慧化监测管理系统，对遗址本体保护状况和周边环境实施智慧监测", .require⟩
theorem cases_842378fc4b13_18 : Cases norm_842378fc4b13_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　遗址保护管理机构应当建立安全保护机制，在遗址保护范围内配备安防、消防等设施和设备，定期组织开展应急演练。 -/
def norm_842378fc4b13_19 : Norm := ⟨"遗址保护管理机构", "建立安全保护机制，在遗址保护范围内配备安防、消防等设施和设备，定期组织开展应急演练", .require⟩
theorem cases_842378fc4b13_19 : Cases norm_842378fc4b13_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　遗址保护管理机构应当加强郑州商代都城遗址的科学研究工作，积极与高等院校、科研机构建立合作关系，推动遗址保护科技研究和应用推广，促进郑州商都文化创造性转化、创新性发展。 -/
def norm_842378fc4b13_22 : Norm := ⟨"遗址保护管理机构", "加强郑州商代都城遗址的科学研究工作，积极与高等院校、科研机构建立合作关系，推动遗址保护科技研究和应用推广，促进郑州商都文化创造性转化、创新性发展", .require⟩
theorem cases_842378fc4b13_22 : Cases norm_842378fc4b13_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当加强对遗址保护的整体规划和考古实证下的商城中轴线研究，增强郑州商都文化展示的系统性、完整性。 -/
def norm_842378fc4b13_24 : Norm := ⟨"市人民政府", "加强对遗址保护的整体规划和考古实证下的商城中轴线研究，增强郑州商都文化展示的系统性、完整性", .require⟩
theorem cases_842378fc4b13_24 : Cases norm_842378fc4b13_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　遗址保护管理机构应当加强郑州商代都城遗址知识产权保护，做好遗址知识产权申请、登记、注册、使用、授权、维权等工作。 -/
def norm_842378fc4b13_28 : Norm := ⟨"遗址保护管理机构", "加强郑州商代都城遗址知识产权保护，做好遗址知识产权申请、登记、注册、使用、授权、维权等工作", .require⟩
theorem cases_842378fc4b13_28 : Cases norm_842378fc4b13_28 .aligned .opposed := obligation _ _

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
-/
/- 原文节选　第六条　不动产登记机构应当依托市政务数据共享交换平台，实现不动产登记有关信息互通共享。 -/
def norm_6aed884532a2_6 : Norm := ⟨"不动产登记机构", "依托市政务数据共享交换平台，实现不动产登记有关信息互通共享", .require⟩
theorem cases_6aed884532a2_6 : Cases norm_6aed884532a2_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　不动产登记机构应当在服务场所、政务服务网或者门户网站，公开并及时更新申请不动产登记所需材料目录和示范文本等信息。 -/
def norm_6aed884532a2_18 : Norm := ⟨"不动产登记机构", "在服务场所、政务服务网或者门户网站，公开并及时更新申请不动产登记所需材料目录和示范文本等信息", .require⟩
theorem cases_6aed884532a2_18 : Cases norm_6aed884532a2_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　不动产登记机构应当将不动产登记、交易、缴税等事项纳入综合服务窗口，实行一窗受理、并行办理。 -/
def norm_6aed884532a2_19 : Norm := ⟨"不动产登记机构", "将不动产登记、交易、缴税等事项纳入综合服务窗口，实行一窗受理、并行办理", .require⟩
theorem cases_6aed884532a2_19 : Cases norm_6aed884532a2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　不动产登记机构应当通过设置查询窗口、自助查询机、网络查询等方式，为不动产登记信息的查询提供便利。 -/
def norm_6aed884532a2_22 : Norm := ⟨"不动产登记机构", "通过设置查询窗口、自助查询机、网络查询等方式，为不动产登记信息的查询提供便利", .require⟩
theorem cases_6aed884532a2_22 : Cases norm_6aed884532a2_22 .aligned .opposed := obligation _ _

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
-/
/- 原文节选　第七条　中医药行业组织应当加强行业自律，依法开展学术交流、标准制定、技术推广、人员培训等活动。 -/
def norm_43a6e3d02a74_7 : Norm := ⟨"中医药行业组织", "加强行业自律，依法开展学术交流、标准制定、技术推广、人员培训等活动", .require⟩
theorem cases_43a6e3d02a74_7 : Cases norm_43a6e3d02a74_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　中医医疗机构应当加强中医药疾病预防能力建设，发挥中医药治未病特色优势，组织开展中医健康监测、咨询评估、干预调理、随访管理等治未病服务，推广中医治未病干预方案，普及体现中医治未病理念的健康工作和生活方式。 -/
def norm_43a6e3d02a74_14 : Norm := ⟨"中医医疗机构", "加强中医药疾病预防能力建设，发挥中医药治未病特色优势，组织开展中医健康监测、咨询评估、干预调理、随访管理等治未病服务，推广中医治未病干预方案，普及体现中医治未病理念的健康工作和生活方式", .require⟩
theorem cases_43a6e3d02a74_14 : Cases norm_43a6e3d02a74_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　中医医疗机构应当按照规定设置老年病科。 -/
def norm_43a6e3d02a74_16 : Norm := ⟨"中医医疗机构", "按照规定设置老年病科", .require⟩
theorem cases_43a6e3d02a74_16 : Cases norm_43a6e3d02a74_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当建立中医药人才引进、选拔制度，引进院士、国医大师、岐黄学者、全国名中医等高层次中医药人才。 -/
def norm_43a6e3d02a74_30 : Norm := ⟨"市人民政府", "建立中医药人才引进、选拔制度，引进院士、国医大师、岐黄学者、全国名中医等高层次中医药人才", .require⟩
theorem cases_43a6e3d02a74_30 : Cases norm_43a6e3d02a74_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市中医药主管部门应当按照国家和省有关规定建立中医药师承导师和学员遴选、培训管理、考核评价等制度，支持和发展师承教育。 -/
def norm_43a6e3d02a74_32 : Norm := ⟨"市中医药主管部门", "按照国家和省有关规定建立中医药师承导师和学员遴选、培训管理、考核评价等制度，支持和发展师承教育", .require⟩
theorem cases_43a6e3d02a74_32 : Cases norm_43a6e3d02a74_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　中医药主管部门应当会同教育、人力资源社会保障等部门完善中医药专业技术人员继续教育、业务考核、能力评价等制度，组织开展中医药基本知识和技能培训。 -/
def norm_43a6e3d02a74_33 : Norm := ⟨"中医药主管部门", "会同教育、人力资源社会保障等部门完善中医药专业技术人员继续教育、业务考核、能力评价等制度，组织开展中医药基本知识和技能培训", .require⟩
theorem cases_43a6e3d02a74_33 : Cases norm_43a6e3d02a74_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市中医药主管部门应当加强中医药适宜技术整理，开展中医药适宜技术培训，促进中医药适宜技术传承创新发展。 -/
def norm_43a6e3d02a74_34 : Norm := ⟨"市中医药主管部门", "加强中医药适宜技术整理，开展中医药适宜技术培训，促进中医药适宜技术传承创新发展", .require⟩
theorem cases_43a6e3d02a74_34 : Cases norm_43a6e3d02a74_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府及其有关部门应当建立健全多学科联合攻关的中医药科技创新机制，支持开展中医药防治重大疑难疾病临床方案优化、中医药医疗与作用机制、临床循证及评价等重点项目研究。 -/
def norm_43a6e3d02a74_35 : Norm := ⟨"市人民政府及其有关部门", "建立健全多学科联合攻关的中医药科技创新机制，支持开展中医药防治重大疑难疾病临床方案优化、中医药医疗与作用机制、临床循证及评价等重点项目研究", .require⟩
theorem cases_43a6e3d02a74_35 : Cases norm_43a6e3d02a74_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　中医药主管部门应当建立健全中医药专家学术传承制度。 -/
def norm_43a6e3d02a74_37 : Norm := ⟨"中医药主管部门", "建立健全中医药专家学术传承制度", .require⟩
theorem cases_43a6e3d02a74_37 : Cases norm_43a6e3d02a74_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　中医药主管部门应当会同教育、文化广电和旅游、市场监督管理、体育等部门组织开展中医药健康公益宣传、知识讲堂、学术交流、产品展览、服务体验等活动。 -/
def norm_43a6e3d02a74_38 : Norm := ⟨"中医药主管部门", "会同教育、文化广电和旅游、市场监督管理、体育等部门组织开展中医药健康公益宣传、知识讲堂、学术交流、产品展览、服务体验等活动", .require⟩
theorem cases_43a6e3d02a74_38 : Cases norm_43a6e3d02a74_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　中医药主管部门应当会同市场监督管理等部门指导有关单位和个人通过专利、商标、地理标志、商业秘密、药用植物新品种等方式，对中医药特色技术、方法、产品进行保护，支持中医药知识产权转化运用。 -/
def norm_43a6e3d02a74_40 : Norm := ⟨"中医药主管部门", "会同市场监督管理等部门指导有关单位和个人通过专利、商标、地理标志、商业秘密、药用植物新品种等方式，对中医药特色技术、方法、产品进行保护，支持中医药知识产权转化运用", .require⟩
theorem cases_43a6e3d02a74_40 : Cases norm_43a6e3d02a74_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　医疗保障部门应当推进适合中医药特点的医保支付方式改革，推动落实扶持中医药创新发展的医保激励政策，支持和鼓励医疗机构在临床上采用中医药治疗方法。 -/
def norm_43a6e3d02a74_43 : Norm := ⟨"医疗保障部门", "推进适合中医药特点的医保支付方式改革，推动落实扶持中医药创新发展的医保激励政策，支持和鼓励医疗机构在临床上采用中医药治疗方法", .require⟩
theorem cases_43a6e3d02a74_43 : Cases norm_43a6e3d02a74_43 .aligned .opposed := obligation _ _

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
-/
/- 原文节选　第八条　公安机关应当指导和监督学校做好安全保卫工作，协助学校处理校园突发事件，依法及时查处学校以及周边结伙斗殴或敲诈勒索学生等违法行为，维护中小学校治安秩序。 -/
def norm_5aca8cfa0025_8 : Norm := ⟨"公安机关", "指导和监督学校做好安全保卫工作，协助学校处理校园突发事件，依法及时查处学校以及周边结伙斗殴或敲诈勒索学生等违法行为，维护中小学校治安秩序", .require⟩
theorem cases_5aca8cfa0025_8 : Cases norm_5aca8cfa0025_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　卫生行政部门应当加强对学生疾病预防控制、学校食品和饮用水卫生以及学校公共场所卫生的监督检查。 -/
def norm_5aca8cfa0025_10 : Norm := ⟨"卫生行政部门", "加强对学生疾病预防控制、学校食品和饮用水卫生以及学校公共场所卫生的监督检查", .require⟩
theorem cases_5aca8cfa0025_10 : Cases norm_5aca8cfa0025_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　学校应当保证校舍和其他教育教学设施、生活设施及设备符合安全标准。 -/
def norm_5aca8cfa0025_12 : Norm := ⟨"学校", "保证校舍和其他教育教学设施、生活设施及设备符合安全标准", .require⟩
theorem cases_5aca8cfa0025_12 : Cases norm_5aca8cfa0025_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　学校应当采取多种形式，针对学生不同年龄段的认知能力，对学生进行遵纪守法、心理健康、安全知识和自救知识教育。 -/
def norm_5aca8cfa0025_13 : Norm := ⟨"学校", "采取多种形式，针对学生不同年龄段的认知能力，对学生进行遵纪守法、心理健康、安全知识和自救知识教育", .require⟩
theorem cases_5aca8cfa0025_13 : Cases norm_5aca8cfa0025_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学校应当建立与学生监护人的联系制度，及时沟通学生校内、校外的行为表现等信息。 -/
def norm_5aca8cfa0025_15 : Norm := ⟨"学校", "建立与学生监护人的联系制度，及时沟通学生校内、校外的行为表现等信息", .require⟩
theorem cases_5aca8cfa0025_15 : Cases norm_5aca8cfa0025_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学校应当加强学生课间、参加集体活动等时段的安全疏导工作，避免发生拥挤踩踏事故。 -/
def norm_5aca8cfa0025_16 : Norm := ⟨"学校", "加强学生课间、参加集体活动等时段的安全疏导工作，避免发生拥挤踩踏事故", .require⟩
theorem cases_5aca8cfa0025_16 : Cases norm_5aca8cfa0025_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　学校应当不断改善卫生条件，开展健康教育，培养学生的良好卫生习惯。 -/
def norm_5aca8cfa0025_18 : Norm := ⟨"学校", "不断改善卫生条件，开展健康教育，培养学生的良好卫生习惯", .require⟩
theorem cases_5aca8cfa0025_18 : Cases norm_5aca8cfa0025_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当定期组织教职员进行身体健康检查。 -/
def norm_5aca8cfa0025_19 : Norm := ⟨"学校", "定期组织教职员进行身体健康检查", .require⟩
theorem cases_5aca8cfa0025_19 : Cases norm_5aca8cfa0025_19 .aligned .opposed := obligation _ _

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
-/
/- 原文节选　第六条　用人单位应当按照有关法律、法规、规章的规定，向当地社会保险经办机构申请办理基本养老保险登记，参加基本养老保险。 -/
def norm_4f0a86bc985c_6 : Norm := ⟨"用人单位", "按照有关法律、法规、规章的规定，向当地社会保险经办机构申请办理基本养老保险登记，参加基本养老保险", .require⟩
theorem cases_4f0a86bc985c_6 : Cases norm_4f0a86bc985c_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　用人单位应当以货币形式全额缴纳基本养老保险费。 -/
def norm_4f0a86bc985c_9 : Norm := ⟨"用人单位", "以货币形式全额缴纳基本养老保险费", .require⟩
theorem cases_4f0a86bc985c_9 : Cases norm_4f0a86bc985c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　用人单位应当每年向本单位职工公布本单位全年基本养老保险费缴纳情况，接受职工监督。 -/
def norm_4f0a86bc985c_12 : Norm := ⟨"用人单位", "每年向本单位职工公布本单位全年基本养老保险费缴纳情况，接受职工监督", .require⟩
theorem cases_4f0a86bc985c_12 : Cases norm_4f0a86bc985c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　社会保险行政部门应当将用人单位缴纳基本养老保险费的情况纳入劳动保障信用等级评价体系。 -/
def norm_4f0a86bc985c_15 : Norm := ⟨"社会保险行政部门", "将用人单位缴纳基本养老保险费的情况纳入劳动保障信用等级评价体系", .require⟩
theorem cases_4f0a86bc985c_15 : Cases norm_4f0a86bc985c_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　社会保险经办机构应当建立健全内部控制制度，规范业务操作规程，完善财务管理制度，保证基本养老保险基金的安全、完整。 -/
def norm_4f0a86bc985c_20 : Norm := ⟨"社会保险经办机构", "建立健全内部控制制度，规范业务操作规程，完善财务管理制度，保证基本养老保险基金的安全、完整", .require⟩
theorem cases_4f0a86bc985c_20 : Cases norm_4f0a86bc985c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　社会保险经办机构应当按照有关规定为参保人员建立基本养老保险个人账户。 -/
def norm_4f0a86bc985c_21 : Norm := ⟨"社会保险经办机构", "按照有关规定为参保人员建立基本养老保险个人账户", .require⟩
theorem cases_4f0a86bc985c_21 : Cases norm_4f0a86bc985c_21 .aligned .opposed := obligation _ _

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
-/
/- 原文节选　第五条　市人民政府应当组织有关部门编制会展业发展中长期规划，纳入市国民经济和社会发展规划。 -/
def norm_a8758115b564_5 : Norm := ⟨"市人民政府", "组织有关部门编制会展业发展中长期规划，纳入市国民经济和社会发展规划", .require⟩
theorem cases_a8758115b564_5 : Cases norm_a8758115b564_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　与会展业相关的行业组织应当加强行业自律，开展市场调查研究、服务规范制定、会展业务培训，促进行业信息交流与合作，调解会展活动纠纷，引导行业规范运营，推动行业公平竞争、有序发展。 -/
def norm_a8758115b564_7 : Norm := ⟨"与会展业相关的行业组织", "加强行业自律，开展市场调查研究、服务规范制定、会展业务培训，促进行业信息交流与合作，调解会展活动纠纷，引导行业规范运营，推动行业公平竞争、有序发展", .require⟩
theorem cases_a8758115b564_7 : Cases norm_a8758115b564_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市商务部门应当会同自然资源和规划等部门，编制会展场馆布局规划，按照规定程序报经批准后，向社会公布并组织实施。 -/
def norm_a8758115b564_8 : Norm := ⟨"市商务部门", "会同自然资源和规划等部门，编制会展场馆布局规划，按照规定程序报经批准后，向社会公布并组织实施", .require⟩
theorem cases_a8758115b564_8 : Cases norm_a8758115b564_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当建立重大会展活动综合保障机制，组织开展安全保障、交通协调、人员疏导、突发事件处置等工作。 -/
def norm_a8758115b564_21 : Norm := ⟨"市人民政府", "建立重大会展活动综合保障机制，组织开展安全保障、交通协调、人员疏导、突发事件处置等工作", .require⟩
theorem cases_a8758115b564_21 : Cases norm_a8758115b564_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　举办单位应当依法落实会展活动安全主体责任，在活动举办前进行安全风险评估，制定安全工作方案和应急预案，加强安全检查和管理。 -/
def norm_a8758115b564_22 : Norm := ⟨"举办单位", "依法落实会展活动安全主体责任，在活动举办前进行安全风险评估，制定安全工作方案和应急预案，加强安全检查和管理", .require⟩
theorem cases_a8758115b564_22 : Cases norm_a8758115b564_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市商务部门应当会同统计部门按照国家有关规定，制定会展业统计调查制度，建立会展业统计数据库，对会展业发展情况进行监测和评估。 -/
def norm_a8758115b564_25 : Norm := ⟨"市商务部门", "会同统计部门按照国家有关规定，制定会展业统计调查制度，建立会展业统计数据库，对会展业发展情况进行监测和评估", .require⟩
theorem cases_a8758115b564_25 : Cases norm_a8758115b564_25 .aligned .opposed := obligation _ _

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
-/
/- 原文节选　第四条　市人民政府应当加强对住房租赁工作的领导，统筹协调住房租赁管理工作，研究决定住房租赁管理工作重大事项。 -/
def norm_607d4feb01b4_4 : Norm := ⟨"市人民政府", "加强对住房租赁工作的领导，统筹协调住房租赁管理工作，研究决定住房租赁管理工作重大事项", .require⟩
theorem cases_607d4feb01b4_4 : Cases norm_607d4feb01b4_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当将租赁住房纳入住房发展规划，合理确定租赁住房供给规模、优化空间布局。 -/
def norm_607d4feb01b4_27 : Norm := ⟨"市人民政府", "将租赁住房纳入住房发展规划，合理确定租赁住房供给规模、优化空间布局", .require⟩
theorem cases_607d4feb01b4_27 : Cases norm_607d4feb01b4_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市住房保障和房地产管理部门应当通过房屋租赁监管服务平台，开展房源核验、从业主体开业信息报送、从业人员实名登记、住房租赁合同网签备案、资金监管、租金监测、信息查询等管理与服务，并向住房租赁企业、房地产经纪机构和互联网信息平台开放数据接口，为其批量办理相关业务提供便利。 -/
def norm_607d4feb01b4_28 : Norm := ⟨"市住房保障和房地产管理部门", "通过房屋租赁监管服务平台，开展房源核验、从业主体开业信息报送、从业人员实名登记、住房租赁合同网签备案、资金监管、租金监测、信息查询等管理与服务，并向住房租赁企业、房地产经纪机构和互联网信息平台开放数据接口，为其批量办理相关业务提供便利", .require⟩
theorem cases_607d4feb01b4_28 : Cases norm_607d4feb01b4_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当建立住房租赁价格监测机制，定期向社会公布住房市场租金信息。 -/
def norm_607d4feb01b4_32 : Norm := ⟨"市人民政府", "建立住房租赁价格监测机制，定期向社会公布住房市场租金信息", .require⟩
theorem cases_607d4feb01b4_32 : Cases norm_607d4feb01b4_32 .aligned .opposed := obligation _ _

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
-/
/- 原文节选　第五条　市人民政府应当组织有关部门建立停车场建设管理联席会议制度，协调解决停车场规划、建设、管理中的重大事项。 -/
def norm_35b11c7e1a24_5 : Norm := ⟨"市人民政府", "组织有关部门建立停车场建设管理联席会议制度，协调解决停车场规划、建设、管理中的重大事项", .require⟩
theorem cases_35b11c7e1a24_5 : Cases norm_35b11c7e1a24_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市城市管理行政主管部门应当会同有关行政主管部门制定停车资源共享工作的指导性意见，并加强对共享工作的监督、指导。 -/
def norm_35b11c7e1a24_24 : Norm := ⟨"市城市管理行政主管部门", "会同有关行政主管部门制定停车资源共享工作的指导性意见，并加强对共享工作的监督、指导", .require⟩
theorem cases_35b11c7e1a24_24 : Cases norm_35b11c7e1a24_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当组织公安机关交通管理、城市管理等部门制定城市道路路内停车泊位设置规则，定期组织评估、调整，并向社会公布实施。 -/
def norm_35b11c7e1a24_28 : Norm := ⟨"市人民政府", "组织公安机关交通管理、城市管理等部门制定城市道路路内停车泊位设置规则，定期组织评估、调整，并向社会公布实施", .require⟩
theorem cases_35b11c7e1a24_28 : Cases norm_35b11c7e1a24_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　区人民政府应当组织有关部门施划非机动车停放点，加强对互联网租赁自行车、公共自行车、电动自行车等非机动车的停放管理。 -/
def norm_35b11c7e1a24_34 : Norm := ⟨"区人民政府", "组织有关部门施划非机动车停放点，加强对互联网租赁自行车、公共自行车、电动自行车等非机动车的停放管理", .require⟩
theorem cases_35b11c7e1a24_34 : Cases norm_35b11c7e1a24_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　沿街单位应当加强自我管理，规范、有序停放本单位的非机动车。 -/
def norm_35b11c7e1a24_37 : Norm := ⟨"沿街单位", "加强自我管理，规范、有序停放本单位的非机动车", .require⟩
theorem cases_35b11c7e1a24_37 : Cases norm_35b11c7e1a24_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市城市管理行政主管部门应当制定全市停车管理服务规范，加强对停车场的日常监管和监督检查。 -/
def norm_35b11c7e1a24_38 : Norm := ⟨"市城市管理行政主管部门", "制定全市停车管理服务规范，加强对停车场的日常监管和监督检查", .require⟩
theorem cases_35b11c7e1a24_38 : Cases norm_35b11c7e1a24_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　城市管理行政主管部门应当建立健全停车场管理投诉举报制度。 -/
def norm_35b11c7e1a24_41 : Norm := ⟨"城市管理行政主管部门", "建立健全停车场管理投诉举报制度", .require⟩
theorem cases_35b11c7e1a24_41 : Cases norm_35b11c7e1a24_41 .aligned .opposed := obligation _ _

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
-/
/- 原文节选　第十四条　任何单位和个人不得擅自占用、利用、堵塞公路排水设施和改变其排水走向。 -/
def norm_af0f8ff53a8a_14 : Norm := ⟨"任何单位和个人", "擅自占用、利用、堵塞公路排水设施和改变其排水走向", .forbid⟩
theorem cases_af0f8ff53a8a_14 : Cases norm_af0f8ff53a8a_14 .opposed .aligned := prohibition _ _

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
-/
/- 原文节选　第三十二条　负责审计的单位应当根据审计报告作出审计结论，提出处理意见，报经同级人民政府同意，通知被审计单位，并向被审计单位的全体村民公布。 -/
def norm_ca8aee5d1914_32 : Norm := ⟨"负责审计的单位", "根据审计报告作出审计结论，提出处理意见，报经同级人民政府同意，通知被审计单位，并向被审计单位的全体村民公布", .require⟩
theorem cases_ca8aee5d1914_32 : Cases norm_ca8aee5d1914_32 .aligned .opposed := obligation _ _

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
-/
/- 原文节选　第四条　用人单位应当依法建立和完善劳动规章制度，保障劳动者享有劳动权利、履行劳动义务。 -/
def norm_2dff372d98cb_4 : Norm := ⟨"用人单位", "依法建立和完善劳动规章制度，保障劳动者享有劳动权利、履行劳动义务", .require⟩
theorem cases_2dff372d98cb_4 : Cases norm_2dff372d98cb_4 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　用人单位应当建立职工名册备查。 -/
def norm_2dff372d98cb_16 : Norm := ⟨"用人单位", "建立职工名册备查", .require⟩
theorem cases_2dff372d98cb_16 : Cases norm_2dff372d98cb_16 .aligned .opposed := obligation _ _

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
-/
/- 原文节选　第十条　城乡规划主管部门应当按照医疗卫生设施布局专项规划，预留医疗卫生设施建设用地。 -/
def norm_2313719bf8cc_10 : Norm := ⟨"城乡规划主管部门", "按照医疗卫生设施布局专项规划，预留医疗卫生设施建设用地", .require⟩
theorem cases_2313719bf8cc_10 : Cases norm_2313719bf8cc_10 .aligned .opposed := obligation _ _

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
-/
/- 原文节选　第四条　郑州市人民政府应当加强对双槐树遗址保护工作的领导，协调解决遗址保护工作中的重大问题。 -/
def norm_999762774db8_4 : Norm := ⟨"郑州市人民政府", "加强对双槐树遗址保护工作的领导，协调解决遗址保护工作中的重大问题", .require⟩
theorem cases_999762774db8_4 : Cases norm_999762774db8_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　巩义市人民政府应当组织编制双槐树遗址保护规划，按照规定程序报经批准后依法公布实施。 -/
def norm_999762774db8_12 : Norm := ⟨"巩义市人民政府", "组织编制双槐树遗址保护规划，按照规定程序报经批准后依法公布实施", .require⟩
theorem cases_999762774db8_12 : Cases norm_999762774db8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　双槐树遗址保护管理机构应当建立数字化综合信息管理系统，对遗址本体保护状况和周边环境实施智慧监测。 -/
def norm_999762774db8_18 : Norm := ⟨"双槐树遗址保护管理机构", "建立数字化综合信息管理系统，对遗址本体保护状况和周边环境实施智慧监测", .require⟩
theorem cases_999762774db8_18 : Cases norm_999762774db8_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　双槐树遗址保护管理机构应当按照遗址保护要求，建立健全安全制度，落实安全责任，配备防火、防盗、防洪、避雷、防破坏、防自然损坏等设施设备并保持完好。 -/
def norm_999762774db8_19 : Norm := ⟨"双槐树遗址保护管理机构", "按照遗址保护要求，建立健全安全制度，落实安全责任，配备防火、防盗、防洪、避雷、防破坏、防自然损坏等设施设备并保持完好", .require⟩
theorem cases_999762774db8_19 : Cases norm_999762774db8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　双槐树遗址保护管理机构应当编制遗址保护应急预案，定期组织开展应急演练。 -/
def norm_999762774db8_20 : Norm := ⟨"双槐树遗址保护管理机构", "编制遗址保护应急预案，定期组织开展应急演练", .require⟩
theorem cases_999762774db8_20 : Cases norm_999762774db8_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　巩义市人民政府应当建立健全多元运营机制，推进双槐树遗址文物资源的活化利用，促进文化创意产品研发，拓展文化服务内容，发展遗址特色文化和旅游产业。 -/
def norm_999762774db8_24 : Norm := ⟨"巩义市人民政府", "建立健全多元运营机制，推进双槐树遗址文物资源的活化利用，促进文化创意产品研发，拓展文化服务内容，发展遗址特色文化和旅游产业", .require⟩
theorem cases_999762774db8_24 : Cases norm_999762774db8_24 .aligned .opposed := obligation _ _

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
-/
/- 原文节选　第八条　古树名木主管部门应当建立举报制度，公布举报方式，对损害古树名木及古树后备资源的行为及时核查、处理、反馈，并对举报人的相关信息予以保密。 -/
def norm_c7ab1e3d7b23_8 : Norm := ⟨"古树名木主管部门", "建立举报制度，公布举报方式，对损害古树名木及古树后备资源的行为及时核查、处理、反馈，并对举报人的相关信息予以保密", .require⟩
theorem cases_c7ab1e3d7b23_8 : Cases norm_c7ab1e3d7b23_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市古树名木主管部门应当组织编制古树名木及古树后备资源保护专项规划，报市人民政府批准后公布实施。 -/
def norm_c7ab1e3d7b23_10 : Norm := ⟨"市古树名木主管部门", "组织编制古树名木及古树后备资源保护专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_c7ab1e3d7b23_10 : Cases norm_c7ab1e3d7b23_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市古树名木主管部门应当建立专家库，在树龄鉴定、抢救复壮、保护方案审查、移植方案审查等工作中，组织相关专家进行论证。 -/
def norm_c7ab1e3d7b23_12 : Norm := ⟨"市古树名木主管部门", "建立专家库，在树龄鉴定、抢救复壮、保护方案审查、移植方案审查等工作中，组织相关专家进行论证", .require⟩
theorem cases_c7ab1e3d7b23_12 : Cases norm_c7ab1e3d7b23_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市古树名木主管部门应当结合古树名木生物习性、生长现状、保护级别等情况，因地制宜制定古树名木养护技术规范，并定期组织评估，根据评估情况适时调整。 -/
def norm_c7ab1e3d7b23_13 : Norm := ⟨"市古树名木主管部门", "结合古树名木生物习性、生长现状、保护级别等情况，因地制宜制定古树名木养护技术规范，并定期组织评估，根据评估情况适时调整", .require⟩
theorem cases_c7ab1e3d7b23_13 : Cases norm_c7ab1e3d7b23_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　区县（市）古树名木主管部门应当根据古树名木保护需要，及时设置固定支撑架、防护围栏、避雷装置、排水沟渠、视频监控、智慧感知终端等保护设施以及必要的安全警示标识，并做好日常维护管理。 -/
def norm_c7ab1e3d7b23_16 : Norm := ⟨"区县（市）古树名木主管部门", "根据古树名木保护需要，及时设置固定支撑架、防护围栏、避雷装置、排水沟渠、视频监控、智慧感知终端等保护设施以及必要的安全警示标识，并做好日常维护管理", .require⟩
theorem cases_c7ab1e3d7b23_16 : Cases norm_c7ab1e3d7b23_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　区县（市）古树名木主管部门应当组织乡镇人民政府、街道办事处以及养护责任人制定应急预案，预防和减轻重大灾害对古树名木造成损害。 -/
def norm_c7ab1e3d7b23_21 : Norm := ⟨"区县（市）古树名木主管部门", "组织乡镇人民政府、街道办事处以及养护责任人制定应急预案，预防和减轻重大灾害对古树名木造成损害", .require⟩
theorem cases_c7ab1e3d7b23_21 : Cases norm_c7ab1e3d7b23_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市古树名木主管部门应当每五年至少组织一次对古树名木及古树后备资源进行普查，建立图文档案和电子信息数据库，并在普查间隔期内，加强补充调查和日常监测。 -/
def norm_c7ab1e3d7b23_23 : Norm := ⟨"市古树名木主管部门", "每五年至少组织一次对古树名木及古树后备资源进行普查，建立图文档案和电子信息数据库，并在普查间隔期内，加强补充调查和日常监测", .require⟩
theorem cases_c7ab1e3d7b23_23 : Cases norm_c7ab1e3d7b23_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市古树名木主管部门应当利用现代信息技术加强对古树名木及古树后备资源生长势、养护、巡查、移植等情况进行监督检查和实时监测，及时更新数据信息，实行动态管理。 -/
def norm_c7ab1e3d7b23_24 : Norm := ⟨"市古树名木主管部门", "利用现代信息技术加强对古树名木及古树后备资源生长势、养护、巡查、移植等情况进行监督检查和实时监测，及时更新数据信息，实行动态管理", .require⟩
theorem cases_c7ab1e3d7b23_24 : Cases norm_c7ab1e3d7b23_24 .aligned .opposed := obligation _ _

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
-/
/- 原文节选　第八条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。 -/
def norm_c00845561029_8 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_c00845561029_8 : Cases norm_c00845561029_8 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　常务委员会应当建立健全市人民代表大会代表参与立法工作机制，充分发挥代表在立法工作中的作用。 -/
def norm_c00845561029_59 : Norm := ⟨"常务委员会", "建立健全市人民代表大会代表参与立法工作机制，充分发挥代表在立法工作中的作用", .require⟩
theorem cases_c00845561029_59 : Cases norm_c00845561029_59 .aligned .opposed := obligation _ _

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
-/
/- 原文节选　第五十条　城乡规划主管部门应当加强对城市道路、公共服务设施及配套基础设施建设的规划管理和综合协调。 -/
def norm_61601bbe5521_50 : Norm := ⟨"城乡规划主管部门", "加强对城市道路、公共服务设施及配套基础设施建设的规划管理和综合协调", .require⟩
theorem cases_61601bbe5521_50 : Cases norm_61601bbe5521_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　设计单位应当按照城乡规划或者规划条件进行建设工程设计。 -/
def norm_61601bbe5521_55 : Norm := ⟨"设计单位", "按照城乡规划或者规划条件进行建设工程设计", .require⟩
theorem cases_61601bbe5521_55 : Cases norm_61601bbe5521_55 .aligned .opposed := obligation _ _

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
-/
/- 原文节选　第二十六条　城市公共供水企业和自建设施供水单位应当按照国家规定建立水质检测制度，保证供水水质符合国家规定标准，并将检测结果定期报送城市供水行政主管部门和卫生行政主管部门。 -/
def norm_9ce0e58db64b_26 : Norm := ⟨"城市公共供水企业和自建设施供水单位", "按照国家规定建立水质检测制度，保证供水水质符合国家规定标准，并将检测结果定期报送城市供水行政主管部门和卫生行政主管部门", .require⟩
theorem cases_9ce0e58db64b_26 : Cases norm_9ce0e58db64b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市公共供水企业和自建设施供水单位应当按照国家有关规定设置管网测压点，保证供水管网压力达到国家规定的标准。 -/
def norm_9ce0e58db64b_27 : Norm := ⟨"城市公共供水企业和自建设施供水单位", "按照国家有关规定设置管网测压点，保证供水管网压力达到国家规定的标准", .require⟩
theorem cases_9ce0e58db64b_27 : Cases norm_9ce0e58db64b_27 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　二次供水管理单位应当保证二次供水设施完好，保证水质、水压合格。 -/
def norm_9ce0e58db64b_49 : Norm := ⟨"二次供水管理单位", "保证二次供水设施完好，保证水质、水压合格", .require⟩
theorem cases_9ce0e58db64b_49 : Cases norm_9ce0e58db64b_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　城市供水行政主管部门应当加强对二次供水设施清洗、消毒、运行的监督管理。 -/
def norm_9ce0e58db64b_54 : Norm := ⟨"城市供水行政主管部门", "加强对二次供水设施清洗、消毒、运行的监督管理", .require⟩
theorem cases_9ce0e58db64b_54 : Cases norm_9ce0e58db64b_54 .aligned .opposed := obligation _ _

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
-/
/- 原文节选　第八条　城市公共交通主管部门应当会同自然资源和规划、发展改革、财政、公安、国有资产管理、城市管理、城乡建设等部门，根据国土空间规划、城市公共交通规划编制城市公共汽车客运专项规划，报本级人民政府批准。 -/
def norm_30f08d120002_8 : Norm := ⟨"城市公共交通主管部门", "会同自然资源和规划、发展改革、财政、公安、国有资产管理、城市管理、城乡建设等部门，根据国土空间规划、城市公共交通规划编制城市公共汽车客运专项规划，报本级人民政府批准", .require⟩
theorem cases_30f08d120002_8 : Cases norm_30f08d120002_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自迁移、拆除、占用城市公共汽车客运设施。 -/
def norm_30f08d120002_18 : Norm := ⟨"任何单位和个人", "擅自迁移、拆除、占用城市公共汽车客运设施", .forbid⟩
theorem cases_30f08d120002_18 : Cases norm_30f08d120002_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　市人民政府应当结合城市道路建设情况，发展大运量快速公共汽车客运系统。 -/
def norm_30f08d120002_22 : Norm := ⟨"市人民政府", "结合城市道路建设情况，发展大运量快速公共汽车客运系统", .require⟩
theorem cases_30f08d120002_22 : Cases norm_30f08d120002_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市公共交通主管部门应当根据城市公共汽车客运专项规划和城市发展实际设置、调整城市公共汽车客运线路。 -/
def norm_30f08d120002_25 : Norm := ⟨"城市公共交通主管部门", "根据城市公共汽车客运专项规划和城市发展实际设置、调整城市公共汽车客运线路", .require⟩
theorem cases_30f08d120002_25 : Cases norm_30f08d120002_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市公共汽车客运经营者应当按照特许经营协议和行业服务规范，诚信经营、规范服务、安全运营、文明行车。 -/
def norm_30f08d120002_33 : Norm := ⟨"城市公共汽车客运经营者", "按照特许经营协议和行业服务规范，诚信经营、规范服务、安全运营、文明行车", .require⟩
theorem cases_30f08d120002_33 : Cases norm_30f08d120002_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市公共汽车客运经营者应当按照有关规定定期维护和检测运营车辆，保证其技术性能和设施设备完好，符合机动车安全、污染物排放等标准。 -/
def norm_30f08d120002_34 : Norm := ⟨"城市公共汽车客运经营者", "按照有关规定定期维护和检测运营车辆，保证其技术性能和设施设备完好，符合机动车安全、污染物排放等标准", .require⟩
theorem cases_30f08d120002_34 : Cases norm_30f08d120002_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城市公共交通主管部门应当根据公众出行需要，优化配置城市公共汽车客运资源，组织经营者提供大站快线、微循环线路、社区接驳班车、夜间班车以及定制线路等多样化城市公共汽车客运服务。 -/
def norm_30f08d120002_39 : Norm := ⟨"城市公共交通主管部门", "根据公众出行需要，优化配置城市公共汽车客运资源，组织经营者提供大站快线、微循环线路、社区接驳班车、夜间班车以及定制线路等多样化城市公共汽车客运服务", .require⟩
theorem cases_30f08d120002_39 : Cases norm_30f08d120002_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　城市公共交通主管部门应当建立抽查制度，随机抽取检查对象、随机选派检查执法人员，对城市公共汽车客运进行监督检查，并及时向社会公开检查结果。 -/
def norm_30f08d120002_40 : Norm := ⟨"城市公共交通主管部门", "建立抽查制度，随机抽取检查对象、随机选派检查执法人员，对城市公共汽车客运进行监督检查，并及时向社会公开检查结果", .require⟩
theorem cases_30f08d120002_40 : Cases norm_30f08d120002_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　城市公共汽车客运经营者应当建立、健全运营安全管理制度，定期检查各项安全防范措施落实情况，及时消除事故隐患。 -/
def norm_30f08d120002_43 : Norm := ⟨"城市公共汽车客运经营者", "建立、健全运营安全管理制度，定期检查各项安全防范措施落实情况，及时消除事故隐患", .require⟩
theorem cases_30f08d120002_43 : Cases norm_30f08d120002_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城市公共汽车客运经营者应当在城市公共汽车客运车辆和场站醒目位置设置安全警示标识、安全疏散示意图等，为车辆配备灭火器、安全锤等安全应急设备，并定期检查、更换，保证安全应急设备处于良好状态。 -/
def norm_30f08d120002_44 : Norm := ⟨"城市公共汽车客运经营者", "在城市公共汽车客运车辆和场站醒目位置设置安全警示标识、安全疏散示意图等，为车辆配备灭火器、安全锤等安全应急设备，并定期检查、更换，保证安全应急设备处于良好状态", .require⟩
theorem cases_30f08d120002_44 : Cases norm_30f08d120002_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　城市公共交通主管部门应当会同有关部门制定城市公共汽车客运突发事件应急预案，报市、县（市）、上街区人民政府批准。 -/
def norm_30f08d120002_48 : Norm := ⟨"城市公共交通主管部门", "会同有关部门制定城市公共汽车客运突发事件应急预案，报市、县（市）、上街区人民政府批准", .require⟩
theorem cases_30f08d120002_48 : Cases norm_30f08d120002_48 .aligned .opposed := obligation _ _

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
-/
/- 原文节选　第十三条　市容和环境卫生行政主管部门应当加强对责任区市容和环境卫生的监督、检查及考核。 -/
def norm_6c397e3ba8c3_13 : Norm := ⟨"市容和环境卫生行政主管部门", "加强对责任区市容和环境卫生的监督、检查及考核", .require⟩
theorem cases_6c397e3ba8c3_13 : Cases norm_6c397e3ba8c3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得在城市道路和公共场地堆放物料、搭建建（构）筑物或者其他设施。 -/
def norm_6c397e3ba8c3_16 : Norm := ⟨"任何单位和个人", "在城市道路和公共场地堆放物料、搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_6c397e3ba8c3_16 : Cases norm_6c397e3ba8c3_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　任何单位和个人不得擅自占用城市道路、地下通道、人行天桥及其他公共场所设摊经营、兜售物品。 -/
def norm_6c397e3ba8c3_18 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、地下通道、人行天桥及其他公共场所设摊经营、兜售物品", .forbid⟩
theorem cases_6c397e3ba8c3_18 : Cases norm_6c397e3ba8c3_18 .opposed .aligned := prohibition _ _

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
-/
/- 原文节选　第四十一条　房地产中介服务机构及从业人员应当接受房地产市场行政主管部门的监督、指导。 -/
def norm_1f60d6f30c91_41 : Norm := ⟨"房地产中介服务机构及从业人员", "接受房地产市场行政主管部门的监督、指导", .require⟩
theorem cases_1f60d6f30c91_41 : Cases norm_1f60d6f30c91_41 .aligned .opposed := obligation _ _

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
-/
/- 原文节选　第二十三条　房地产开发企业应当按照合同约定将符合交付使用条件的房屋按期交付给买受人。 -/
def norm_5ff23682b654_23 : Norm := ⟨"房地产开发企业", "按照合同约定将符合交付使用条件的房屋按期交付给买受人", .require⟩
theorem cases_5ff23682b654_23 : Cases norm_5ff23682b654_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　房地产开发企业应当在房屋交付使用时，向买受人提供质量保证书和使用说明书。 -/
def norm_5ff23682b654_25 : Norm := ⟨"房地产开发企业", "在房屋交付使用时，向买受人提供质量保证书和使用说明书", .require⟩
theorem cases_5ff23682b654_25 : Cases norm_5ff23682b654_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　房地产开发企业应当按照质量保证书的规定和房屋买卖合同的约定，承担房屋保修责任及由此产生的费用。 -/
def norm_5ff23682b654_26 : Norm := ⟨"房地产开发企业", "按照质量保证书的规定和房屋买卖合同的约定，承担房屋保修责任及由此产生的费用", .require⟩
theorem cases_5ff23682b654_26 : Cases norm_5ff23682b654_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　房地产行政主管部门应当建立房地产开发项目库，为房地产开发企业选择房地产开发项目提供服务。 -/
def norm_5ff23682b654_30 : Norm := ⟨"房地产行政主管部门", "建立房地产开发项目库，为房地产开发企业选择房地产开发项目提供服务", .require⟩
theorem cases_5ff23682b654_30 : Cases norm_5ff23682b654_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　房地产行政主管部门应当建立健全房地产开发企业信用档案体系和房地产开发经营信息系统及统计制度，并定期向社会公布相关信息。 -/
def norm_5ff23682b654_32 : Norm := ⟨"房地产行政主管部门", "建立健全房地产开发企业信用档案体系和房地产开发经营信息系统及统计制度，并定期向社会公布相关信息", .require⟩
theorem cases_5ff23682b654_32 : Cases norm_5ff23682b654_32 .aligned .opposed := obligation _ _

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
-/
/- 原文节选　第六条　市人民政府应当加强对城市更新工作的领导，健全城市更新工作协调机制，统筹全市城市更新工作，研究决定城市更新相关重大事项。 -/
def norm_acfc08276f16_6 : Norm := ⟨"市人民政府", "加强对城市更新工作的领导，健全城市更新工作协调机制，统筹全市城市更新工作，研究决定城市更新相关重大事项", .require⟩
theorem cases_acfc08276f16_6 : Cases norm_acfc08276f16_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立健全城市更新公众参与机制，畅通公众意见表达渠道，依法保障公众在城市更新活动中的知情权、参与权、表达权和监督权。 -/
def norm_acfc08276f16_9 : Norm := ⟨"市人民政府", "建立健全城市更新公众参与机制，畅通公众意见表达渠道，依法保障公众在城市更新活动中的知情权、参与权、表达权和监督权", .require⟩
theorem cases_acfc08276f16_9 : Cases norm_acfc08276f16_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当建立市城市更新项目库，实施动态管理。 -/
def norm_acfc08276f16_18 : Norm := ⟨"市人民政府", "建立市城市更新项目库，实施动态管理", .require⟩
theorem cases_acfc08276f16_18 : Cases norm_acfc08276f16_18 .aligned .opposed := obligation _ _

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
-/
/- 原文节选　第三条　市人民政府应当建立、健全城市道路交通安全工作协调机制，组织发展改革、公安、规划、交通、建设、市政、环境保护等有关部门对城市建设项目进行交通影响评价，制定城市道路发展规划和道路交通安全管理规划，纳入国民经济和社会发展中长期规划及年度计划。 -/
def norm_aa2dbb1b1725_3 : Norm := ⟨"市人民政府", "建立、健全城市道路交通安全工作协调机制，组织发展改革、公安、规划、交通、建设、市政、环境保护等有关部门对城市建设项目进行交通影响评价，制定城市道路发展规划和道路交通安全管理规划，纳入国民经济和社会发展中长期规划及年度计划", .require⟩
theorem cases_aa2dbb1b1725_3 : Cases norm_aa2dbb1b1725_3 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市公安机关交通管理部门应当记录并无偿提供机动车、机动车驾驶人的交通安全违法行为记录、累积记分和发生交通事故情况等信息。 -/
def norm_aa2dbb1b1725_12 : Norm := ⟨"市公安机关交通管理部门", "记录并无偿提供机动车、机动车驾驶人的交通安全违法行为记录、累积记分和发生交通事故情况等信息", .require⟩
theorem cases_aa2dbb1b1725_12 : Cases norm_aa2dbb1b1725_12 .aligned .opposed := obligation _ _

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
-/
/- 原文节选　第六条　市人民政府应当根据污染防治的要求，建立统一有效、分工明确的监管治理体系，并加强整体统筹协调。 -/
def norm_9879d3c21ec6_6 : Norm := ⟨"市人民政府", "根据污染防治的要求，建立统一有效、分工明确的监管治理体系，并加强整体统筹协调", .require⟩
theorem cases_9879d3c21ec6_6 : Cases norm_9879d3c21ec6_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当组织生态环境、发展和改革、自然资源和规划等有关部门和县（市）、区人民政府，根据本市国土空间规划和国家、省有关规定，编制本市大气污染防治相关规划。 -/
def norm_9879d3c21ec6_7 : Norm := ⟨"市人民政府", "组织生态环境、发展和改革、自然资源和规划等有关部门和县（市）、区人民政府，根据本市国土空间规划和国家、省有关规定，编制本市大气污染防治相关规划", .require⟩
theorem cases_9879d3c21ec6_7 : Cases norm_9879d3c21ec6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市生态环境主管部门应当建立和完善大气环境质量和大气污染源监测网络，定期发布本行政区域的大气环境质量信息，并逐步开展大气环境质量预报工作。 -/
def norm_9879d3c21ec6_11 : Norm := ⟨"市生态环境主管部门", "建立和完善大气环境质量和大气污染源监测网络，定期发布本行政区域的大气环境质量信息，并逐步开展大气环境质量预报工作", .require⟩
theorem cases_9879d3c21ec6_11 : Cases norm_9879d3c21ec6_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。 -/
def norm_9879d3c21ec6_23 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账", .require⟩
theorem cases_9879d3c21ec6_23 : Cases norm_9879d3c21ec6_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　建设单位应当将扬尘污染防治费用列入工程造价，在施工合同中明确施工单位的扬尘污染防治责任。 -/
def norm_9879d3c21ec6_38 : Norm := ⟨"建设单位", "将扬尘污染防治费用列入工程造价，在施工合同中明确施工单位的扬尘污染防治责任", .require⟩
theorem cases_9879d3c21ec6_38 : Cases norm_9879d3c21ec6_38 .aligned .opposed := obligation _ _

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
-/
/- 原文节选　第十一条　郑州市文物行政部门应当会同有关职能部门和登封市人民政府，对嵩山历史建筑群的保护状况进行定期监测，提出监测评估报告，并报郑州市人民政府和上级文物行政部门。 -/
def norm_77057484193a_11 : Norm := ⟨"郑州市文物行政部门", "会同有关职能部门和登封市人民政府，对嵩山历史建筑群的保护状况进行定期监测，提出监测评估报告，并报郑州市人民政府和上级文物行政部门", .require⟩
theorem cases_77057484193a_11 : Cases norm_77057484193a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　登封市人民政府应当组织文物、国土资源、水行政等有关部门加强对嵩山历史建筑周围的地质监测和地质灾害评估，防治山体滑坡、地面塌陷等灾害，确保文物安全。 -/
def norm_77057484193a_12 : Norm := ⟨"登封市人民政府", "组织文物、国土资源、水行政等有关部门加强对嵩山历史建筑周围的地质监测和地质灾害评估，防治山体滑坡、地面塌陷等灾害，确保文物安全", .require⟩
theorem cases_77057484193a_12 : Cases norm_77057484193a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　登封市有关部门和单位应当按照嵩山历史建筑群详细规划的要求，做好嵩山历史建筑保护范围和建设控制地带内的绿化工作，加强生态环境保护和污染防治监督管理，维护自然环境风貌。 -/
def norm_77057484193a_13 : Norm := ⟨"登封市有关部门和单位", "按照嵩山历史建筑群详细规划的要求，做好嵩山历史建筑保护范围和建设控制地带内的绿化工作，加强生态环境保护和污染防治监督管理，维护自然环境风貌", .require⟩
theorem cases_77057484193a_13 : Cases norm_77057484193a_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　文物行政部门应当建立嵩山历史建筑群资料档案信息库，完善嵩山历史建筑群学术、史志、维修、监测等相关的文字和影像资料的搜集、编纂和管理制度。 -/
def norm_77057484193a_25 : Norm := ⟨"文物行政部门", "建立嵩山历史建筑群资料档案信息库，完善嵩山历史建筑群学术、史志、维修、监测等相关的文字和影像资料的搜集、编纂和管理制度", .require⟩
theorem cases_77057484193a_25 : Cases norm_77057484193a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　文物行政部门应当建立嵩山历史建筑群保护管理专家咨询制度。 -/
def norm_77057484193a_26 : Norm := ⟨"文物行政部门", "建立嵩山历史建筑群保护管理专家咨询制度", .require⟩
theorem cases_77057484193a_26 : Cases norm_77057484193a_26 .aligned .opposed := obligation _ _

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
-/
/- 原文节选　第七条　任何单位和个人不得损害滨河公园的设施。 -/
def norm_2e5743afd033_7 : Norm := ⟨"任何单位和个人", "损害滨河公园的设施", .forbid⟩
theorem cases_2e5743afd033_7 : Cases norm_2e5743afd033_7 .opposed .aligned := prohibition _ _

/- 原文节选　第八条　沿滨河公园各区人民政府和市人民政府有关部门应当在各自的职责范围内，协同做好滨河公园的建设管理工作。 -/
def norm_2e5743afd033_8 : Norm := ⟨"沿滨河公园各区人民政府和市人民政府有关部门", "在各自的职责范围内，协同做好滨河公园的建设管理工作", .require⟩
theorem cases_2e5743afd033_8 : Cases norm_2e5743afd033_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　滨河公园管理机构应当在规划红线上设置明显的界限标志。 -/
def norm_2e5743afd033_14 : Norm := ⟨"滨河公园管理机构", "在规划红线上设置明显的界限标志", .require⟩
theorem cases_2e5743afd033_14 : Cases norm_2e5743afd033_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府及有关部门应当利用达标的工业循环水、净化处理废水、地下水、人防工程积水、地表水等多种方式为滨河公园提供水源，并保证适当水量。 -/
def norm_2e5743afd033_15 : Norm := ⟨"市人民政府及有关部门", "利用达标的工业循环水、净化处理废水、地下水、人防工程积水、地表水等多种方式为滨河公园提供水源，并保证适当水量", .require⟩
theorem cases_2e5743afd033_15 : Cases norm_2e5743afd033_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市滨河公园行政主管部门应当会同市防汛指挥机构拟定滨河公园内的河道防洪方案，并报市人民政府批准。 -/
def norm_2e5743afd033_16 : Norm := ⟨"市滨河公园行政主管部门", "会同市防汛指挥机构拟定滨河公园内的河道防洪方案，并报市人民政府批准", .require⟩
theorem cases_2e5743afd033_16 : Cases norm_2e5743afd033_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　滨河公园管理机构应当定期蓄水、排水，保持河道内常年有水，并及时打捞漂浮物，保持水面清洁。 -/
def norm_2e5743afd033_17 : Norm := ⟨"滨河公园管理机构", "定期蓄水、排水，保持河道内常年有水，并及时打捞漂浮物，保持水面清洁", .require⟩
theorem cases_2e5743afd033_17 : Cases norm_2e5743afd033_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　滨河公园管理机构应当加强公园的人行道、照明设施、井泵及其附属设施等的养护、维修，保证其处于完好状态和正常运转。 -/
def norm_2e5743afd033_20 : Norm := ⟨"滨河公园管理机构", "加强公园的人行道、照明设施、井泵及其附属设施等的养护、维修，保证其处于完好状态和正常运转", .require⟩
theorem cases_2e5743afd033_20 : Cases norm_2e5743afd033_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　滨河公园管理机构应当设置供游人休息、娱乐的公用设施，并负责维护和管理。 -/
def norm_2e5743afd033_23 : Norm := ⟨"滨河公园管理机构", "设置供游人休息、娱乐的公用设施，并负责维护和管理", .require⟩
theorem cases_2e5743afd033_23 : Cases norm_2e5743afd033_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　滨河公园管理机构应当根据滨河公园园林绿化规划，建设游览景区、公共绿地、建筑小品等园林设施。 -/
def norm_2e5743afd033_25 : Norm := ⟨"滨河公园管理机构", "根据滨河公园园林绿化规划，建设游览景区、公共绿地、建筑小品等园林设施", .require⟩
theorem cases_2e5743afd033_25 : Cases norm_2e5743afd033_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　滨河公园管理机构应当根据滨河公园环境卫生规划，设置公共厕所、果皮箱等环境卫生设施，并负责维修、养护和管理。 -/
def norm_2e5743afd033_33 : Norm := ⟨"滨河公园管理机构", "根据滨河公园环境卫生规划，设置公共厕所、果皮箱等环境卫生设施，并负责维修、养护和管理", .require⟩
theorem cases_2e5743afd033_33 : Cases norm_2e5743afd033_33 .aligned .opposed := obligation _ _

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
-/
/- 原文节选　第七条　市政工程管理机构应当加强城市道路的养护维修，保持路面平整、设施完好，提高通行能力和服务水平。 -/
def norm_dacd27a390c5_7 : Norm := ⟨"市政工程管理机构", "加强城市道路的养护维修，保持路面平整、设施完好，提高通行能力和服务水平", .require⟩
theorem cases_dacd27a390c5_7 : Cases norm_dacd27a390c5_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市市政工程管理机构应当维护城市排水设施的完好，保持管渠畅通和设施的正常运行。 -/
def norm_dacd27a390c5_25 : Norm := ⟨"市市政工程管理机构", "维护城市排水设施的完好，保持管渠畅通和设施的正常运行", .require⟩
theorem cases_dacd27a390c5_25 : Cases norm_dacd27a390c5_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市市政工程管理机构应当定期检测排水用户排放的污水水质，建立污水水质档案。 -/
def norm_dacd27a390c5_32 : Norm := ⟨"市市政工程管理机构", "定期检测排水用户排放的污水水质，建立污水水质档案", .require⟩
theorem cases_dacd27a390c5_32 : Cases norm_dacd27a390c5_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市市政工程管理机构应当做好城市防洪河道的清障、清淤和防洪设施的检查、维修工作，保证河道流水畅通和防洪设施完好。 -/
def norm_dacd27a390c5_36 : Norm := ⟨"市市政工程管理机构", "做好城市防洪河道的清障、清淤和防洪设施的检查、维修工作，保证河道流水畅通和防洪设施完好", .require⟩
theorem cases_dacd27a390c5_36 : Cases norm_dacd27a390c5_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市市政工程管理机构应当加强城市道路照明设施的养护维修，及时组织排除故障，确保城市道路照明设施正常发挥功能。 -/
def norm_dacd27a390c5_43 : Norm := ⟨"市市政工程管理机构", "加强城市道路照明设施的养护维修，及时组织排除故障，确保城市道路照明设施正常发挥功能", .require⟩
theorem cases_dacd27a390c5_43 : Cases norm_dacd27a390c5_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市政工程管理机构应当建立经常性检查制度，明确责任地段和责任人员，加强对市政工程设施的维修、养护。 -/
def norm_dacd27a390c5_51 : Norm := ⟨"市政工程管理机构", "建立经常性检查制度，明确责任地段和责任人员，加强对市政工程设施的维修、养护", .require⟩
theorem cases_dacd27a390c5_51 : Cases norm_dacd27a390c5_51 .aligned .opposed := obligation _ _

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
-/
/- 原文节选　第五条　建筑市场相关行业协会应当按照法律、法规规定实行行业自律，引导行业健康发展。 -/
def norm_3cff60a6dfe5_5 : Norm := ⟨"建筑市场相关行业协会", "按照法律、法规规定实行行业自律，引导行业健康发展", .require⟩
theorem cases_3cff60a6dfe5_5 : Cases norm_3cff60a6dfe5_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　施工合同双方当事人应当约定工程合同价款，明确预付款、进度款、竣工结算款的支付方式、时间等，并按照合同约定履行。 -/
def norm_3cff60a6dfe5_17 : Norm := ⟨"施工合同双方当事人", "约定工程合同价款，明确预付款、进度款、竣工结算款的支付方式、时间等，并按照合同约定履行", .require⟩
theorem cases_3cff60a6dfe5_17 : Cases norm_3cff60a6dfe5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　建设单位应当委托具有相应资质的检测机构对工程质量进行检测。 -/
def norm_3cff60a6dfe5_21 : Norm := ⟨"建设单位", "委托具有相应资质的检测机构对工程质量进行检测", .require⟩
theorem cases_3cff60a6dfe5_21 : Cases norm_3cff60a6dfe5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设工程相关单位应当依法订立劳务分包合同。 -/
def norm_3cff60a6dfe5_25 : Norm := ⟨"建设工程相关单位", "依法订立劳务分包合同", .require⟩
theorem cases_3cff60a6dfe5_25 : Cases norm_3cff60a6dfe5_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市城乡建设行政主管部门应当建立工程造价信息数据库，定期测算、发布建设工程市场价格信息和建设工程造价指标，测算并编制补充定额缺项子目。 -/
def norm_3cff60a6dfe5_36 : Norm := ⟨"市城乡建设行政主管部门", "建立工程造价信息数据库，定期测算、发布建设工程市场价格信息和建设工程造价指标，测算并编制补充定额缺项子目", .require⟩
theorem cases_3cff60a6dfe5_36 : Cases norm_3cff60a6dfe5_36 .aligned .opposed := obligation _ _

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
-/
/- 原文节选　第十二条　勘察单位应当在勘察报告中注明复杂地形、地质情况和可能发生滑坡、坍塌等地质灾害的部位，提出防止施工安全事故发生的意见。 -/
def norm_679eae8673c3_12 : Norm := ⟨"勘察单位", "在勘察报告中注明复杂地形、地质情况和可能发生滑坡、坍塌等地质灾害的部位，提出防止施工安全事故发生的意见", .require⟩
theorem cases_679eae8673c3_12 : Cases norm_679eae8673c3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　设计单位应当在设计文件中对超限结构、大跨度、深基坑、高支模、隧道以及采用新结构、新材料、新工艺、新技术和特殊结构的建设工程，提出保障施工安全和预防安全事故的措施建议，并向施工现场派驻设计代表，处理与设计有关的安全问题。 -/
def norm_679eae8673c3_13 : Norm := ⟨"设计单位", "在设计文件中对超限结构、大跨度、深基坑、高支模、隧道以及采用新结构、新材料、新工艺、新技术和特殊结构的建设工程，提出保障施工安全和预防安全事故的措施建议，并向施工现场派驻设计代表，处理与设计有关的安全问题", .require⟩
theorem cases_679eae8673c3_13 : Cases norm_679eae8673c3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　施工企业应当依法为从业人员办理工伤保险。 -/
def norm_679eae8673c3_18 : Norm := ⟨"施工企业", "依法为从业人员办理工伤保险", .require⟩
theorem cases_679eae8673c3_18 : Cases norm_679eae8673c3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　施工企业应当按照规定对从业人员进行安全生产、文明施工、绿色施工教育培训，建立个人电子培训档案。 -/
def norm_679eae8673c3_20 : Norm := ⟨"施工企业", "按照规定对从业人员进行安全生产、文明施工、绿色施工教育培训，建立个人电子培训档案", .require⟩
theorem cases_679eae8673c3_20 : Cases norm_679eae8673c3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　监理单位应当依法履行监理职责，将施工安全管理的内容、方法和措施纳入监理规划及其实施细则。 -/
def norm_679eae8673c3_21 : Norm := ⟨"监理单位", "依法履行监理职责，将施工安全管理的内容、方法和措施纳入监理规划及其实施细则", .require⟩
theorem cases_679eae8673c3_21 : Cases norm_679eae8673c3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　监理单位应当为工程项目配备与工程规模和技术要求相适应的安全监理人员。 -/
def norm_679eae8673c3_22 : Norm := ⟨"监理单位", "为工程项目配备与工程规模和技术要求相适应的安全监理人员", .require⟩
theorem cases_679eae8673c3_22 : Cases norm_679eae8673c3_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　施工企业应当落实安全生产、文明施工、绿色施工措施。 -/
def norm_679eae8673c3_25 : Norm := ⟨"施工企业", "落实安全生产、文明施工、绿色施工措施", .require⟩
theorem cases_679eae8673c3_25 : Cases norm_679eae8673c3_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　建设工程安全监督管理机构应当对已经办理施工许可证等开工手续的建设工程实施监督，并制定监督工作计划，明确工程监督人员、监督时间、监督频次、监督内容。 -/
def norm_679eae8673c3_33 : Norm := ⟨"建设工程安全监督管理机构", "对已经办理施工许可证等开工手续的建设工程实施监督，并制定监督工作计划，明确工程监督人员、监督时间、监督频次、监督内容", .require⟩
theorem cases_679eae8673c3_33 : Cases norm_679eae8673c3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城乡建设行政主管部门及其建设工程安全监督管理机构应当依法加强施工安全行政执法。 -/
def norm_679eae8673c3_35 : Norm := ⟨"城乡建设行政主管部门及其建设工程安全监督管理机构", "依法加强施工安全行政执法", .require⟩
theorem cases_679eae8673c3_35 : Cases norm_679eae8673c3_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城乡建设行政主管部门应当应用信息化手段实施安全监督，建立施工安全监管信息平台，建设电子执法制度，实现信息共享。 -/
def norm_679eae8673c3_38 : Norm := ⟨"城乡建设行政主管部门", "应用信息化手段实施安全监督，建立施工安全监管信息平台，建设电子执法制度，实现信息共享", .require⟩
theorem cases_679eae8673c3_38 : Cases norm_679eae8673c3_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城乡建设行政主管部门及其建设工程安全监督管理机构应当对施工企业的生产安全事故应急救援工作进行指导检查。 -/
def norm_679eae8673c3_39 : Norm := ⟨"城乡建设行政主管部门及其建设工程安全监督管理机构", "对施工企业的生产安全事故应急救援工作进行指导检查", .require⟩
theorem cases_679eae8673c3_39 : Cases norm_679eae8673c3_39 .aligned .opposed := obligation _ _

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
-/
/- 原文节选　第二十二条　任何单位和个人不得伪造、变造、涂改、租借、倒卖户外广告设置许可证。 -/
def norm_f317c6cba3f7_22 : Norm := ⟨"任何单位和个人", "伪造、变造、涂改、租借、倒卖户外广告设置许可证", .forbid⟩
theorem cases_f317c6cba3f7_22 : Cases norm_f317c6cba3f7_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　城市管理行政主管部门应当加强户外广告工作的监督和检查，建立行政执法公示、执法全过程记录、执法巡查和安全检查制度，及时查处户外广告设置过程中的违法行为。 -/
def norm_f317c6cba3f7_29 : Norm := ⟨"城市管理行政主管部门", "加强户外广告工作的监督和检查，建立行政执法公示、执法全过程记录、执法巡查和安全检查制度，及时查处户外广告设置过程中的违法行为", .require⟩
theorem cases_f317c6cba3f7_29 : Cases norm_f317c6cba3f7_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理行政主管部门和其他行政主管部门应当建立户外广告设置的行政许可信息互通机制，实现信息共享，方便公众查询、监督。 -/
def norm_f317c6cba3f7_30 : Norm := ⟨"城市管理行政主管部门和其他行政主管部门", "建立户外广告设置的行政许可信息互通机制，实现信息共享，方便公众查询、监督", .require⟩
theorem cases_f317c6cba3f7_30 : Cases norm_f317c6cba3f7_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市管理行政主管部门应当建立户外广告违法设置查处信息公开制度，对违法单位或者个人进行曝光，并将其不良记录纳入征信系统。 -/
def norm_f317c6cba3f7_31 : Norm := ⟨"城市管理行政主管部门", "建立户外广告违法设置查处信息公开制度，对违法单位或者个人进行曝光，并将其不良记录纳入征信系统", .require⟩
theorem cases_f317c6cba3f7_31 : Cases norm_f317c6cba3f7_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市管理行政主管部门和其他行政主管部门应当建立健全户外广告和招牌举报、投诉处理制度。 -/
def norm_f317c6cba3f7_32 : Norm := ⟨"城市管理行政主管部门和其他行政主管部门", "建立健全户外广告和招牌举报、投诉处理制度", .require⟩
theorem cases_f317c6cba3f7_32 : Cases norm_f317c6cba3f7_32 .aligned .opposed := obligation _ _

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
-/
/- 原文节选　第四十条　市住房保障和房地产管理部门应当建立房屋使用安全动态管理制度，定期组织房屋安全普查和危险房屋排查。 -/
def norm_46296775661d_40 : Norm := ⟨"市住房保障和房地产管理部门", "建立房屋使用安全动态管理制度，定期组织房屋安全普查和危险房屋排查", .require⟩
theorem cases_46296775661d_40 : Cases norm_46296775661d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市住房保障和房地产管理部门应当建立全市统一的房屋使用安全管理信息系统，纳入市大数据管理平台，实现信息共享，并为公众查询提供便利服务。 -/
def norm_46296775661d_41 : Norm := ⟨"市住房保障和房地产管理部门", "建立全市统一的房屋使用安全管理信息系统，纳入市大数据管理平台，实现信息共享，并为公众查询提供便利服务", .require⟩
theorem cases_46296775661d_41 : Cases norm_46296775661d_41 .aligned .opposed := obligation _ _

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
-/
/- 原文节选　第二十一条　被督导单位应当配合教育督导机构开展督导工作。 -/
def norm_e4da6c259e93_21 : Norm := ⟨"被督导单位", "配合教育督导机构开展督导工作", .require⟩
theorem cases_e4da6c259e93_21 : Cases norm_e4da6c259e93_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　教育督导机构应当定期向本级人民政府和上一级教育督导机构报告教育督导工作情况，提出改进教育工作的意见和建议。 -/
def norm_e4da6c259e93_24 : Norm := ⟨"教育督导机构", "定期向本级人民政府和上一级教育督导机构报告教育督导工作情况，提出改进教育工作的意见和建议", .require⟩
theorem cases_e4da6c259e93_24 : Cases norm_e4da6c259e93_24 .aligned .opposed := obligation _ _

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
-/
/- 原文节选　第二十条　机动车维修经营者应当对承修的机动车辆予以登记，建立档案，如实记载承修车辆基本情况、送修人基本情况、维修项目、送修时间、作业人员、维修结果等内容。 -/
def norm_cb80a7714523_20 : Norm := ⟨"机动车维修经营者", "对承修的机动车辆予以登记，建立档案，如实记载承修车辆基本情况、送修人基本情况、维修项目、送修时间、作业人员、维修结果等内容", .require⟩
theorem cases_cb80a7714523_20 : Cases norm_cb80a7714523_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　机动车维修经营者应当向托修方开具机动车维修业专用发票，并随发票交付工时、配件及材料费清单。 -/
def norm_cb80a7714523_21 : Norm := ⟨"机动车维修经营者", "向托修方开具机动车维修业专用发票，并随发票交付工时、配件及材料费清单", .require⟩
theorem cases_cb80a7714523_21 : Cases norm_cb80a7714523_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　机动车维修经营者不得采用不正当竞争手段招揽业务。 -/
def norm_cb80a7714523_24 : Norm := ⟨"机动车维修经营者", "采用不正当竞争手段招揽业务", .forbid⟩
theorem cases_cb80a7714523_24 : Cases norm_cb80a7714523_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　机动车维修经营者应当建立健全维修质量保证体系。 -/
def norm_cb80a7714523_25 : Norm := ⟨"机动车维修经营者", "建立健全维修质量保证体系", .require⟩
theorem cases_cb80a7714523_25 : Cases norm_cb80a7714523_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　机动车维修经营者必须严格执行国家标准、行业标准和地方标准，并按机动车维修技术标准和规范维修。 -/
def norm_cb80a7714523_26 : Norm := ⟨"机动车维修经营者", "严格执行国家标准、行业标准和地方标准，并按机动车维修技术标准和规范维修", .require⟩
theorem cases_cb80a7714523_26 : Cases norm_cb80a7714523_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　机动车维修管理机构应当建立机动车维修市场公告制度，定期将机动车维修违法经营行为的查处情况和投诉情况向社会公布。 -/
def norm_cb80a7714523_35 : Norm := ⟨"机动车维修管理机构", "建立机动车维修市场公告制度，定期将机动车维修违法经营行为的查处情况和投诉情况向社会公布", .require⟩
theorem cases_cb80a7714523_35 : Cases norm_cb80a7714523_35 .aligned .opposed := obligation _ _

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
-/
/- 原文节选　第十条　市人民政府应当建立健全与周边行政区域的极端天气联防联控机制，推动跨区域、跨部门一体化联防，实行极端天气应对的信息共享、应急资源合作、重大应急措施联动。 -/
def norm_9eb365395497_10 : Norm := ⟨"市人民政府", "建立健全与周边行政区域的极端天气联防联控机制，推动跨区域、跨部门一体化联防，实行极端天气应对的信息共享、应急资源合作、重大应急措施联动", .require⟩
theorem cases_9eb365395497_10 : Cases norm_9eb365395497_10 .aligned .opposed := obligation _ _

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
-/
/- 原文节选　第三条　各级人民政府应当加强对殡葬管理工作的领导，组织协调有关部门、单位及时研究处理殡葬管理工作的有关事宜。 -/
def norm_4793a41b5594_3 : Norm := ⟨"各级人民政府", "加强对殡葬管理工作的领导，组织协调有关部门、单位及时研究处理殡葬管理工作的有关事宜", .require⟩
theorem cases_4793a41b5594_3 : Cases norm_4793a41b5594_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市民政部门应当拟定殡仪馆、殡仪服务站、骨灰堂、公墓等殡葬设施的建设规划，报市人民政府批准后执行。 -/
def norm_4793a41b5594_6 : Norm := ⟨"市民政部门", "拟定殡仪馆、殡仪服务站、骨灰堂、公墓等殡葬设施的建设规划，报市人民政府批准后执行", .require⟩
theorem cases_4793a41b5594_6 : Cases norm_4793a41b5594_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当采取有效措施，积极推进丧葬习俗改革。 -/
def norm_4793a41b5594_25 : Norm := ⟨"各级人民政府", "采取有效措施，积极推进丧葬习俗改革", .require⟩
theorem cases_4793a41b5594_25 : Cases norm_4793a41b5594_25 .aligned .opposed := obligation _ _

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
-/
/- 原文节选　第八条　村（居）民委员会应当对辖区内独居老人、留守儿童、残疾人等特殊人群进行登记，并在乡镇人民政府、街道办事处的指导下，协助开展针对性的消防安全宣传教育和帮扶。 -/
def norm_7c90de807578_8 : Norm := ⟨"村（居）民委员会", "对辖区内独居老人、留守儿童、残疾人等特殊人群进行登记，并在乡镇人民政府、街道办事处的指导下，协助开展针对性的消防安全宣传教育和帮扶", .require⟩
theorem cases_7c90de807578_8 : Cases norm_7c90de807578_8 .aligned .opposed := obligation _ _

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
-/
/- 原文节选　第十一条　涉案物品价格鉴证机构应当出具统一格式的涉案物品价格鉴证结论书，价格鉴证人员应在涉案物品价格鉴证结论书上签名，并加盖价格鉴证机构印章。 -/
def norm_0db41c3d6b38_11 : Norm := ⟨"涉案物品价格鉴证机构", "出具统一格式的涉案物品价格鉴证结论书，价格鉴证人员应在涉案物品价格鉴证结论书上签名，并加盖价格鉴证机构印章", .require⟩
theorem cases_0db41c3d6b38_11 : Cases norm_0db41c3d6b38_11 .aligned .opposed := obligation _ _

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
-/
/- 原文节选　第十一条　市自然资源和规划主管部门应当会同市林业行政等有关部门，定期开展全市湿地资源调查，建立湿地资源档案。 -/
def norm_2f7b9219ebfa_11 : Norm := ⟨"市自然资源和规划主管部门", "会同市林业行政等有关部门，定期开展全市湿地资源调查，建立湿地资源档案", .require⟩
theorem cases_2f7b9219ebfa_11 : Cases norm_2f7b9219ebfa_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市林业行政部门应当在湿地资源调查的基础上，依据市国土空间规划和省湿地保护规划，会同发展改革、自然资源和规划、生态环境、水行政、河务等部门编制全市湿地保护规划，报市人民政府批准后实施。 -/
def norm_2f7b9219ebfa_12 : Norm := ⟨"市林业行政部门", "在湿地资源调查的基础上，依据市国土空间规划和省湿地保护规划，会同发展改革、自然资源和规划、生态环境、水行政、河务等部门编制全市湿地保护规划，报市人民政府批准后实施", .require⟩
theorem cases_2f7b9219ebfa_12 : Cases norm_2f7b9219ebfa_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当加强对县（市、区）人民政府湿地保护工作的监督检查，实行目标责任制。 -/
def norm_2f7b9219ebfa_31 : Norm := ⟨"市人民政府", "加强对县（市、区）人民政府湿地保护工作的监督检查，实行目标责任制", .require⟩
theorem cases_2f7b9219ebfa_31 : Cases norm_2f7b9219ebfa_31 .aligned .opposed := obligation _ _

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
-/
/- 原文节选　第十二条　任何单位和个人不得擅自增设、改装、拆除燃气设施。 -/
def norm_c436ee3d9097_12 : Norm := ⟨"任何单位和个人", "擅自增设、改装、拆除燃气设施", .forbid⟩
theorem cases_c436ee3d9097_12 : Cases norm_c436ee3d9097_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　设立燃气企业应当符合国家规定的条件，经市、县（市、区）燃气行政主管部门批准，取得燃气经营许可证。 -/
def norm_c436ee3d9097_14 : Norm := ⟨"设立燃气企业", "符合国家规定的条件，经市、县（市、区）燃气行政主管部门批准，取得燃气经营许可证", .require⟩
theorem cases_c436ee3d9097_14 : Cases norm_c436ee3d9097_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　燃气企业应当设置并向社会公布抢险、抢修电话，实行二十四小时值班制度。 -/
def norm_c436ee3d9097_18 : Norm := ⟨"燃气企业", "设置并向社会公布抢险、抢修电话，实行二十四小时值班制度", .require⟩
theorem cases_c436ee3d9097_18 : Cases norm_c436ee3d9097_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气企业必须建立安全检查、维修养护、事故抢修制度，加强对燃气设施的维修和管理，并定期对燃气设施进行检修，及时排除、处理燃气设施故障和事故，确保燃气设施安全运行和正常供气。 -/
def norm_c436ee3d9097_32 : Norm := ⟨"燃气企业", "建立安全检查、维修养护、事故抢修制度，加强对燃气设施的维修和管理，并定期对燃气设施进行检修，及时排除、处理燃气设施故障和事故，确保燃气设施安全运行和正常供气", .require⟩
theorem cases_c436ee3d9097_32 : Cases norm_c436ee3d9097_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　任何单位和个人不得限定燃气用户购买指定地点或者指定品牌的燃气器具。 -/
def norm_c436ee3d9097_37 : Norm := ⟨"任何单位和个人", "限定燃气用户购买指定地点或者指定品牌的燃气器具", .forbid⟩
theorem cases_c436ee3d9097_37 : Cases norm_c436ee3d9097_37 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　燃气企业应当宣传安全使用燃气常识，指导用户安全使用燃气。 -/
def norm_c436ee3d9097_40 : Norm := ⟨"燃气企业", "宣传安全使用燃气常识，指导用户安全使用燃气", .require⟩
theorem cases_c436ee3d9097_40 : Cases norm_c436ee3d9097_40 .aligned .opposed := obligation _ _

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
-/
/- 原文节选　第七条　市物业管理行业协会应当加强行业自律，规范从业行为，调解行业纠纷，督促物业服务人及从业人员依法经营、诚信服务、提升物业服务水平，推动物业服务行业健康发展。 -/
def norm_b41c2e8766ba_7 : Norm := ⟨"市物业管理行业协会", "加强行业自律，规范从业行为，调解行业纠纷，督促物业服务人及从业人员依法经营、诚信服务、提升物业服务水平，推动物业服务行业健康发展", .require⟩
theorem cases_b41c2e8766ba_7 : Cases norm_b41c2e8766ba_7 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　建设单位应当在物业服务区域内公布维修联系方式，按照规定或者合同约定履行物业保修责任。 -/
def norm_b41c2e8766ba_51 : Norm := ⟨"建设单位", "在物业服务区域内公布维修联系方式，按照规定或者合同约定履行物业保修责任", .require⟩
theorem cases_b41c2e8766ba_51 : Cases norm_b41c2e8766ba_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　业主应当按照规定足额交存专项维修资金。 -/
def norm_b41c2e8766ba_55 : Norm := ⟨"业主", "按照规定足额交存专项维修资金", .require⟩
theorem cases_b41c2e8766ba_55 : Cases norm_b41c2e8766ba_55 .aligned .opposed := obligation _ _

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
-/
/- 原文节选　第八条　市林业行政主管部门应当会同市发展改革、财政、国土资源、农业、规划等有关部门和有关县（市）、区人民政府，依据森林生态城总体规划编制森林生态城控制性详细规划并制定生态林年度建设计划，经市人民政府批准后，由市林业行政主管部门和相关县（市）、区人民政府组织实施。 -/
def norm_ffd240a1b87f_8 : Norm := ⟨"市林业行政主管部门", "会同市发展改革、财政、国土资源、农业、规划等有关部门和有关县（市）、区人民政府，依据森林生态城总体规划编制森林生态城控制性详细规划并制定生态林年度建设计划，经市人民政府批准后，由市林业行政主管部门和相关县（市）、区人民政府组织实施", .require⟩
theorem cases_ffd240a1b87f_8 : Cases norm_ffd240a1b87f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　营造生态林所用种苗的生产单位应当保证种苗质量。 -/
def norm_ffd240a1b87f_18 : Norm := ⟨"营造生态林所用种苗的生产单位", "保证种苗质量", .require⟩
theorem cases_ffd240a1b87f_18 : Cases norm_ffd240a1b87f_18 .aligned .opposed := obligation _ _

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
-/
/- 原文节选　第五条　各级人民政府应当本着十分珍惜、节约使用、有效保护的原则，加强矿产资源开发利用的监督管理工作。 -/
def norm_6360480652f7_5 : Norm := ⟨"各级人民政府", "本着十分珍惜、节约使用、有效保护的原则，加强矿产资源开发利用的监督管理工作", .require⟩
theorem cases_6360480652f7_5 : Cases norm_6360480652f7_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上矿产资源主管部门应当依法对采矿权人合理开发利用矿产资源等情况进行年度检查。 -/
def norm_6360480652f7_18 : Norm := ⟨"县级以上矿产资源主管部门", "依法对采矿权人合理开发利用矿产资源等情况进行年度检查", .require⟩
theorem cases_6360480652f7_18 : Cases norm_6360480652f7_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　采矿权人应当在发证机关核定的矿区范围内开采矿产资源。 -/
def norm_6360480652f7_22 : Norm := ⟨"采矿权人", "在发证机关核定的矿区范围内开采矿产资源", .require⟩
theorem cases_6360480652f7_22 : Cases norm_6360480652f7_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　采矿权人应当按照发证机关核准的开采方案或开采设计进行采掘活动。 -/
def norm_6360480652f7_23 : Norm := ⟨"采矿权人", "按照发证机关核准的开采方案或开采设计进行采掘活动", .require⟩
theorem cases_6360480652f7_23 : Cases norm_6360480652f7_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　采矿权人应当按照有关规定向矿产资源主管部门报送实测采掘工程图。 -/
def norm_6360480652f7_24 : Norm := ⟨"采矿权人", "按照有关规定向矿产资源主管部门报送实测采掘工程图", .require⟩
theorem cases_6360480652f7_24 : Cases norm_6360480652f7_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　采矿权人必须按照有关规定缴纳矿产资源补偿费。 -/
def norm_6360480652f7_33 : Norm := ⟨"采矿权人", "按照有关规定缴纳矿产资源补偿费", .require⟩
theorem cases_6360480652f7_33 : Cases norm_6360480652f7_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　矿产品主要加工企业应当向市矿产资源主管部门报送企业年度矿产品用量。 -/
def norm_6360480652f7_38 : Norm := ⟨"矿产品主要加工企业", "向市矿产资源主管部门报送企业年度矿产品用量", .require⟩
theorem cases_6360480652f7_38 : Cases norm_6360480652f7_38 .aligned .opposed := obligation _ _

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
-/
/- 原文节选　第十二条　急救人员应当具备相应的专业知识和急救技能。 -/
def norm_1fed1a9eb02e_12 : Norm := ⟨"急救人员", "具备相应的专业知识和急救技能", .require⟩
theorem cases_1fed1a9eb02e_12 : Cases norm_1fed1a9eb02e_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　卫生行政部门应当公布社会急救医疗服务监督投诉电话，接受社会监督。 -/
def norm_1fed1a9eb02e_26 : Norm := ⟨"卫生行政部门", "公布社会急救医疗服务监督投诉电话，接受社会监督", .require⟩
theorem cases_1fed1a9eb02e_26 : Cases norm_1fed1a9eb02e_26 .aligned .opposed := obligation _ _

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
-/
/- 原文节选　第九条　节约用水管理机构应当将纳入取水许可管理的使用自建供水设施供水的用户和月用水量达到市政府规定标准的自来水用户以及洗浴、洗车等特殊用水单位纳入计划用水单位管理。 -/
def norm_93431f97273a_9 : Norm := ⟨"节约用水管理机构", "将纳入取水许可管理的使用自建供水设施供水的用户和月用水量达到市政府规定标准的自来水用户以及洗浴、洗车等特殊用水单位纳入计划用水单位管理", .require⟩
theorem cases_93431f97273a_9 : Cases norm_93431f97273a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　计划用水单位应当根据用水定额和本单位用水需求，于每年十月三十一日前提出下一年度用水指标申请，报市或县（市）、上街区节约用水管理机构核定。 -/
def norm_93431f97273a_10 : Norm := ⟨"计划用水单位", "根据用水定额和本单位用水需求，于每年十月三十一日前提出下一年度用水指标申请，报市或县（市）、上街区节约用水管理机构核定", .require⟩
theorem cases_93431f97273a_10 : Cases norm_93431f97273a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　节约用水管理机构应当将计划用水单位的年度用水指标及用水指标的调整情况向社会公开，允许公众查阅。 -/
def norm_93431f97273a_12 : Norm := ⟨"节约用水管理机构", "将计划用水单位的年度用水指标及用水指标的调整情况向社会公开，允许公众查阅", .require⟩
theorem cases_93431f97273a_12 : Cases norm_93431f97273a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　计划用水单位应当实行分级安装计量设施，其用水量按注册计量设施行度为准。 -/
def norm_93431f97273a_14 : Norm := ⟨"计划用水单位", "实行分级安装计量设施，其用水量按注册计量设施行度为准", .require⟩
theorem cases_93431f97273a_14 : Cases norm_93431f97273a_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　供水单位应当建立供水统计制度，按月向有管辖权的水行政主管部门报送供水统计资料。 -/
def norm_93431f97273a_20 : Norm := ⟨"供水单位", "建立供水统计制度，按月向有管辖权的水行政主管部门报送供水统计资料", .require⟩
theorem cases_93431f97273a_20 : Cases norm_93431f97273a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　用水单位应当采取循环用水、一水多用、综合利用及废水处理回用等措施，降低用水单耗，提高水的重复利用率。 -/
def norm_93431f97273a_24 : Norm := ⟨"用水单位", "采取循环用水、一水多用、综合利用及废水处理回用等措施，降低用水单耗，提高水的重复利用率", .require⟩
theorem cases_93431f97273a_24 : Cases norm_93431f97273a_24 .aligned .opposed := obligation _ _

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
-/
/- 原文节选　第七条　市人民政府应当建立贾鲁河保护管理数字系统平台，在水量调度、水质水情、防洪排涝等方面实行动态监测与信息共享，推行精细化、智能化管理。 -/
def norm_630ed554cab9_7 : Norm := ⟨"市人民政府", "建立贾鲁河保护管理数字系统平台，在水量调度、水质水情、防洪排涝等方面实行动态监测与信息共享，推行精细化、智能化管理", .require⟩
theorem cases_630ed554cab9_7 : Cases norm_630ed554cab9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当与开封市、许昌市、周口市人民政府建立健全贾鲁河流域生态环境、资源、水文、气象、自然灾害等监测网络体系，实现信息共享。 -/
def norm_630ed554cab9_11 : Norm := ⟨"市人民政府", "与开封市、许昌市、周口市人民政府建立健全贾鲁河流域生态环境、资源、水文、气象、自然灾害等监测网络体系，实现信息共享", .require⟩
theorem cases_630ed554cab9_11 : Cases norm_630ed554cab9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当与开封市、许昌市、周口市人民政府协同推进贾鲁河流域堤防工程、防洪排涝、水质保护、港航设施、应急救援等基础设施建设，提升贾鲁河流域综合承载能力。 -/
def norm_630ed554cab9_12 : Norm := ⟨"市人民政府", "与开封市、许昌市、周口市人民政府协同推进贾鲁河流域堤防工程、防洪排涝、水质保护、港航设施、应急救援等基础设施建设，提升贾鲁河流域综合承载能力", .require⟩
theorem cases_630ed554cab9_12 : Cases norm_630ed554cab9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当加强与淮河流域管理机构、省人民政府有关部门的沟通，与开封市、许昌市、周口市人民政府共同建设贾鲁河流域防洪减灾体系，建立洪涝灾害联合预报、预判、预警、预演、预案机制，推动贾鲁河上下游防洪减灾联动，提升贾鲁河流域防御洪涝灾害的能力。 -/
def norm_630ed554cab9_13 : Norm := ⟨"市人民政府", "加强与淮河流域管理机构、省人民政府有关部门的沟通，与开封市、许昌市、周口市人民政府共同建设贾鲁河流域防洪减灾体系，建立洪涝灾害联合预报、预判、预警、预演、预案机制，推动贾鲁河上下游防洪减灾联动，提升贾鲁河流域防御洪涝灾害的能力", .require⟩
theorem cases_630ed554cab9_13 : Cases norm_630ed554cab9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当与开封市、许昌市、周口市人民政府建立联动清淤疏浚工作机制，定期监测河道淤积情况，科学制定清淤疏浚计划，联动实施清淤疏浚，提高河道行洪能力。 -/
def norm_630ed554cab9_15 : Norm := ⟨"市人民政府", "与开封市、许昌市、周口市人民政府建立联动清淤疏浚工作机制，定期监测河道淤积情况，科学制定清淤疏浚计划，联动实施清淤疏浚，提高河道行洪能力", .require⟩
theorem cases_630ed554cab9_15 : Cases norm_630ed554cab9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当与开封市、许昌市、周口市人民政府共同加强贾鲁河保护的行政执法，对破坏自然资源、侵占河道水域岸线、污染生态环境、破坏工程设施等违法行为开展协同执法。 -/
def norm_630ed554cab9_17 : Norm := ⟨"市人民政府", "与开封市、许昌市、周口市人民政府共同加强贾鲁河保护的行政执法，对破坏自然资源、侵占河道水域岸线、污染生态环境、破坏工程设施等违法行为开展协同执法", .require⟩
theorem cases_630ed554cab9_17 : Cases norm_630ed554cab9_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　贾鲁河干支流县级人民政府应当加强对水体、林地、绿地、湿地、动植物资源及相关工程和设施设备的保护和管理，维护河道生态安全。 -/
def norm_630ed554cab9_31 : Norm := ⟨"贾鲁河干支流县级人民政府", "加强对水体、林地、绿地、湿地、动植物资源及相关工程和设施设备的保护和管理，维护河道生态安全", .require⟩
theorem cases_630ed554cab9_31 : Cases norm_630ed554cab9_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市水行政主管部门应当会同生态环境主管部门，按照省、市确定的生态流量目标，通过闸坝联合调度，保持贾鲁河河道生态流量。 -/
def norm_630ed554cab9_32 : Norm := ⟨"市水行政主管部门", "会同生态环境主管部门，按照省、市确定的生态流量目标，通过闸坝联合调度，保持贾鲁河河道生态流量", .require⟩
theorem cases_630ed554cab9_32 : Cases norm_630ed554cab9_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当根据流域生态环境保护和经济社会发展需要，确定贾鲁河各河段的水质控制目标，向社会公布，并将目标完成情况纳入考核。 -/
def norm_630ed554cab9_33 : Norm := ⟨"市人民政府", "根据流域生态环境保护和经济社会发展需要，确定贾鲁河各河段的水质控制目标，向社会公布，并将目标完成情况纳入考核", .require⟩
theorem cases_630ed554cab9_33 : Cases norm_630ed554cab9_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市水行政主管部门应当对河道淤积情况定期监测，并根据监测情况制定清淤疏浚计划。 -/
def norm_630ed554cab9_42 : Norm := ⟨"市水行政主管部门", "对河道淤积情况定期监测，并根据监测情况制定清淤疏浚计划", .require⟩
theorem cases_630ed554cab9_42 : Cases norm_630ed554cab9_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市防汛指挥机构应当与开封市、许昌市、周口市防汛指挥机构在省防汛指挥机构领导下，实现汛期水库、临时蓄滞洪区、河道枢纽、通航工程等的联合调度。 -/
def norm_630ed554cab9_45 : Norm := ⟨"市防汛指挥机构", "与开封市、许昌市、周口市防汛指挥机构在省防汛指挥机构领导下，实现汛期水库、临时蓄滞洪区、河道枢纽、通航工程等的联合调度", .require⟩
theorem cases_630ed554cab9_45 : Cases norm_630ed554cab9_45 .aligned .opposed := obligation _ _

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
-/
/- 原文节选　第五条　新郑市人民政府应当将郑韩故城遗址保护所需经费列入本级财政预算，并及时拨付。 -/
def norm_bfe2488d6c84_5 : Norm := ⟨"新郑市人民政府", "将郑韩故城遗址保护所需经费列入本级财政预算，并及时拨付", .require⟩
theorem cases_bfe2488d6c84_5 : Cases norm_bfe2488d6c84_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　新郑市人民政府应当建立补偿机制。 -/
def norm_bfe2488d6c84_6 : Norm := ⟨"新郑市人民政府", "建立补偿机制", .require⟩
theorem cases_bfe2488d6c84_6 : Cases norm_bfe2488d6c84_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人不得损害郑韩故城遗址，有权举报和制止破坏、损毁郑韩故城遗址的行为。 -/
def norm_bfe2488d6c84_8 : Norm := ⟨"任何单位和个人", "损害郑韩故城遗址，有权举报和制止破坏、损毁郑韩故城遗址的行为", .forbid⟩
theorem cases_bfe2488d6c84_8 : Cases norm_bfe2488d6c84_8 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　新郑市人民政府应当加强郑韩故城遗址保护规划区域内的环境保护和生态建设，扩大绿化覆盖面积，加大对双洎河、黄水河的治理，维护郑韩故城遗址历史风貌。 -/
def norm_bfe2488d6c84_15 : Norm := ⟨"新郑市人民政府", "加强郑韩故城遗址保护规划区域内的环境保护和生态建设，扩大绿化覆盖面积，加大对双洎河、黄水河的治理，维护郑韩故城遗址历史风貌", .require⟩
theorem cases_bfe2488d6c84_15 : Cases norm_bfe2488d6c84_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　新郑市文物行政部门应当建立郑韩故城遗址巡查、检查制度。 -/
def norm_bfe2488d6c84_17 : Norm := ⟨"新郑市文物行政部门", "建立郑韩故城遗址巡查、检查制度", .require⟩
theorem cases_bfe2488d6c84_17 : Cases norm_bfe2488d6c84_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　新郑市文物行政部门应当在郑韩故城遗址保护范围内安装安全技术防范、避雷、消防等防护设施，并保持正常使用。 -/
def norm_bfe2488d6c84_18 : Norm := ⟨"新郑市文物行政部门", "在郑韩故城遗址保护范围内安装安全技术防范、避雷、消防等防护设施，并保持正常使用", .require⟩
theorem cases_bfe2488d6c84_18 : Cases norm_bfe2488d6c84_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　新郑市文物行政部门应当定期对郑韩故城遗址保护状况进行监测，提出监测评估报告，并报送新郑市人民政府和郑州市文物行政部门。 -/
def norm_bfe2488d6c84_19 : Norm := ⟨"新郑市文物行政部门", "定期对郑韩故城遗址保护状况进行监测，提出监测评估报告，并报送新郑市人民政府和郑州市文物行政部门", .require⟩
theorem cases_bfe2488d6c84_19 : Cases norm_bfe2488d6c84_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　新郑市人民政府应当组织文物、国土资源、煤炭管理、水务、气象等有关部门，加强对郑韩故城遗址周围的地质监测和地质灾害评估，防治地面塌陷、水土流失等灾害，确保文物安全。 -/
def norm_bfe2488d6c84_20 : Norm := ⟨"新郑市人民政府", "组织文物、国土资源、煤炭管理、水务、气象等有关部门，加强对郑韩故城遗址周围的地质监测和地质灾害评估，防治地面塌陷、水土流失等灾害，确保文物安全", .require⟩
theorem cases_bfe2488d6c84_20 : Cases norm_bfe2488d6c84_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　新郑市人民政府应当组织文物、水务、公安、林业及所在地乡（镇）人民政府、街道办事处，制定郑韩故城遗址保护应急预案，并定期组织演练。 -/
def norm_bfe2488d6c84_23 : Norm := ⟨"新郑市人民政府", "组织文物、水务、公安、林业及所在地乡（镇）人民政府、街道办事处，制定郑韩故城遗址保护应急预案，并定期组织演练", .require⟩
theorem cases_bfe2488d6c84_23 : Cases norm_bfe2488d6c84_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　郑韩故城遗址文物收藏单位应当充分发挥馆藏文物的作用，通过举办展览、科学研究等活动，加强对优秀历史文化遗产的宣传和利用。 -/
def norm_bfe2488d6c84_28 : Norm := ⟨"郑韩故城遗址文物收藏单位", "充分发挥馆藏文物的作用，通过举办展览、科学研究等活动，加强对优秀历史文化遗产的宣传和利用", .require⟩
theorem cases_bfe2488d6c84_28 : Cases norm_bfe2488d6c84_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　新郑市人民政府应当按照国家文物行政部门批准的规划，组织建设郑韩故城考古遗址公园，保持郑韩故城遗址历史风貌的真实性和完整性，展示其文化底蕴。 -/
def norm_bfe2488d6c84_29 : Norm := ⟨"新郑市人民政府", "按照国家文物行政部门批准的规划，组织建设郑韩故城考古遗址公园，保持郑韩故城遗址历史风貌的真实性和完整性，展示其文化底蕴", .require⟩
theorem cases_bfe2488d6c84_29 : Cases norm_bfe2488d6c84_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　新郑市人民政府有关行政部门应当鼓励研究开发相关文化产品，加强对文物仿制品和文物工艺品行业的规范和指导，促进行业健康发展。 -/
def norm_bfe2488d6c84_33 : Norm := ⟨"新郑市人民政府有关行政部门", "鼓励研究开发相关文化产品，加强对文物仿制品和文物工艺品行业的规范和指导，促进行业健康发展", .require⟩
theorem cases_bfe2488d6c84_33 : Cases norm_bfe2488d6c84_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　新郑市文物行政部门应当加强对郑韩故城遗址的知识产权保护。 -/
def norm_bfe2488d6c84_34 : Norm := ⟨"新郑市文物行政部门", "加强对郑韩故城遗址的知识产权保护", .require⟩
theorem cases_bfe2488d6c84_34 : Cases norm_bfe2488d6c84_34 .aligned .opposed := obligation _ _

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
-/
/- 原文节选　第三条　本市各级人民政府应当依法保障公民行使集会、游行、示威的权利。 -/
def norm_7acf1d803c0b_3 : Norm := ⟨"本市各级人民政府", "依法保障公民行使集会、游行、示威的权利", .require⟩
theorem cases_7acf1d803c0b_3 : Cases norm_7acf1d803c0b_3 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　国家机关工作人员不得组织或者参加违背有关法律、法规规定的国家机关工作人员职责、义务的集会、游行、示威。 -/
def norm_7acf1d803c0b_20 : Norm := ⟨"国家机关工作人员", "组织或者参加违背有关法律、法规规定的国家机关工作人员职责、义务的集会、游行、示威", .forbid⟩
theorem cases_7acf1d803c0b_20 : Cases norm_7acf1d803c0b_20 .opposed .aligned := prohibition _ _

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
-/
/- 原文节选　第六条　检察机关应当加强对预防职务犯罪工作的指导、督促和协调，负责本条例的组织实施。 -/
def norm_16219c7d61df_6 : Norm := ⟨"检察机关", "加强对预防职务犯罪工作的指导、督促和协调，负责本条例的组织实施", .require⟩
theorem cases_16219c7d61df_6 : Cases norm_16219c7d61df_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　人民政府及其职能部门应当依法行政，完善行政管理制度，规范办事程序，实行政务公开，接受社会监督。 -/
def norm_16219c7d61df_10 : Norm := ⟨"人民政府及其职能部门", "依法行政，完善行政管理制度，规范办事程序，实行政务公开，接受社会监督", .require⟩
theorem cases_16219c7d61df_10 : Cases norm_16219c7d61df_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　国家工作人员应当遵守法律、法规和其他有关规定，自觉接受预防职务犯罪的教育和监督。 -/
def norm_16219c7d61df_16 : Norm := ⟨"国家工作人员", "遵守法律、法规和其他有关规定，自觉接受预防职务犯罪的教育和监督", .require⟩
theorem cases_16219c7d61df_16 : Cases norm_16219c7d61df_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当将预防职务犯罪工作经费纳入财政预算，提供必要的经费保障。 -/
def norm_16219c7d61df_23 : Norm := ⟨"各级人民政府", "将预防职务犯罪工作经费纳入财政预算，提供必要的经费保障", .require⟩
theorem cases_16219c7d61df_23 : Cases norm_16219c7d61df_23 .aligned .opposed := obligation _ _

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
-/
/- 原文节选　第二十三条　市智慧城市运行管理部门应当统筹推动政务、视联、物联、数据等各类网络系统的融合与资源共享，整合现有党的建设、社会治安综合治理、社区治理、数字城管等信息化系统，建设市域一体、直达网格的网格化平台，构建全市统一的城市运行和治理智能中枢。 -/
def norm_a143e5bd4fff_23 : Norm := ⟨"市智慧城市运行管理部门", "统筹推动政务、视联、物联、数据等各类网络系统的融合与资源共享，整合现有党的建设、社会治安综合治理、社区治理、数字城管等信息化系统，建设市域一体、直达网格的网格化平台，构建全市统一的城市运行和治理智能中枢", .require⟩
theorem cases_a143e5bd4fff_23 : Cases norm_a143e5bd4fff_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市智慧城市运行管理部门应当依法统筹归集与社会治理相关的各类数据，加强数据回流、开发、利用，为网格化服务管理工作提供数据支撑。 -/
def norm_a143e5bd4fff_26 : Norm := ⟨"市智慧城市运行管理部门", "依法统筹归集与社会治理相关的各类数据，加强数据回流、开发、利用，为网格化服务管理工作提供数据支撑", .require⟩
theorem cases_a143e5bd4fff_26 : Cases norm_a143e5bd4fff_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市智慧城市运行管理部门应当会同网信、公安、国家安全、保密等部门建立数据安全保障体系，制定安全审查制度和应急预案，加强安全监测预警、应急处置和灾难恢复能力。 -/
def norm_a143e5bd4fff_28 : Norm := ⟨"市智慧城市运行管理部门", "会同网信、公安、国家安全、保密等部门建立数据安全保障体系，制定安全审查制度和应急预案，加强安全监测预警、应急处置和灾难恢复能力", .require⟩
theorem cases_a143e5bd4fff_28 : Cases norm_a143e5bd4fff_28 .aligned .opposed := obligation _ _

end LocalLaw.Duty

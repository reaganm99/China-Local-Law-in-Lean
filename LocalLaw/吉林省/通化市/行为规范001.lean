import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
-/
/- 原文节选　第八条　市人民政府应当组织建设人参全产业链大数据管理平台，整合全市域内宜参地资源、种植、科研、加工、商贸、品牌、文化旅游等信息，相关部门按职责、分板块实施动态监管。 -/
def norm_85df2b7f3237_8 : Norm := ⟨"市人民政府", "组织建设人参全产业链大数据管理平台，整合全市域内宜参地资源、种植、科研、加工、商贸、品牌、文化旅游等信息，相关部门按职责、分板块实施动态监管", .require⟩
theorem cases_85df2b7f3237_8 : Cases norm_85df2b7f3237_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　通化人参类地理标志证明商标专用权人应当制定商标的使用管理规则，提升产品内在品质，增强标识、包装的规范性，提高商标专用权的保护能力。 -/
def norm_85df2b7f3237_19 : Norm := ⟨"通化人参类地理标志证明商标专用权人", "制定商标的使用管理规则，提升产品内在品质，增强标识、包装的规范性，提高商标专用权的保护能力", .require⟩
theorem cases_85df2b7f3237_19 : Cases norm_85df2b7f3237_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　人参生产经营者应当恪守社会公德，诚信经营，保障消费者的合法权益。 -/
def norm_85df2b7f3237_22 : Norm := ⟨"人参生产经营者", "恪守社会公德，诚信经营，保障消费者的合法权益", .require⟩
theorem cases_85df2b7f3237_22 : Cases norm_85df2b7f3237_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　人参行业组织应当发挥行业自律作用，推动通化人参产业高质量发展。 -/
def norm_85df2b7f3237_27 : Norm := ⟨"人参行业组织", "发挥行业自律作用，推动通化人参产业高质量发展", .require⟩
theorem cases_85df2b7f3237_27 : Cases norm_85df2b7f3237_27 .aligned .opposed := obligation _ _

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
-/
/- 原文节选　第六条　用人单位应当建立健全人才管理制度，落实人才政策，为人才创造性劳动提供保障。 -/
def norm_34d62b761880_6 : Norm := ⟨"用人单位", "建立健全人才管理制度，落实人才政策，为人才创造性劳动提供保障", .require⟩
theorem cases_34d62b761880_6 : Cases norm_34d62b761880_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　行业主管部门和用人单位应当建立人才培训体系，通过岗前培训、在岗培训等形式，提升人才队伍整体素质。 -/
def norm_34d62b761880_10 : Norm := ⟨"行业主管部门和用人单位", "建立人才培训体系，通过岗前培训、在岗培训等形式，提升人才队伍整体素质", .require⟩
theorem cases_34d62b761880_10 : Cases norm_34d62b761880_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　人力资源和社会保障行政主管部门应当根据本地经济社会发展的需求，建立高层次人才信息库，定期发布人才开发目录、急需紧缺人才需求等信息。 -/
def norm_34d62b761880_19 : Norm := ⟨"人力资源和社会保障行政主管部门", "根据本地经济社会发展的需求，建立高层次人才信息库，定期发布人才开发目录、急需紧缺人才需求等信息", .require⟩
theorem cases_34d62b761880_19 : Cases norm_34d62b761880_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　出入境管理部门应当在维护国家安全的前提下，对符合条件的外籍高层次人才和高技能人才，在入境、居留等方面提供便利。 -/
def norm_34d62b761880_23 : Norm := ⟨"出入境管理部门", "在维护国家安全的前提下，对符合条件的外籍高层次人才和高技能人才，在入境、居留等方面提供便利", .require⟩
theorem cases_34d62b761880_23 : Cases norm_34d62b761880_23 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　人才工作综合主管部门应当建立人才诉求表达机制，对涉及人才的相关诉求，帮助提供解决办法或者途径。 -/
def norm_34d62b761880_41 : Norm := ⟨"人才工作综合主管部门", "建立人才诉求表达机制，对涉及人才的相关诉求，帮助提供解决办法或者途径", .require⟩
theorem cases_34d62b761880_41 : Cases norm_34d62b761880_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　用人单位应当全面履行劳动合同、聘用合同或者引进协议，尊重和保障人才的各项法定权利，未按约定履行义务的，依法承担相应的法律责任。 -/
def norm_34d62b761880_44 : Norm := ⟨"用人单位", "全面履行劳动合同、聘用合同或者引进协议，尊重和保障人才的各项法定权利，未按约定履行义务的，依法承担相应的法律责任", .require⟩
theorem cases_34d62b761880_44 : Cases norm_34d62b761880_44 .aligned .opposed := obligation _ _

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
-/
/- 原文节选　第九条　物业管理协会应当加强行业自律和行业标准化建设，组织业务培训，督促物业服务人及从业人员依法经营、诚信服务，提升物业服务水平，协调解决行业纠纷，推动物业服务行业健康发展。 -/
def norm_60b93c32470a_9 : Norm := ⟨"物业管理协会", "加强行业自律和行业标准化建设，组织业务培训，督促物业服务人及从业人员依法经营、诚信服务，提升物业服务水平，协调解决行业纠纷，推动物业服务行业健康发展", .require⟩
theorem cases_60b93c32470a_9 : Cases norm_60b93c32470a_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　业主委员会应当于会议召开七日前，在物业管理区域内显著位置公示业主委员会会议的内容和议程，听取业主的意见和建议。 -/
def norm_60b93c32470a_32 : Norm := ⟨"业主委员会", "于会议召开七日前，在物业管理区域内显著位置公示业主委员会会议的内容和议程，听取业主的意见和建议", .require⟩
theorem cases_60b93c32470a_32 : Cases norm_60b93c32470a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　建设单位应当将前期物业服务人名称、服务内容、服务收费、合同期限、临时管理规约等内容在销售现场公开，并在与物业买受人签订商品房买卖合同时，将前期物业服务合同和临时管理规约作为商品房买卖合同的附件。 -/
def norm_60b93c32470a_37 : Norm := ⟨"建设单位", "将前期物业服务人名称、服务内容、服务收费、合同期限、临时管理规约等内容在销售现场公开，并在与物业买受人签订商品房买卖合同时，将前期物业服务合同和临时管理规约作为商品房买卖合同的附件", .require⟩
theorem cases_60b93c32470a_37 : Cases norm_60b93c32470a_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　业主应当根据物业服务合同约定的付费方式和标准，按时足额支付物业费。 -/
def norm_60b93c32470a_46 : Norm := ⟨"业主", "根据物业服务合同约定的付费方式和标准，按时足额支付物业费", .require⟩
theorem cases_60b93c32470a_46 : Cases norm_60b93c32470a_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　电梯维护保养单位应当加强电梯日常运行的检查、维护和保养。 -/
def norm_60b93c32470a_57 : Norm := ⟨"电梯维护保养单位", "加强电梯日常运行的检查、维护和保养", .require⟩
theorem cases_60b93c32470a_57 : Cases norm_60b93c32470a_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　业主应当按时足额交存专项维修资金。 -/
def norm_60b93c32470a_62 : Norm := ⟨"业主", "按时足额交存专项维修资金", .require⟩
theorem cases_60b93c32470a_62 : Cases norm_60b93c32470a_62 .aligned .opposed := obligation _ _

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
-/
/- 原文节选　第六条　各级人民政府及其有关部门应当通过多种形式，开展依法养犬、文明养犬的宣传教育，引导养犬人形成良好的养犬习惯。 -/
def norm_d1a1f976935f_6 : Norm := ⟨"各级人民政府及其有关部门", "通过多种形式，开展依法养犬、文明养犬的宣传教育，引导养犬人形成良好的养犬习惯", .require⟩
theorem cases_d1a1f976935f_6 : Cases norm_d1a1f976935f_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市管理行政执法部门应当与农业农村、公安机关等部门实行养犬管理信息共享，并逐步实现犬只狂犬病免疫和登记集中统一办理。 -/
def norm_d1a1f976935f_14 : Norm := ⟨"城市管理行政执法部门", "与农业农村、公安机关等部门实行养犬管理信息共享，并逐步实现犬只狂犬病免疫和登记集中统一办理", .require⟩
theorem cases_d1a1f976935f_14 : Cases norm_d1a1f976935f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　饲养犬只的个人应当具有完全民事行为能力，有固定住所。 -/
def norm_d1a1f976935f_15 : Norm := ⟨"饲养犬只的个人", "具有完全民事行为能力，有固定住所", .require⟩
theorem cases_d1a1f976935f_15 : Cases norm_d1a1f976935f_15 .aligned .opposed := obligation _ _

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
-/
/- 原文节选　第五条　市人民政府应当将水源保护规划纳入国民经济和社会发展规划、国土空间规划，并与水污染防治规划、水资源综合规划相衔接。 -/
def norm_b376b9c9558a_5 : Norm := ⟨"市人民政府", "将水源保护规划纳入国民经济和社会发展规划、国土空间规划，并与水污染防治规划、水资源综合规划相衔接", .require⟩
theorem cases_b376b9c9558a_5 : Cases norm_b376b9c9558a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当组织生态环境等部门，定期对保护区和准保护区的环境状况和污染风险进行调查评估，筛查可能存在的污染风险因素，根据水源保护的需要，合理布局、及时调整产业结构和建设项目规划，对可能造成污染的生产经营、开发建设等活动，依法采取有效的污染防治措施，避免对水源造成污染。 -/
def norm_b376b9c9558a_15 : Norm := ⟨"市人民政府", "组织生态环境等部门，定期对保护区和准保护区的环境状况和污染风险进行调查评估，筛查可能存在的污染风险因素，根据水源保护的需要，合理布局、及时调整产业结构和建设项目规划，对可能造成污染的生产经营、开发建设等活动，依法采取有效的污染防治措施，避免对水源造成污染", .require⟩
theorem cases_b376b9c9558a_15 : Cases norm_b376b9c9558a_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当设立水源保护专项资金，用于水源保护项目落实、水源保护补偿机制实施、污染防治和水环境质量监督管理等工作。 -/
def norm_b376b9c9558a_24 : Norm := ⟨"市人民政府", "设立水源保护专项资金，用于水源保护项目落实、水源保护补偿机制实施、污染防治和水环境质量监督管理等工作", .require⟩
theorem cases_b376b9c9558a_24 : Cases norm_b376b9c9558a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建立生态保护补偿机制，确保因保护水源经济利益受到影响的组织和个人得到合理补偿。 -/
def norm_b376b9c9558a_25 : Norm := ⟨"市人民政府", "建立生态保护补偿机制，确保因保护水源经济利益受到影响的组织和个人得到合理补偿", .require⟩
theorem cases_b376b9c9558a_25 : Cases norm_b376b9c9558a_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当建设应急水源或者备用水源。 -/
def norm_b376b9c9558a_36 : Norm := ⟨"市人民政府", "建设应急水源或者备用水源", .require⟩
theorem cases_b376b9c9558a_36 : Cases norm_b376b9c9558a_36 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市人民政府应当自本条例施行之日起，一年内作出配套的具体规定。 -/
def norm_b376b9c9558a_57 : Norm := ⟨"市人民政府", "自本条例施行之日起，一年内作出配套的具体规定", .require⟩
theorem cases_b376b9c9558a_57 : Cases norm_b376b9c9558a_57 .aligned .opposed := obligation _ _

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
-/
/- 原文节选　第八条　市人民政府应当加强对区人民政府房屋征收与补偿工作的监督。 -/
def norm_bd5c2bb2fe08_8 : Norm := ⟨"市人民政府", "加强对区人民政府房屋征收与补偿工作的监督", .require⟩
theorem cases_bd5c2bb2fe08_8 : Cases norm_bd5c2bb2fe08_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　房屋征收部门应当加强房屋征收工作的信息化建设，鼓励应用房屋征收信息系统加强对房屋征收工作的监督和管理。 -/
def norm_bd5c2bb2fe08_20 : Norm := ⟨"房屋征收部门", "加强房屋征收工作的信息化建设，鼓励应用房屋征收信息系统加强对房屋征收工作的监督和管理", .require⟩
theorem cases_bd5c2bb2fe08_20 : Cases norm_bd5c2bb2fe08_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　房屋征收部门应当将分户初步评估结果在房屋征收范围内向被征收人公示。 -/
def norm_bd5c2bb2fe08_25 : Norm := ⟨"房屋征收部门", "将分户初步评估结果在房屋征收范围内向被征收人公示", .require⟩
theorem cases_bd5c2bb2fe08_25 : Cases norm_bd5c2bb2fe08_25 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　房屋征收部门应当将分户补偿情况在房屋征收范围内向被征收人公布。 -/
def norm_bd5c2bb2fe08_52 : Norm := ⟨"房屋征收部门", "将分户补偿情况在房屋征收范围内向被征收人公布", .require⟩
theorem cases_bd5c2bb2fe08_52 : Cases norm_bd5c2bb2fe08_52 .aligned .opposed := obligation _ _

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
-/
/- 原文节选　第七条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。 -/
def norm_1eeca84e8c15_7 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_1eeca84e8c15_7 : Cases norm_1eeca84e8c15_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　常务委员会工作机构应当向市人民政府、市人民代表大会各专门委员会、各县（市、区）人民代表大会常务委员会、市人民代表大会代表发函征集立法规划和立法计划建议项目，并向社会公开征集立法建议项目。 -/
def norm_1eeca84e8c15_10 : Norm := ⟨"常务委员会工作机构", "向市人民政府、市人民代表大会各专门委员会、各县（市、区）人民代表大会常务委员会、市人民代表大会代表发函征集立法规划和立法计划建议项目，并向社会公开征集立法建议项目", .require⟩
theorem cases_1eeca84e8c15_10 : Cases norm_1eeca84e8c15_10 .aligned .opposed := obligation _ _

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
-/
/- 原文节选　第七条　各级人民政府应当将城乡规划的编制和管理经费纳入财政预算。 -/
def norm_b6e1b55a61ba_7 : Norm := ⟨"各级人民政府", "将城乡规划的编制和管理经费纳入财政预算", .require⟩
theorem cases_b6e1b55a61ba_7 : Cases norm_b6e1b55a61ba_7 .aligned .opposed := obligation _ _

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
-/
/- 原文节选　第四条　市人民政府应当加强对城市供热工作的领导，建立工作协调机制，及时处理城市供热管理工作中的重大事项。 -/
def norm_46eb281add11_4 : Norm := ⟨"市人民政府", "加强对城市供热工作的领导，建立工作协调机制，及时处理城市供热管理工作中的重大事项", .require⟩
theorem cases_46eb281add11_4 : Cases norm_46eb281add11_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城市供热主管部门应当会同有关部门根据国土空间总体规划，编制城市供热专项规划，报市人民政府批准后组织实施。 -/
def norm_46eb281add11_7 : Norm := ⟨"市城市供热主管部门", "会同有关部门根据国土空间总体规划，编制城市供热专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_46eb281add11_7 : Cases norm_46eb281add11_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市城市供热主管部门应当根据城市供热专项规划，统筹安排热源建设和管网布局，明确供热区域和供热方式。 -/
def norm_46eb281add11_9 : Norm := ⟨"市城市供热主管部门", "根据城市供热专项规划，统筹安排热源建设和管网布局，明确供热区域和供热方式", .require⟩
theorem cases_46eb281add11_9 : Cases norm_46eb281add11_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　热经营企业应当在供热设施安全防护范围内，设置明显、统一的安全警示标志，并采取相应的安全保障措施，及时消除安全隐患，防止事故的发生。 -/
def norm_46eb281add11_35 : Norm := ⟨"热经营企业", "在供热设施安全防护范围内，设置明显、统一的安全警示标志，并采取相应的安全保障措施，及时消除安全隐患，防止事故的发生", .require⟩
theorem cases_46eb281add11_35 : Cases norm_46eb281add11_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　热经营企业应当建立与保障供热安全相适应的应急抢修队伍，配备应急抢修设备、物资、车辆以及通讯设备等，在供热期内实行24小时应急备勤。 -/
def norm_46eb281add11_38 : Norm := ⟨"热经营企业", "建立与保障供热安全相适应的应急抢修队伍，配备应急抢修设备、物资、车辆以及通讯设备等，在供热期内实行24小时应急备勤", .require⟩
theorem cases_46eb281add11_38 : Cases norm_46eb281add11_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市城市供热主管部门应当建立健全供热服务规范与考核体系，对热经营企业的服务质量、履行义务等情况定期进行考核，并将每年度供热期考核结果向社会公布。 -/
def norm_46eb281add11_41 : Norm := ⟨"市城市供热主管部门", "建立健全供热服务规范与考核体系，对热经营企业的服务质量、履行义务等情况定期进行考核，并将每年度供热期考核结果向社会公布", .require⟩
theorem cases_46eb281add11_41 : Cases norm_46eb281add11_41 .aligned .opposed := obligation _ _

/- 《通化市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83
-/
/- 原文节选　第七条　各级人民政府应当加强文明祭祀宣传教育，鼓励基层群众性自治组织、社会组织开展文明祭祀宣传，营造保护环境的良好风气。 -/
def norm_be7af8d17656_7 : Norm := ⟨"各级人民政府", "加强文明祭祀宣传教育，鼓励基层群众性自治组织、社会组织开展文明祭祀宣传，营造保护环境的良好风气", .require⟩
theorem cases_be7af8d17656_7 : Cases norm_be7af8d17656_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　国家工作人员应当带头抵制不文明祭祀行为，用环保、文明的方式进行祭祀。 -/
def norm_be7af8d17656_8 : Norm := ⟨"国家工作人员", "带头抵制不文明祭祀行为，用环保、文明的方式进行祭祀", .require⟩
theorem cases_be7af8d17656_8 : Cases norm_be7af8d17656_8 .aligned .opposed := obligation _ _

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
-/
/- 原文节选　第七条　各级人民政府应当组织开展浑江流域水环境保护宣传，普及有关水环境保护的法律法规和科学知识。 -/
def norm_8f5c0d76b74b_7 : Norm := ⟨"各级人民政府", "组织开展浑江流域水环境保护宣传，普及有关水环境保护的法律法规和科学知识", .require⟩
theorem cases_8f5c0d76b74b_7 : Cases norm_8f5c0d76b74b_7 .aligned .opposed := obligation _ _

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
-/
/- 原文节选　第五条　社区居民委员会应当以服务居民为宗旨，发挥基层群众性自治组织作用，履行法定职责，依照法律法规协助人民政府及其派出机关做好与居民利益相关的社区公共服务、公共管理、公共安全、公共卫生等工作。 -/
def norm_4c18786bd49a_5 : Norm := ⟨"社区居民委员会", "以服务居民为宗旨，发挥基层群众性自治组织作用，履行法定职责，依照法律法规协助人民政府及其派出机关做好与居民利益相关的社区公共服务、公共管理、公共安全、公共卫生等工作", .require⟩
theorem cases_4c18786bd49a_5 : Cases norm_4c18786bd49a_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当组织编制社区服务体系建设规划，依法科学制定社区综合服务地方标准。 -/
def norm_4c18786bd49a_6 : Norm := ⟨"市人民政府", "组织编制社区服务体系建设规划，依法科学制定社区综合服务地方标准", .require⟩
theorem cases_4c18786bd49a_6 : Cases norm_4c18786bd49a_6 .aligned .opposed := obligation _ _

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
-/
/- 原文节选　第六条　旅游行业组织应当加强行业自律，引导企业诚信经营，发挥旅游行业组织在红色旅游产品开发和推介、旅游者权益保护、旅游经营者培训交流等方面的作用。 -/
def norm_910aefe264df_6 : Norm := ⟨"旅游行业组织", "加强行业自律，引导企业诚信经营，发挥旅游行业组织在红色旅游产品开发和推介、旅游者权益保护、旅游经营者培训交流等方面的作用", .require⟩
theorem cases_910aefe264df_6 : Cases norm_910aefe264df_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府文化和旅游主管部门应当会同有关部门制定红色旅游志愿者服务规范。 -/
def norm_910aefe264df_27 : Norm := ⟨"市人民政府文化和旅游主管部门", "会同有关部门制定红色旅游志愿者服务规范", .require⟩
theorem cases_910aefe264df_27 : Cases norm_910aefe264df_27 .aligned .opposed := obligation _ _

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
-/
/- 原文节选　第八条　任何组织和个人应当健康文明使用网络，按照法律法规的要求和用户协议约定，切实履行相应义务，在以发帖、回复、留言、弹幕等形式参与网络活动时，文明互动，理性表达。 -/
def norm_c0d975ff62b2_8 : Norm := ⟨"任何组织和个人", "健康文明使用网络，按照法律法规的要求和用户协议约定，切实履行相应义务，在以发帖、回复、留言、弹幕等形式参与网络活动时，文明互动，理性表达", .require⟩
theorem cases_c0d975ff62b2_8 : Cases norm_c0d975ff62b2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何组织和个人不得利用网络制作、复制、发布和传播虚假信息扰乱经济秩序和社会秩序，或者侵害他人名誉、隐私和其他合法权益。 -/
def norm_c0d975ff62b2_11 : Norm := ⟨"任何组织和个人", "利用网络制作、复制、发布和传播虚假信息扰乱经济秩序和社会秩序，或者侵害他人名誉、隐私和其他合法权益", .forbid⟩
theorem cases_c0d975ff62b2_11 : Cases norm_c0d975ff62b2_11 .opposed .aligned := prohibition _ _

end LocalLaw.Duty

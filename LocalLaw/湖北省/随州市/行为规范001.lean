import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_fa2edce6597d_5 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_fa2edce6597d_5 : Cases norm_fa2edce6597d_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　常务委员会应当编制年度立法计划，根据需要编制本届任期内的立法规划。 -/
def norm_fa2edce6597d_6 : Norm := ⟨"常务委员会", "编制年度立法计划，根据需要编制本届任期内的立法规划", .require⟩
theorem cases_fa2edce6597d_6 : Cases norm_fa2edce6597d_6 .aligned .opposed := obligation _ _

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
-/
/- 原文节选　第八条　物业服务行业协会应当加强行业自律管理，制定物业服务规范和等级标准，推进物业服务规范化、标准化建设，建立和完善物业服务人及其从业人员自律制度，促进物业服务人诚信经营，推动行业健康有序发展。 -/
def norm_9f9e3262f5df_8 : Norm := ⟨"物业服务行业协会", "加强行业自律管理，制定物业服务规范和等级标准，推进物业服务规范化、标准化建设，建立和完善物业服务人及其从业人员自律制度，促进物业服务人诚信经营，推动行业健康有序发展", .require⟩
theorem cases_9f9e3262f5df_8 : Cases norm_9f9e3262f5df_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　建设单位应当与选聘的物业服务人签订前期物业服务合同，并报物业主管部门备案。 -/
def norm_9f9e3262f5df_24 : Norm := ⟨"建设单位", "与选聘的物业服务人签订前期物业服务合同，并报物业主管部门备案", .require⟩
theorem cases_9f9e3262f5df_24 : Cases norm_9f9e3262f5df_24 .aligned .opposed := obligation _ _

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
-/
/- 原文节选　第七条　县级以上人民政府应当设立历史文化街区和历史建筑保护专项资金。 -/
def norm_9c8f83b0b965_7 : Norm := ⟨"县级以上人民政府", "设立历史文化街区和历史建筑保护专项资金", .require⟩
theorem cases_9c8f83b0b965_7 : Cases norm_9c8f83b0b965_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市住房和城乡建设部门应当会同自然资源和规划、文化和旅游等部门组织编制历史文化街区保护规划，征求所在地县（市、区）人民政府和社会公众的意见，经专家委员会评审后，依法报市人民政府批准。 -/
def norm_9c8f83b0b965_16 : Norm := ⟨"市住房和城乡建设部门", "会同自然资源和规划、文化和旅游等部门组织编制历史文化街区保护规划，征求所在地县（市、区）人民政府和社会公众的意见，经专家委员会评审后，依法报市人民政府批准", .require⟩
theorem cases_9c8f83b0b965_16 : Cases norm_9c8f83b0b965_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当依据历史文化街区保护规划，组织建设和完善消防、道路、供水、排水、供电、环卫等基础设施。 -/
def norm_9c8f83b0b965_21 : Norm := ⟨"县级以上人民政府", "依据历史文化街区保护规划，组织建设和完善消防、道路、供水、排水、供电、环卫等基础设施", .require⟩
theorem cases_9c8f83b0b965_21 : Cases norm_9c8f83b0b965_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府住房和城乡建设部门应当会同自然资源和规划、文化和旅游等部门，组织编制每处历史建筑的保护图则，经专家委员会评审后向社会公布。 -/
def norm_9c8f83b0b965_24 : Norm := ⟨"县级以上人民政府住房和城乡建设部门", "会同自然资源和规划、文化和旅游等部门，组织编制每处历史建筑的保护图则，经专家委员会评审后向社会公布", .require⟩
theorem cases_9c8f83b0b965_24 : Cases norm_9c8f83b0b965_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府住房和城乡建设部门应当根据保护图则，将历史建筑的保护和使用要求书面告知保护责任人，并与其签订保护协议，明确其在历史建筑保护管理中的权利和义务。 -/
def norm_9c8f83b0b965_26 : Norm := ⟨"县级以上人民政府住房和城乡建设部门", "根据保护图则，将历史建筑的保护和使用要求书面告知保护责任人，并与其签订保护协议，明确其在历史建筑保护管理中的权利和义务", .require⟩
theorem cases_9c8f83b0b965_26 : Cases norm_9c8f83b0b965_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府住房和城乡建设部门应当建立历史建筑档案。 -/
def norm_9c8f83b0b965_31 : Norm := ⟨"县级以上人民政府住房和城乡建设部门", "建立历史建筑档案", .require⟩
theorem cases_9c8f83b0b965_31 : Cases norm_9c8f83b0b965_31 .aligned .opposed := obligation _ _

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
-/
/- 原文节选　第五条　各级人民政府及其有关部门应当组织开展饮用水水源保护的宣传教育，设立、公布举报电话，并建立社会举报投诉的快速回应机制，引导公众参与饮用水水源保护工作。 -/
def norm_2700e951775a_5 : Norm := ⟨"各级人民政府及其有关部门", "组织开展饮用水水源保护的宣传教育，设立、公布举报电话，并建立社会举报投诉的快速回应机制，引导公众参与饮用水水源保护工作", .require⟩
theorem cases_2700e951775a_5 : Cases norm_2700e951775a_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当遵循优先保障城乡居民生活用水的原则，将水源充足、水质良好的水库、河流等确定为饮用水水源。 -/
def norm_2700e951775a_6 : Norm := ⟨"县级以上人民政府", "遵循优先保障城乡居民生活用水的原则，将水源充足、水质良好的水库、河流等确定为饮用水水源", .require⟩
theorem cases_2700e951775a_6 : Cases norm_2700e951775a_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当及时公布饮用水水源的名称及保护要求，在保护区的边界设立明确的地理界标和明显的警示标志，并设置必要的技术防护设施。 -/
def norm_2700e951775a_9 : Norm := ⟨"县级以上人民政府", "及时公布饮用水水源的名称及保护要求，在保护区的边界设立明确的地理界标和明显的警示标志，并设置必要的技术防护设施", .require⟩
theorem cases_2700e951775a_9 : Cases norm_2700e951775a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当规划建设备用饮用水水源，保障应急状态下的饮用水供应。 -/
def norm_2700e951775a_10 : Norm := ⟨"县级以上人民政府", "规划建设备用饮用水水源，保障应急状态下的饮用水供应", .require⟩
theorem cases_2700e951775a_10 : Cases norm_2700e951775a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得将饮用水水源保护区内的水域发包、出租。 -/
def norm_2700e951775a_16 : Norm := ⟨"任何单位和个人", "将饮用水水源保护区内的水域发包、出租", .forbid⟩
theorem cases_2700e951775a_16 : Cases norm_2700e951775a_16 .opposed .aligned := prohibition _ _

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
-/
/- 原文节选　第十一条　市人民政府应当根据府澴河流域生态环境和资源利用状况，组织编制生态环境分区管控方案和生态环境准入清单。 -/
def norm_df40b98d88bb_11 : Norm := ⟨"市人民政府", "根据府澴河流域生态环境和资源利用状况，组织编制生态环境分区管控方案和生态环境准入清单", .require⟩
theorem cases_df40b98d88bb_11 : Cases norm_df40b98d88bb_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当按照国家有关规定在府澴河流域组织实施水资源刚性约束制度，加强流域水资源统一调度管理，优先满足城乡居民生活用水，保障基本生态用水，并统筹农业、工业等用水需求，提升鄂北地区水资源配置工程等水资源配置利用效率和水安全保障能力。 -/
def norm_df40b98d88bb_17 : Norm := ⟨"市人民政府", "按照国家有关规定在府澴河流域组织实施水资源刚性约束制度，加强流域水资源统一调度管理，优先满足城乡居民生活用水，保障基本生态用水，并统筹农业、工业等用水需求，提升鄂北地区水资源配置工程等水资源配置利用效率和水安全保障能力", .require⟩
theorem cases_df40b98d88bb_17 : Cases norm_df40b98d88bb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府水行政主管部门应当组织编制和实施河湖生态流量（水位）保障方案，加强府澴河流域水利工程调度，推动实现河湖生态流量（水位）保障目标。 -/
def norm_df40b98d88bb_19 : Norm := ⟨"市人民政府水行政主管部门", "组织编制和实施河湖生态流量（水位）保障方案，加强府澴河流域水利工程调度，推动实现河湖生态流量（水位）保障目标", .require⟩
theorem cases_df40b98d88bb_19 : Cases norm_df40b98d88bb_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　水行政主管部门应当会同生态环境、农业农村等部门，根据生活、生产经营和生态环境用水以及防汛抗旱等需要，科学核定府澴河流域水库等水利工程的下泄流量和泄流时段。 -/
def norm_df40b98d88bb_20 : Norm := ⟨"水行政主管部门", "会同生态环境、农业农村等部门，根据生活、生产经营和生态环境用水以及防汛抗旱等需要，科学核定府澴河流域水库等水利工程的下泄流量和泄流时段", .require⟩
theorem cases_df40b98d88bb_20 : Cases norm_df40b98d88bb_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府应当与武汉市、孝感市人民政府共同建立府澴河流域联席会议协调机制，统筹协调府澴河流域保护的重大事项，推动跨区域协作。 -/
def norm_df40b98d88bb_38 : Norm := ⟨"市人民政府", "与武汉市、孝感市人民政府共同建立府澴河流域联席会议协调机制，统筹协调府澴河流域保护的重大事项，推动跨区域协作", .require⟩
theorem cases_df40b98d88bb_38 : Cases norm_df40b98d88bb_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府及其有关部门应当与武汉市、孝感市人民政府及其有关部门建立健全府澴河流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测站点的统筹布局和联合监测，提高监测能力，实现信息共享。 -/
def norm_df40b98d88bb_40 : Norm := ⟨"市人民政府及其有关部门", "与武汉市、孝感市人民政府及其有关部门建立健全府澴河流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测站点的统筹布局和联合监测，提高监测能力，实现信息共享", .require⟩
theorem cases_df40b98d88bb_40 : Cases norm_df40b98d88bb_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当与武汉市、孝感市人民政府统一开展水资源保护与水污染防治，协同制定水污染防治目标、水量调度计划、生态流量保障和水生态修复方案，联合建立府澴河流域生态环境风险报告和预警制度，加强府澴河流域突发生态环境事件的应急管理。 -/
def norm_df40b98d88bb_42 : Norm := ⟨"市人民政府", "与武汉市、孝感市人民政府统一开展水资源保护与水污染防治，协同制定水污染防治目标、水量调度计划、生态流量保障和水生态修复方案，联合建立府澴河流域生态环境风险报告和预警制度，加强府澴河流域突发生态环境事件的应急管理", .require⟩
theorem cases_df40b98d88bb_42 : Cases norm_df40b98d88bb_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当与武汉市、孝感市人民政府建立府澴河流域横向生态保护补偿机制，确定补偿标准、扩大补偿资金规模，加大对府澴河源头和上游水源涵养地等生态功能重要区域补偿力度。 -/
def norm_df40b98d88bb_43 : Norm := ⟨"市人民政府", "与武汉市、孝感市人民政府建立府澴河流域横向生态保护补偿机制，确定补偿标准、扩大补偿资金规模，加大对府澴河源头和上游水源涵养地等生态功能重要区域补偿力度", .require⟩
theorem cases_df40b98d88bb_43 : Cases norm_df40b98d88bb_43 .aligned .opposed := obligation _ _

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
-/
/- 原文节选　第五条　县级以上人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，所需经费纳入财政预算，制定相关政策措施，推动文明行为促进工作与经济社会协调发展。 -/
def norm_33408a3b4faf_5 : Norm := ⟨"县级以上人民政府", "将文明行为促进工作纳入国民经济和社会发展规划，所需经费纳入财政预算，制定相关政策措施，推动文明行为促进工作与经济社会协调发展", .require⟩
theorem cases_33408a3b4faf_5 : Cases norm_33408a3b4faf_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当建立健全文明行为促进目标责任制和考核制度，对目标任务责任落实情况进行检查、考核。 -/
def norm_33408a3b4faf_20 : Norm := ⟨"县级以上人民政府", "建立健全文明行为促进目标责任制和考核制度，对目标任务责任落实情况进行检查、考核", .require⟩
theorem cases_33408a3b4faf_20 : Cases norm_33408a3b4faf_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府和精神文明建设指导委员会办事机构应当组织、支持、指导、协调开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动，推动文明行为促进工作，提升城乡文明水平。 -/
def norm_33408a3b4faf_21 : Norm := ⟨"县级以上人民政府和精神文明建设指导委员会办事机构", "组织、支持、指导、协调开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动，推动文明行为促进工作，提升城乡文明水平", .require⟩
theorem cases_33408a3b4faf_21 : Cases norm_33408a3b4faf_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其有关部门应当科学规划、合理布局、建设完善公共设施，保障文明行为促进工作的实施。 -/
def norm_33408a3b4faf_23 : Norm := ⟨"县级以上人民政府及其有关部门", "科学规划、合理布局、建设完善公共设施，保障文明行为促进工作的实施", .require⟩
theorem cases_33408a3b4faf_23 : Cases norm_33408a3b4faf_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　教育部门应当推进文明校园建设，指导、督促学校开展文明行为教育和实践活动。 -/
def norm_33408a3b4faf_24 : Norm := ⟨"教育部门", "推进文明校园建设，指导、督促学校开展文明行为教育和实践活动", .require⟩
theorem cases_33408a3b4faf_24 : Cases norm_33408a3b4faf_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　互联网信息管理部门应当完善互联网信息内容管理和监督机制，及时制止网络不文明行为。 -/
def norm_33408a3b4faf_26 : Norm := ⟨"互联网信息管理部门", "完善互联网信息内容管理和监督机制，及时制止网络不文明行为", .require⟩
theorem cases_33408a3b4faf_26 : Cases norm_33408a3b4faf_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　互联网租赁车辆经营企业应当加强对其车辆的养护、管理，采取有效措施规范用户停放行为，及时清理违规停放、存在安全隐患和无法使用的车辆。 -/
def norm_33408a3b4faf_29 : Norm := ⟨"互联网租赁车辆经营企业", "加强对其车辆的养护、管理，采取有效措施规范用户停放行为，及时清理违规停放、存在安全隐患和无法使用的车辆", .require⟩
theorem cases_33408a3b4faf_29 : Cases norm_33408a3b4faf_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上精神文明建设指导委员会办事机构应当会同有关部门制定文明行为记录制度，对见义勇为、志愿服务、慈善公益等文明行为信息进行记录。 -/
def norm_33408a3b4faf_32 : Norm := ⟨"县级以上精神文明建设指导委员会办事机构", "会同有关部门制定文明行为记录制度，对见义勇为、志愿服务、慈善公益等文明行为信息进行记录", .require⟩
theorem cases_33408a3b4faf_32 : Cases norm_33408a3b4faf_32 .aligned .opposed := obligation _ _

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
-/
/- 原文节选　第四条　县级以上人民政府应当履行本行政区域内曾随文化遗址保护、管理和利用的主体责任，将曾随文化遗址保护工作纳入国民经济和社会发展规划、国土空间规划，统筹保障曾随文化遗址保护所需经费。 -/
def norm_8fa10b9555eb_4 : Norm := ⟨"县级以上人民政府", "履行本行政区域内曾随文化遗址保护、管理和利用的主体责任，将曾随文化遗址保护工作纳入国民经济和社会发展规划、国土空间规划，统筹保障曾随文化遗址保护所需经费", .require⟩
theorem cases_8fa10b9555eb_4 : Cases norm_8fa10b9555eb_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市文化和旅游部门应当开展曾随文化遗址调查工作，组织专家进行评审。 -/
def norm_8fa10b9555eb_7 : Norm := ⟨"市文化和旅游部门", "开展曾随文化遗址调查工作，组织专家进行评审", .require⟩
theorem cases_8fa10b9555eb_7 : Cases norm_8fa10b9555eb_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当组织文化和旅游、自然资源和规划、住房和城乡建设等部门编制曾随文化遗址保护规划。 -/
def norm_8fa10b9555eb_8 : Norm := ⟨"市人民政府", "组织文化和旅游、自然资源和规划、住房和城乡建设等部门编制曾随文化遗址保护规划", .require⟩
theorem cases_8fa10b9555eb_8 : Cases norm_8fa10b9555eb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当按照曾随文化遗址保护规划的要求，通过建立遗址公园、遗址博物馆、主题教育基地等方式，合理利用本行政区域内的曾随文化，开展学术研究、爱国主义教育、观光旅游等活动。 -/
def norm_8fa10b9555eb_16 : Norm := ⟨"县级以上人民政府", "按照曾随文化遗址保护规划的要求，通过建立遗址公园、遗址博物馆、主题教育基地等方式，合理利用本行政区域内的曾随文化，开展学术研究、爱国主义教育、观光旅游等活动", .require⟩
theorem cases_8fa10b9555eb_16 : Cases norm_8fa10b9555eb_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当加强曾随文化遗址考古、研究、宣传、旅游、创意等专门人才的培养和引进。 -/
def norm_8fa10b9555eb_21 : Norm := ⟨"县级以上人民政府", "加强曾随文化遗址考古、研究、宣传、旅游、创意等专门人才的培养和引进", .require⟩
theorem cases_8fa10b9555eb_21 : Cases norm_8fa10b9555eb_21 .aligned .opposed := obligation _ _

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
-/
/- 原文节选　第七条　各级人民政府及有关部门应当加强文明停车宣传教育，倡导公交先行、绿色出行理念。 -/
def norm_daadd49ada24_7 : Norm := ⟨"各级人民政府及有关部门", "加强文明停车宣传教育，倡导公交先行、绿色出行理念", .require⟩
theorem cases_daadd49ada24_7 : Cases norm_daadd49ada24_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府自然资源和规划部门应当征求城市管理执法、公安机关交通管理等部门以及公众意见，综合考虑城市功能布局、土地开发强度、公共交通服务水平、交通运行状况等因素，科学合理确定新建、改建、扩建公共建筑和居住小区等配建停车设施的标准，报本级人民政府批准后实施。 -/
def norm_daadd49ada24_11 : Norm := ⟨"县级以上人民政府自然资源和规划部门", "征求城市管理执法、公安机关交通管理等部门以及公众意见，综合考虑城市功能布局、土地开发强度、公共交通服务水平、交通运行状况等因素，科学合理确定新建、改建、扩建公共建筑和居住小区等配建停车设施的标准，报本级人民政府批准后实施", .require⟩
theorem cases_daadd49ada24_11 : Cases norm_daadd49ada24_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当建设智能停车信息系统，推广移动互联网停车应用，引导车辆有序停放。 -/
def norm_daadd49ada24_22 : Norm := ⟨"县级以上人民政府", "建设智能停车信息系统，推广移动互联网停车应用，引导车辆有序停放", .require⟩
theorem cases_daadd49ada24_22 : Cases norm_daadd49ada24_22 .aligned .opposed := obligation _ _

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
-/
/- 原文节选　第七条　电动自行车相关行业协会应当建立健全行业规范，加强行业自律，反映行业诉求，引导、督促成员单位依法从事电动自行车及相关产品生产、销售等经营活动。 -/
def norm_fb02ac69ccf7_7 : Norm := ⟨"电动自行车相关行业协会", "建立健全行业规范，加强行业自律，反映行业诉求，引导、督促成员单位依法从事电动自行车及相关产品生产、销售等经营活动", .require⟩
theorem cases_fb02ac69ccf7_7 : Cases norm_fb02ac69ccf7_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关交通管理部门应当简化登记程序，按照就近、便捷办理的原则，采取设立办理点、推行带牌销售和网上办理等方式，及时公布和更新登记办理点、办理程序等信息，为公众办理电动自行车登记、查询等提供便利。 -/
def norm_fb02ac69ccf7_15 : Norm := ⟨"公安机关交通管理部门", "简化登记程序，按照就近、便捷办理的原则，采取设立办理点、推行带牌销售和网上办理等方式，及时公布和更新登记办理点、办理程序等信息，为公众办理电动自行车登记、查询等提供便利", .require⟩
theorem cases_fb02ac69ccf7_15 : Cases norm_fb02ac69ccf7_15 .aligned .opposed := obligation _ _

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
-/
/- 原文节选　第十三条　采矿权人应当在矿山停办、关闭前完成矿山生态修复工程，并向具有相应审批权的自然资源和城乡建设部门申请验收。 -/
def norm_36ecfb962fd3_13 : Norm := ⟨"采矿权人", "在矿山停办、关闭前完成矿山生态修复工程，并向具有相应审批权的自然资源和城乡建设部门申请验收", .require⟩
theorem cases_36ecfb962fd3_13 : Cases norm_36ecfb962fd3_13 .aligned .opposed := obligation _ _

end LocalLaw.Duty

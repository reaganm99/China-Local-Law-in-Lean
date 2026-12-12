import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
-/
/- 原文节选　第八条　养老机构应当遵守法律、法规和其他有关规定，尊重入住老年人，保障其合法权益。 -/
def norm_0d894aa28dd8_8 : Norm := ⟨"养老机构", "遵守法律、法规和其他有关规定，尊重入住老年人，保障其合法权益", .require⟩
theorem cases_0d894aa28dd8_8 : Cases norm_0d894aa28dd8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　养老机构应当保证其配备的管理人员、专业技术人员的数量和条件符合国家和本省的规定。 -/
def norm_0d894aa28dd8_18 : Norm := ⟨"养老机构", "保证其配备的管理人员、专业技术人员的数量和条件符合国家和本省的规定", .require⟩
theorem cases_0d894aa28dd8_18 : Cases norm_0d894aa28dd8_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　养老机构应当建立健全安全、消防、卫生、财务、档案管理等规章制度，制定工作流程和服务标准，并向社会公开。 -/
def norm_0d894aa28dd8_19 : Norm := ⟨"养老机构", "建立健全安全、消防、卫生、财务、档案管理等规章制度，制定工作流程和服务标准，并向社会公开", .require⟩
theorem cases_0d894aa28dd8_19 : Cases norm_0d894aa28dd8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　养老机构应当与入住老年人或者其代理人签订服务协议。 -/
def norm_0d894aa28dd8_21 : Norm := ⟨"养老机构", "与入住老年人或者其代理人签订服务协议", .require⟩
theorem cases_0d894aa28dd8_21 : Cases norm_0d894aa28dd8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　具备条件的养老机构应当根据本省老年人照料护理等级评估标准，对入住老年人的身体状况进行评估，确定照料护理等级，并实施分级分类照料护理。 -/
def norm_0d894aa28dd8_23 : Norm := ⟨"具备条件的养老机构", "根据本省老年人照料护理等级评估标准，对入住老年人的身体状况进行评估，确定照料护理等级，并实施分级分类照料护理", .require⟩
theorem cases_0d894aa28dd8_23 : Cases norm_0d894aa28dd8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　养老机构应当做好入住老年人的住房以及相关设施、设备和用具的日常维护，定期对老年人活动场所和物品进行消毒和清洗，保证符合国家和本省规定的要求。 -/
def norm_0d894aa28dd8_25 : Norm := ⟨"养老机构", "做好入住老年人的住房以及相关设施、设备和用具的日常维护，定期对老年人活动场所和物品进行消毒和清洗，保证符合国家和本省规定的要求", .require⟩
theorem cases_0d894aa28dd8_25 : Cases norm_0d894aa28dd8_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　养老机构应当建立老年人健康档案，定期组织体检，做好疾病预防工作，并妥善保存相关资料，保护入住老年人的个人隐私。 -/
def norm_0d894aa28dd8_26 : Norm := ⟨"养老机构", "建立老年人健康档案，定期组织体检，做好疾病预防工作，并妥善保存相关资料，保护入住老年人的个人隐私", .require⟩
theorem cases_0d894aa28dd8_26 : Cases norm_0d894aa28dd8_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当将符合养老机构发展规划的养老机构建设用地纳入城镇土地利用总体规划和年度用地计划，合理安排用地需求。 -/
def norm_0d894aa28dd8_28 : Norm := ⟨"各级人民政府", "将符合养老机构发展规划的养老机构建设用地纳入城镇土地利用总体规划和年度用地计划，合理安排用地需求", .require⟩
theorem cases_0d894aa28dd8_28 : Cases norm_0d894aa28dd8_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　民政部门应当加强对养老机构设立以及日常运营管理的指导和服务，协调落实国家和本省有关养老机构扶持优惠措施。 -/
def norm_0d894aa28dd8_34 : Norm := ⟨"民政部门", "加强对养老机构设立以及日常运营管理的指导和服务，协调落实国家和本省有关养老机构扶持优惠措施", .require⟩
theorem cases_0d894aa28dd8_34 : Cases norm_0d894aa28dd8_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　民政等部门应当加强对养老机构运营、服务等情况的监督检查，及时查处侵害老年人人身财产权益的违法行为。 -/
def norm_0d894aa28dd8_35 : Norm := ⟨"民政等部门", "加强对养老机构运营、服务等情况的监督检查，及时查处侵害老年人人身财产权益的违法行为", .require⟩
theorem cases_0d894aa28dd8_35 : Cases norm_0d894aa28dd8_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　民政部门应当建立养老机构评估制度，定期组织有关方面专家或者委托第三方专业机构，对养老机构的人员配备、设施设备条件、管理水平、服务质量、社会信誉等进行综合评估，并将评估结果向社会公布。 -/
def norm_0d894aa28dd8_36 : Norm := ⟨"民政部门", "建立养老机构评估制度，定期组织有关方面专家或者委托第三方专业机构，对养老机构的人员配备、设施设备条件、管理水平、服务质量、社会信誉等进行综合评估，并将评估结果向社会公布", .require⟩
theorem cases_0d894aa28dd8_36 : Cases norm_0d894aa28dd8_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　民政部门应当公布统一的投诉、举报电话或者电子邮箱，受理对养老机构的投诉、举报。 -/
def norm_0d894aa28dd8_37 : Norm := ⟨"民政部门", "公布统一的投诉、举报电话或者电子邮箱，受理对养老机构的投诉、举报", .require⟩
theorem cases_0d894aa28dd8_37 : Cases norm_0d894aa28dd8_37 .aligned .opposed := obligation _ _

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
-/
/- 原文节选　第四条　各级人民政府应当加强对农业机械管理工作的领导，把农业机械化纳入国民经济和社会发展计划，重视对农业机械化的投入。 -/
def norm_3f7d5215997a_4 : Norm := ⟨"各级人民政府", "加强对农业机械管理工作的领导，把农业机械化纳入国民经济和社会发展计划，重视对农业机械化的投入", .require⟩
theorem cases_3f7d5215997a_4 : Cases norm_3f7d5215997a_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当采取积极措施，加强农业机械科研推广和教育培训工作。 -/
def norm_3f7d5215997a_13 : Norm := ⟨"各级人民政府", "采取积极措施，加强农业机械科研推广和教育培训工作", .require⟩
theorem cases_3f7d5215997a_13 : Cases norm_3f7d5215997a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当加强农业机械服务体系建设，鼓励发展多种经济成份、多种经营形式的农业机械服务组织，鼓励和支持各类经济组织和个人开展农业机械服务活动。 -/
def norm_3f7d5215997a_17 : Norm := ⟨"各级人民政府", "加强农业机械服务体系建设，鼓励发展多种经济成份、多种经营形式的农业机械服务组织，鼓励和支持各类经济组织和个人开展农业机械服务活动", .require⟩
theorem cases_3f7d5215997a_17 : Cases norm_3f7d5215997a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府农业机械化主管部门应当加强对农业机械产品和农业机械作业的质量监督，会同市场监督管理部门对农业机械产品的质量检验、质量认证工作进行监督管理。 -/
def norm_3f7d5215997a_22 : Norm := ⟨"各级人民政府农业机械化主管部门", "加强对农业机械产品和农业机械作业的质量监督，会同市场监督管理部门对农业机械产品的质量检验、质量认证工作进行监督管理", .require⟩
theorem cases_3f7d5215997a_22 : Cases norm_3f7d5215997a_22 .aligned .opposed := obligation _ _

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
-/
/- 原文节选　第三条　乡镇人民政府应当落实农产品质量安全监督管理责任，协助上级人民政府及有关部门做好农产品质量安全监督管理工作，加强乡镇农产品质量安全监督管理公共服务能力建设，开展农产品质量安全日常巡查、快速检测、技术指导、宣传培训等工作。 -/
def norm_bd1d39290ad4_3 : Norm := ⟨"乡镇人民政府", "落实农产品质量安全监督管理责任，协助上级人民政府及有关部门做好农产品质量安全监督管理工作，加强乡镇农产品质量安全监督管理公共服务能力建设，开展农产品质量安全日常巡查、快速检测、技术指导、宣传培训等工作", .require⟩
theorem cases_bd1d39290ad4_3 : Cases norm_bd1d39290ad4_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当引导和推广农产品标准化生产，鼓励和支持农产品生产企业、农民专业合作社、家庭农场、农业社会化服务组织带动农户开展标准化生产活动。 -/
def norm_bd1d39290ad4_5 : Norm := ⟨"县级以上人民政府", "引导和推广农产品标准化生产，鼓励和支持农产品生产企业、农民专业合作社、家庭农场、农业社会化服务组织带动农户开展标准化生产活动", .require⟩
theorem cases_bd1d39290ad4_5 : Cases norm_bd1d39290ad4_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府农业农村主管部门应当组织有关专家对本行政区域内可能影响农产品质量安全的潜在危害进行风险分析和评估，并根据风险评估结果采取相应措施，预防农产品质量安全事故的发生。 -/
def norm_bd1d39290ad4_9 : Norm := ⟨"省人民政府农业农村主管部门", "组织有关专家对本行政区域内可能影响农产品质量安全的潜在危害进行风险分析和评估，并根据风险评估结果采取相应措施，预防农产品质量安全事故的发生", .require⟩
theorem cases_bd1d39290ad4_9 : Cases norm_bd1d39290ad4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府农业农村主管部门应当加强农产品质量安全智慧监管平台建设，构建全程信息化农产品质量安全追溯体系，建立监测、预警、分级监管、全程防控的智慧监管模式。 -/
def norm_bd1d39290ad4_10 : Norm := ⟨"省人民政府农业农村主管部门", "加强农产品质量安全智慧监管平台建设，构建全程信息化农产品质量安全追溯体系，建立监测、预警、分级监管、全程防控的智慧监管模式", .require⟩
theorem cases_bd1d39290ad4_10 : Cases norm_bd1d39290ad4_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府农业农村主管部门应当制定农产品质量安全信用评价办法，开展信用动态评价，并定期向社会公布。 -/
def norm_bd1d39290ad4_20 : Norm := ⟨"省人民政府农业农村主管部门", "制定农产品质量安全信用评价办法，开展信用动态评价，并定期向社会公布", .require⟩
theorem cases_bd1d39290ad4_20 : Cases norm_bd1d39290ad4_20 .aligned .opposed := obligation _ _

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
-/
/- 原文节选　第三条　县级以上人民政府应当加强农作物种子工作的组织领导，将农作物种子管理所需经费纳入同级财政预算。 -/
def norm_d9e6a14006ed_3 : Norm := ⟨"县级以上人民政府", "加强农作物种子工作的组织领导，将农作物种子管理所需经费纳入同级财政预算", .require⟩
theorem cases_d9e6a14006ed_3 : Cases norm_d9e6a14006ed_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　省人民政府应当根据乡村振兴战略和现代农业发展的需要，制定农作物种业发展规划并组织实施。 -/
def norm_d9e6a14006ed_4 : Norm := ⟨"省人民政府", "根据乡村振兴战略和现代农业发展的需要，制定农作物种业发展规划并组织实施", .require⟩
theorem cases_d9e6a14006ed_4 : Cases norm_d9e6a14006ed_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当加大对种业发展的支持，实施育繁推一体化培育工程，积极扶持地方优势特色农作物种子产业，并采取多种措施对品种选育、生产、示范推广、种质资源保护、种子储备以及育种制种基地建设等给予扶持，对在种质资源保护工作和良种选育、推广等工作中成绩显著的单位或者个人给予表彰和奖励。 -/
def norm_d9e6a14006ed_5 : Norm := ⟨"县级以上人民政府", "加大对种业发展的支持，实施育繁推一体化培育工程，积极扶持地方优势特色农作物种子产业，并采取多种措施对品种选育、生产、示范推广、种质资源保护、种子储备以及育种制种基地建设等给予扶持，对在种质资源保护工作和良种选育、推广等工作中成绩显著的单位或者个人给予表彰和奖励", .require⟩
theorem cases_d9e6a14006ed_5 : Cases norm_d9e6a14006ed_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　任何单位和个人不得侵占和破坏农作物种质资源。 -/
def norm_d9e6a14006ed_6 : Norm := ⟨"任何单位和个人", "侵占和破坏农作物种质资源", .forbid⟩
theorem cases_d9e6a14006ed_6 : Cases norm_d9e6a14006ed_6 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　省人民政府农业农村主管部门应当建立农作物种质资源信息数据库。 -/
def norm_d9e6a14006ed_11 : Norm := ⟨"省人民政府农业农村主管部门", "建立农作物种质资源信息数据库", .require⟩
theorem cases_d9e6a14006ed_11 : Cases norm_d9e6a14006ed_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府农业农村主管部门应当加强与境外种质资源相关机构的合作，开展信息与技术交流，加大优异种质资源引进和交换力度，加快推进农作物种质资源引进中转基地建设。 -/
def norm_d9e6a14006ed_15 : Norm := ⟨"省人民政府农业农村主管部门", "加强与境外种质资源相关机构的合作，开展信息与技术交流，加大优异种质资源引进和交换力度，加快推进农作物种质资源引进中转基地建设", .require⟩
theorem cases_d9e6a14006ed_15 : Cases norm_d9e6a14006ed_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府农业农村主管部门应当建立农作物品种种性安全跟踪评价体系，定期组织开展相关评价工作。 -/
def norm_d9e6a14006ed_21 : Norm := ⟨"省人民政府农业农村主管部门", "建立农作物品种种性安全跟踪评价体系，定期组织开展相关评价工作", .require⟩
theorem cases_d9e6a14006ed_21 : Cases norm_d9e6a14006ed_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　种子生产经营者应当建立和保存包括种子来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容的生产经营档案，保证可追溯。 -/
def norm_d9e6a14006ed_26 : Norm := ⟨"种子生产经营者", "建立和保存包括种子来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容的生产经营档案，保证可追溯", .require⟩
theorem cases_d9e6a14006ed_26 : Cases norm_d9e6a14006ed_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　南繁管理机构应当在南繁基地内建设、管理和维护农作物病虫害及其他外来有害生物监测网络。 -/
def norm_d9e6a14006ed_38 : Norm := ⟨"南繁管理机构", "在南繁基地内建设、管理和维护农作物病虫害及其他外来有害生物监测网络", .require⟩
theorem cases_d9e6a14006ed_38 : Cases norm_d9e6a14006ed_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　南繁管理机构应当建立南繁信息化管理服务平台，为从事南繁活动的单位和个人提供病、虫、杂草及其他有害生物的在线预警监测、气象服务、土壤墒情、用地管理、知识产权信息等服务。 -/
def norm_d9e6a14006ed_39 : Norm := ⟨"南繁管理机构", "建立南繁信息化管理服务平台，为从事南繁活动的单位和个人提供病、虫、杂草及其他有害生物的在线预警监测、气象服务、土壤墒情、用地管理、知识产权信息等服务", .require⟩
theorem cases_d9e6a14006ed_39 : Cases norm_d9e6a14006ed_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当加强对种子管理工作的组织和协调，采取有效措施解决种子管理中的重大问题，建立农业农村、公安、自然资源、生态环境、市场监督管理、交通运输、邮政管理等有关部门的联合执法机制，维护种子管理秩序。 -/
def norm_d9e6a14006ed_45 : Norm := ⟨"县级以上人民政府", "加强对种子管理工作的组织和协调，采取有效措施解决种子管理中的重大问题，建立农业农村、公安、自然资源、生态环境、市场监督管理、交通运输、邮政管理等有关部门的联合执法机制，维护种子管理秩序", .require⟩
theorem cases_d9e6a14006ed_45 : Cases norm_d9e6a14006ed_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　省人民政府农业农村主管部门和质量技术监督部门应当制定本省农作物种子的地方标准，推进种子生产、加工标准化。 -/
def norm_d9e6a14006ed_46 : Norm := ⟨"省人民政府农业农村主管部门和质量技术监督部门", "制定本省农作物种子的地方标准，推进种子生产、加工标准化", .require⟩
theorem cases_d9e6a14006ed_46 : Cases norm_d9e6a14006ed_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府农业农村主管部门应当对种子生产企业加强田间质量监督，对田间质量和隔离条件达不到标准的，责令其限期整改，并监督种子生产企业对不合格的种子作改变用途处理。 -/
def norm_d9e6a14006ed_47 : Norm := ⟨"县级以上人民政府农业农村主管部门", "对种子生产企业加强田间质量监督，对田间质量和隔离条件达不到标准的，责令其限期整改，并监督种子生产企业对不合格的种子作改变用途处理", .require⟩
theorem cases_d9e6a14006ed_47 : Cases norm_d9e6a14006ed_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府农业农村主管部门应当建立种子生产经营企业诚信档案，每半年向社会公布诚信记录。 -/
def norm_d9e6a14006ed_52 : Norm := ⟨"县级以上人民政府农业农村主管部门", "建立种子生产经营企业诚信档案，每半年向社会公布诚信记录", .require⟩
theorem cases_d9e6a14006ed_52 : Cases norm_d9e6a14006ed_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　省人民政府农业农村主管部门应当建立种业信息服务平台，加强农作物品种审定、登记、种子生产、加工、流通等各环节的信息管理，实现信息联通共享。 -/
def norm_d9e6a14006ed_53 : Norm := ⟨"省人民政府农业农村主管部门", "建立种业信息服务平台，加强农作物品种审定、登记、种子生产、加工、流通等各环节的信息管理，实现信息联通共享", .require⟩
theorem cases_d9e6a14006ed_53 : Cases norm_d9e6a14006ed_53 .aligned .opposed := obligation _ _

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
-/
/- 原文节选　第七条　省人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。 -/
def norm_f96c7ddec92d_7 : Norm := ⟨"省人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_f96c7ddec92d_7 : Cases norm_f96c7ddec92d_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_f96c7ddec92d_9 : Norm := ⟨"省人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_f96c7ddec92d_9 : Cases norm_f96c7ddec92d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人大常委会法制工作机构应当向省人大代表和有关单位征集立法项目建议，并通过报刊、网络等媒体公开向社会征集立法项目建议。 -/
def norm_f96c7ddec92d_12 : Norm := ⟨"省人大常委会法制工作机构", "向省人大代表和有关单位征集立法项目建议，并通过报刊、网络等媒体公开向社会征集立法项目建议", .require⟩
theorem cases_f96c7ddec92d_12 : Cases norm_f96c7ddec92d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　有地方性法规议案权的机关应当在省人民代表大会换届后及时提出立法规划项目建议，并在每年第四季度提出下一年度立法计划项目建议。 -/
def norm_f96c7ddec92d_13 : Norm := ⟨"有地方性法规议案权的机关", "在省人民代表大会换届后及时提出立法规划项目建议，并在每年第四季度提出下一年度立法计划项目建议", .require⟩
theorem cases_f96c7ddec92d_13 : Cases norm_f96c7ddec92d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人大常委会法制工作机构应当对各方面提出的立法建议和意见进行综合协调、研究论证，提出立法规划草案和立法计划草案。 -/
def norm_f96c7ddec92d_14 : Norm := ⟨"省人大常委会法制工作机构", "对各方面提出的立法建议和意见进行综合协调、研究论证，提出立法规划草案和立法计划草案", .require⟩
theorem cases_f96c7ddec92d_14 : Cases norm_f96c7ddec92d_14 .aligned .opposed := obligation _ _

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
-/
/- 原文节选　第四条　县级以上人民政府应当加强劳动保障监察队伍和执法装备建设，提高劳动保障监察执法能力。 -/
def norm_5222498be841_4 : Norm := ⟨"县级以上人民政府", "加强劳动保障监察队伍和执法装备建设，提高劳动保障监察执法能力", .require⟩
theorem cases_5222498be841_4 : Cases norm_5222498be841_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　劳动保障行政部门应当建立用人单位及相关责任人劳动保障守法诚信档案，对用人单位开展守法诚信等级评价。 -/
def norm_5222498be841_22 : Norm := ⟨"劳动保障行政部门", "建立用人单位及相关责任人劳动保障守法诚信档案，对用人单位开展守法诚信等级评价", .require⟩
theorem cases_5222498be841_22 : Cases norm_5222498be841_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其有关部门应当建立健全劳动保障方面的预警机制。 -/
def norm_5222498be841_23 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全劳动保障方面的预警机制", .require⟩
theorem cases_5222498be841_23 : Cases norm_5222498be841_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　劳动保障行政部门应当与市场监管、住房城乡建设、民政、交通运输、水务、公安、发展改革、财政、机构编制、卫生健康、应急管理、信用管理等部门和金融机构建立执法协调配合和信息共享机制。 -/
def norm_5222498be841_24 : Norm := ⟨"劳动保障行政部门", "与市场监管、住房城乡建设、民政、交通运输、水务、公安、发展改革、财政、机构编制、卫生健康、应急管理、信用管理等部门和金融机构建立执法协调配合和信息共享机制", .require⟩
theorem cases_5222498be841_24 : Cases norm_5222498be841_24 .aligned .opposed := obligation _ _

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
-/
/- 原文节选　第四条　省人民政府应当根据流域生态环境保护和社会经济发展需要，制定和调整流域内各河段的水质控制目标，并向社会公布。 -/
def norm_85a1932dad39_4 : Norm := ⟨"省人民政府", "根据流域生态环境保护和社会经济发展需要，制定和调整流域内各河段的水质控制目标，并向社会公布", .require⟩
theorem cases_85a1932dad39_4 : Cases norm_85a1932dad39_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　政府应当鼓励、引导流域内农业、养殖业等产业的生产者综合利用生产废弃物，发展循环经济，实施资源化综合利用。 -/
def norm_85a1932dad39_15 : Norm := ⟨"政府", "鼓励、引导流域内农业、养殖业等产业的生产者综合利用生产废弃物，发展循环经济，实施资源化综合利用", .require⟩
theorem cases_85a1932dad39_15 : Cases norm_85a1932dad39_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府生态环境主管部门应当在南渡江干流的市、县、自治县交接断面，流域内跨市、县、自治县的饮用水地表水源保护区和重要河段设置水质自动监测点。 -/
def norm_85a1932dad39_18 : Norm := ⟨"省人民政府生态环境主管部门", "在南渡江干流的市、县、自治县交接断面，流域内跨市、县、自治县的饮用水地表水源保护区和重要河段设置水质自动监测点", .require⟩
theorem cases_85a1932dad39_18 : Cases norm_85a1932dad39_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府林业主管部门应当根据土地利用总体规划和流域生态环境保护的需要，会同省人民政府生态环境主管部门编制流域内生态公益林规划，报省人民政府批准。 -/
def norm_85a1932dad39_25 : Norm := ⟨"省人民政府林业主管部门", "根据土地利用总体规划和流域生态环境保护的需要，会同省人民政府生态环境主管部门编制流域内生态公益林规划，报省人民政府批准", .require⟩
theorem cases_85a1932dad39_25 : Cases norm_85a1932dad39_25 .aligned .opposed := obligation _ _

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
-/
/- 原文节选　第四十条　选举委员会应当根据各选区选民分布状况，按照方便选民投票的原则设立投票站，进行选举。 -/
def norm_0c99e12c1a6d_40 : Norm := ⟨"选举委员会", "根据各选区选民分布状况，按照方便选民投票的原则设立投票站，进行选举", .require⟩
theorem cases_0c99e12c1a6d_40 : Cases norm_0c99e12c1a6d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　选举机构应当组织选民在选举日当天到选举会场、投票站或者流动票箱投票。 -/
def norm_0c99e12c1a6d_45 : Norm := ⟨"选举机构", "组织选民在选举日当天到选举会场、投票站或者流动票箱投票", .require⟩
theorem cases_0c99e12c1a6d_45 : Cases norm_0c99e12c1a6d_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　公民不得同时担任两个以上无隶属关系的行政区域的人民代表大会代表。 -/
def norm_0c99e12c1a6d_51 : Norm := ⟨"公民", "同时担任两个以上无隶属关系的行政区域的人民代表大会代表", .forbid⟩
theorem cases_0c99e12c1a6d_51 : Cases norm_0c99e12c1a6d_51 .opposed .aligned := prohibition _ _

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
-/
/- 原文节选　第六条　沿海地区各级人民政府应当加强海上国家安全人民防线建设，在沿海一线乡镇、村组、相关单位建立海上国家安全人民防线网络，完善信息沟通渠道，鼓励和引导海洋渔业相关从业单位和人员发现并报告涉嫌间谍行为的情况或者线索。 -/
def norm_6023e6f6b01e_6 : Norm := ⟨"沿海地区各级人民政府", "加强海上国家安全人民防线建设，在沿海一线乡镇、村组、相关单位建立海上国家安全人民防线网络，完善信息沟通渠道，鼓励和引导海洋渔业相关从业单位和人员发现并报告涉嫌间谍行为的情况或者线索", .require⟩
theorem cases_6023e6f6b01e_6 : Cases norm_6023e6f6b01e_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省国家安全机关应当会同有关部门，根据单位性质、所属行业、涉密等级、涉外程度以及是否发生过危害国家安全案件、事件等因素，依法编制并动态调整本省反间谍安全防范重点单位名录，以书面形式告知重点单位。 -/
def norm_6023e6f6b01e_11 : Norm := ⟨"省国家安全机关", "会同有关部门，根据单位性质、所属行业、涉密等级、涉外程度以及是否发生过危害国家安全案件、事件等因素，依法编制并动态调整本省反间谍安全防范重点单位名录，以书面形式告知重点单位", .require⟩
theorem cases_6023e6f6b01e_11 : Cases norm_6023e6f6b01e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　国家安全机关应当加强对涉及种业、航天、深海等领域安全的单位反间谍安全防范工作的指导。 -/
def norm_6023e6f6b01e_16 : Norm := ⟨"国家安全机关", "加强对涉及种业、航天、深海等领域安全的单位反间谍安全防范工作的指导", .require⟩
theorem cases_6023e6f6b01e_16 : Cases norm_6023e6f6b01e_16 .aligned .opposed := obligation _ _

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
-/
/- 原文节选　第六条　县级以上人民政府应当将古树名木保护经费列入同级财政预算，用于古树名木资源的调查、认定、保护、抢救以及古树名木保护的宣传、培训等工作。 -/
def norm_615757c8efba_6 : Norm := ⟨"县级以上人民政府", "将古树名木保护经费列入同级财政预算，用于古树名木资源的调查、认定、保护、抢救以及古树名木保护的宣传、培训等工作", .require⟩
theorem cases_615757c8efba_6 : Cases norm_615757c8efba_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强对古树名木保护的科学研究，推广应用科研成果，宣传普及保护知识，提高保护管理水平。 -/
def norm_615757c8efba_7 : Norm := ⟨"各级人民政府", "加强对古树名木保护的科学研究，推广应用科研成果，宣传普及保护知识，提高保护管理水平", .require⟩
theorem cases_615757c8efba_7 : Cases norm_615757c8efba_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府绿化委员会应当组织和协调省古树名木主管部门，根据古树名木的保护级别，制定养护技术规范和相应的保护措施，并向社会公布。 -/
def norm_615757c8efba_14 : Norm := ⟨"省人民政府绿化委员会", "组织和协调省古树名木主管部门，根据古树名木的保护级别，制定养护技术规范和相应的保护措施，并向社会公布", .require⟩
theorem cases_615757c8efba_14 : Cases norm_615757c8efba_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上古树名木主管部门应当将古树名木的分布情况，提供给同级城乡规划主管部门。 -/
def norm_615757c8efba_22 : Norm := ⟨"县级以上古树名木主管部门", "将古树名木的分布情况，提供给同级城乡规划主管部门", .require⟩
theorem cases_615757c8efba_22 : Cases norm_615757c8efba_22 .aligned .opposed := obligation _ _

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
-/
/- 原文节选　第十六条　县级以上人民政府应当在本级人民代表大会会议举行的七日前将预算草案及其报告、预算执行情况报告正式文本提交本级人民代表大会。 -/
def norm_3becb9c2f46d_16 : Norm := ⟨"县级以上人民政府", "在本级人民代表大会会议举行的七日前将预算草案及其报告、预算执行情况报告正式文本提交本级人民代表大会", .require⟩
theorem cases_3becb9c2f46d_16 : Cases norm_3becb9c2f46d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当在每年的六月至九月期间，向本级人大常委会提交上一年度本级决算草案和关于决算草案的报告。 -/
def norm_3becb9c2f46d_23 : Norm := ⟨"县级以上人民政府", "在每年的六月至九月期间，向本级人大常委会提交上一年度本级决算草案和关于决算草案的报告", .require⟩
theorem cases_3becb9c2f46d_23 : Cases norm_3becb9c2f46d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府审计机关应当按照真实、合法和效益的要求，对本级预算执行和其他财政收支情况以及决算草案进行审计监督，加强对政府债务、专项资金绩效和政策执行的审计监督，为本级人大常委会开展预算决算审查监督等提供支持。 -/
def norm_3becb9c2f46d_29 : Norm := ⟨"县级以上人民政府审计机关", "按照真实、合法和效益的要求，对本级预算执行和其他财政收支情况以及决算草案进行审计监督，加强对政府债务、专项资金绩效和政策执行的审计监督，为本级人大常委会开展预算决算审查监督等提供支持", .require⟩
theorem cases_3becb9c2f46d_29 : Cases norm_3becb9c2f46d_29 .aligned .opposed := obligation _ _

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
-/
/- 原文节选　第八条　规范性文件制定机关应当依照法定权限和程序制定、发布规范性文件，加强规范性文件报送备案工作，建立健全工作制度，明确负责规范性文件报送备案工作的机构和人员。 -/
def norm_df5c3177541b_8 : Norm := ⟨"规范性文件制定机关", "依照法定权限和程序制定、发布规范性文件，加强规范性文件报送备案工作，建立健全工作制度，明确负责规范性文件报送备案工作的机构和人员", .require⟩
theorem cases_df5c3177541b_8 : Cases norm_df5c3177541b_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　制定机关应当建立健全常态化清理工作机制，根据维护国家法制统一的原则和改革发展的需要，定期对制定的规范性文件开展清理，或者对有关规范性文件组织开展集中清理。 -/
def norm_df5c3177541b_27 : Norm := ⟨"制定机关", "建立健全常态化清理工作机制，根据维护国家法制统一的原则和改革发展的需要，定期对制定的规范性文件开展清理，或者对有关规范性文件组织开展集中清理", .require⟩
theorem cases_df5c3177541b_27 : Cases norm_df5c3177541b_27 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　法制工作机构应当督促制定机关履行规范性文件报送备案的职责，及时了解规范性文件报送备案的有关情况。 -/
def norm_df5c3177541b_42 : Norm := ⟨"法制工作机构", "督促制定机关履行规范性文件报送备案的职责，及时了解规范性文件报送备案的有关情况", .require⟩
theorem cases_df5c3177541b_42 : Cases norm_df5c3177541b_42 .aligned .opposed := obligation _ _

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
-/
/- 原文节选　第二十七条　任何单位和个人不得以“祖宗地”为由要求确认土地权属。 -/
def norm_21ef2179a007_27 : Norm := ⟨"任何单位和个人", "以“祖宗地”为由要求确认土地权属", .forbid⟩
theorem cases_21ef2179a007_27 : Cases norm_21ef2179a007_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　县级以上人民政府应当指定其所属的一个部门（以下简称土地权属争议调处机构）具体承办土地权属争议调查处理工作。 -/
def norm_21ef2179a007_36 : Norm := ⟨"县级以上人民政府", "指定其所属的一个部门（以下简称土地权属争议调处机构）具体承办土地权属争议调查处理工作", .require⟩
theorem cases_21ef2179a007_36 : Cases norm_21ef2179a007_36 .aligned .opposed := obligation _ _

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
-/
/- 原文节选　第四条　县级以上人民政府应当将发展城乡供水事业纳入国民经济和社会发展规划以及国土空间规划，统筹安排资金，加强水源保护和城乡供水设施建设改造管理，促进提升城乡供水能力和公共服务水平，保障城乡供水安全。 -/
def norm_f50b929bac03_4 : Norm := ⟨"县级以上人民政府", "将发展城乡供水事业纳入国民经济和社会发展规划以及国土空间规划，统筹安排资金，加强水源保护和城乡供水设施建设改造管理，促进提升城乡供水能力和公共服务水平，保障城乡供水安全", .require⟩
theorem cases_f50b929bac03_4 : Cases norm_f50b929bac03_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自改装、拆除或者迁移城乡供水设施。 -/
def norm_f50b929bac03_15 : Norm := ⟨"任何单位和个人", "擅自改装、拆除或者迁移城乡供水设施", .forbid⟩
theorem cases_f50b929bac03_15 : Cases norm_f50b929bac03_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　供水单位应当建立供水管道及其附属设施的巡查制度及接报制度，加强日常检查巡查和经常性维修养护，保证城乡供水设施安全、正常运行。 -/
def norm_f50b929bac03_17 : Norm := ⟨"供水单位", "建立供水管道及其附属设施的巡查制度及接报制度，加强日常检查巡查和经常性维修养护，保证城乡供水设施安全、正常运行", .require⟩
theorem cases_f50b929bac03_17 : Cases norm_f50b929bac03_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　供水单位应当保证出厂水、管网水的水质符合国家标准。 -/
def norm_f50b929bac03_18 : Norm := ⟨"供水单位", "保证出厂水、管网水的水质符合国家标准", .require⟩
theorem cases_f50b929bac03_18 : Cases norm_f50b929bac03_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　供水单位应当逐步建设完善供水运营管理信息平台，加强城乡供水智能监控与调度管理，提高供水设施运行质量和效率。 -/
def norm_f50b929bac03_20 : Norm := ⟨"供水单位", "逐步建设完善供水运营管理信息平台，加强城乡供水智能监控与调度管理，提高供水设施运行质量和效率", .require⟩
theorem cases_f50b929bac03_20 : Cases norm_f50b929bac03_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府水行政主管部门应当制定供水报装“一站式”办理和“互联网+”服务的程序和标准，指导和推动供水单位优化报装流程，精简申请材料，提高办理效率，提升用户服务体验。 -/
def norm_f50b929bac03_26 : Norm := ⟨"县级以上人民政府水行政主管部门", "制定供水报装“一站式”办理和“互联网+”服务的程序和标准，指导和推动供水单位优化报装流程，精简申请材料，提高办理效率，提升用户服务体验", .require⟩
theorem cases_f50b929bac03_26 : Cases norm_f50b929bac03_26 .aligned .opposed := obligation _ _

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
-/
/- 原文节选　第四条　县级以上人民政府应当将农村与城市容貌和环境卫生事业统一纳入国民经济和社会发展规划，将农村与城市容貌和环境卫生事业所需经费一并列入财政预算，并建立以公共财政为主、社会资金为辅的多元化投入机制，逐步引导社会资本参与城乡环境卫生设施的建设和经营。 -/
def norm_062b51c15ee9_4 : Norm := ⟨"县级以上人民政府", "将农村与城市容貌和环境卫生事业统一纳入国民经济和社会发展规划，将农村与城市容貌和环境卫生事业所需经费一并列入财政预算，并建立以公共财政为主、社会资金为辅的多元化投入机制，逐步引导社会资本参与城乡环境卫生设施的建设和经营", .require⟩
theorem cases_062b51c15ee9_4 : Cases norm_062b51c15ee9_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当根据实际需要编制重要地段景观、照明、户外设置物、停车场、集贸市场等专项规划，经法定程序批准后实施，并向社会公布，接受公众监督。 -/
def norm_062b51c15ee9_7 : Norm := ⟨"县级以上人民政府", "根据实际需要编制重要地段景观、照明、户外设置物、停车场、集贸市场等专项规划，经法定程序批准后实施，并向社会公布，接受公众监督", .require⟩
theorem cases_062b51c15ee9_7 : Cases norm_062b51c15ee9_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府有关部门应当制定适应国际旅游岛建设和发展的城乡容貌标准，并公布实施。 -/
def norm_062b51c15ee9_8 : Norm := ⟨"省人民政府有关部门", "制定适应国际旅游岛建设和发展的城乡容貌标准，并公布实施", .require⟩
theorem cases_062b51c15ee9_8 : Cases norm_062b51c15ee9_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　集贸市场的管理单位应当保持场内和周围环境整洁，并按照垃圾日产生量设置垃圾收集容器，对垃圾实行日产日清。 -/
def norm_062b51c15ee9_34 : Norm := ⟨"集贸市场的管理单位", "保持场内和周围环境整洁，并按照垃圾日产生量设置垃圾收集容器，对垃圾实行日产日清", .require⟩
theorem cases_062b51c15ee9_34 : Cases norm_062b51c15ee9_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当加强对生活垃圾分类知识的宣传教育，推行生活垃圾分类投放、收集、运输和处理。 -/
def norm_062b51c15ee9_40 : Norm := ⟨"县级以上人民政府", "加强对生活垃圾分类知识的宣传教育，推行生活垃圾分类投放、收集、运输和处理", .require⟩
theorem cases_062b51c15ee9_40 : Cases norm_062b51c15ee9_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当推进生态文明村镇建设，通过开发公益性岗位、以工代赈和村民自治等方式，建立农村容貌和环境卫生用工制度，完善农村容貌和环境卫生管理制度，实现城乡容貌和环境卫生管理一体化。 -/
def norm_062b51c15ee9_46 : Norm := ⟨"县级以上人民政府", "推进生态文明村镇建设，通过开发公益性岗位、以工代赈和村民自治等方式，建立农村容貌和环境卫生用工制度，完善农村容貌和环境卫生管理制度，实现城乡容貌和环境卫生管理一体化", .require⟩
theorem cases_062b51c15ee9_46 : Cases norm_062b51c15ee9_46 .aligned .opposed := obligation _ _

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
-/
/- 原文节选　第六条　市政设施行政主管部门应当加强对新建、改建、扩建的市政设施工程的监督管理。 -/
def norm_814bb514de71_6 : Norm := ⟨"市政设施行政主管部门", "加强对新建、改建、扩建的市政设施工程的监督管理", .require⟩
theorem cases_814bb514de71_6 : Cases norm_814bb514de71_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自占用城市道路设施和占压地下管线。 -/
def norm_814bb514de71_18 : Norm := ⟨"任何单位和个人", "擅自占用城市道路设施和占压地下管线", .forbid⟩
theorem cases_814bb514de71_18 : Cases norm_814bb514de71_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　任何单位和个人不得擅自挖掘城市道路。 -/
def norm_814bb514de71_20 : Norm := ⟨"任何单位和个人", "擅自挖掘城市道路", .forbid⟩
theorem cases_814bb514de71_20 : Cases norm_814bb514de71_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　城市道路上下各种管线的产权单位应当将准确的竣工工程图纸和其他技术资料存入城市建设档案馆备查，否则，施工单位在挖掘城市道路时，因管线位置不明造成损坏的，不负赔偿责任。 -/
def norm_814bb514de71_22 : Norm := ⟨"城市道路上下各种管线的产权单位", "将准确的竣工工程图纸和其他技术资料存入城市建设档案馆备查，否则，施工单位在挖掘城市道路时，因管线位置不明造成损坏的，不负赔偿责任", .require⟩
theorem cases_814bb514de71_22 : Cases norm_814bb514de71_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市政设施行政主管部门应当充分利用现代化的办公手段整理归档资料，并在审批挖掘道路时，向施工单位提供地下管线资料。 -/
def norm_814bb514de71_23 : Norm := ⟨"市政设施行政主管部门", "充分利用现代化的办公手段整理归档资料，并在审批挖掘道路时，向施工单位提供地下管线资料", .require⟩
theorem cases_814bb514de71_23 : Cases norm_814bb514de71_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　挖掘道路的施工单位必须严格按照批准挖掘的位置、面积、时间以及有关的技术要求文明施工。 -/
def norm_814bb514de71_24 : Norm := ⟨"挖掘道路的施工单位", "严格按照批准挖掘的位置、面积、时间以及有关的技术要求文明施工", .require⟩
theorem cases_814bb514de71_24 : Cases norm_814bb514de71_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市政设施行政主管部门应当经常观测、检查城市桥涵设施质量变化情况，积累资料，防止意外事故发生，保证桥涵安全。 -/
def norm_814bb514de71_29 : Norm := ⟨"市政设施行政主管部门", "经常观测、检查城市桥涵设施质量变化情况，积累资料，防止意外事故发生，保证桥涵安全", .require⟩
theorem cases_814bb514de71_29 : Cases norm_814bb514de71_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　任何单位和个人不得破坏、侵占、毁损城市防洪设施和水文、通信设施以及防汛备用的器材、物料等。 -/
def norm_814bb514de71_39 : Norm := ⟨"任何单位和个人", "破坏、侵占、毁损城市防洪设施和水文、通信设施以及防汛备用的器材、物料等", .forbid⟩
theorem cases_814bb514de71_39 : Cases norm_814bb514de71_39 .opposed .aligned := prohibition _ _

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
-/
/- 原文节选　第十二条　用人单位及其从业人员应当缴纳的基本医疗保险费数额，由用人单位按月向医疗保障经办机构申报，并由医疗保障经办机构核定。 -/
def norm_42f4603e0bfc_12 : Norm := ⟨"用人单位及其从业人员", "缴纳的基本医疗保险费数额，由用人单位按月向医疗保障经办机构申报，并由医疗保障经办机构核定", .require⟩
theorem cases_42f4603e0bfc_12 : Cases norm_42f4603e0bfc_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　医疗保障经办机构应当为参保人建立基本医疗保险档案。 -/
def norm_42f4603e0bfc_21 : Norm := ⟨"医疗保障经办机构", "为参保人建立基本医疗保险档案", .require⟩
theorem cases_42f4603e0bfc_21 : Cases norm_42f4603e0bfc_21 .aligned .opposed := obligation _ _

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
-/
/- 原文节选　第四条　县级以上人民政府及其相关部门应当加大失业保险基金对预防失业和促进就业的投入，提高失业保险基金使用效率。 -/
def norm_5be887f8ce9a_4 : Norm := ⟨"县级以上人民政府及其相关部门", "加大失业保险基金对预防失业和促进就业的投入，提高失业保险基金使用效率", .require⟩
theorem cases_5be887f8ce9a_4 : Cases norm_5be887f8ce9a_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　失业保险经办机构应当及时向社会保险费征收机构提供用人单位社会保险登记以及变更登记、注销登记等有关情况。 -/
def norm_5be887f8ce9a_10 : Norm := ⟨"失业保险经办机构", "及时向社会保险费征收机构提供用人单位社会保险登记以及变更登记、注销登记等有关情况", .require⟩
theorem cases_5be887f8ce9a_10 : Cases norm_5be887f8ce9a_10 .aligned .opposed := obligation _ _

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
-/
/- 原文节选　第五条　用人单位应当按月向生育保险费征收机构足额缴纳生育保险费，其从业人员个人不缴纳生育保险费。 -/
def norm_fb8c9920aa3f_5 : Norm := ⟨"用人单位", "按月向生育保险费征收机构足额缴纳生育保险费，其从业人员个人不缴纳生育保险费", .require⟩
theorem cases_fb8c9920aa3f_5 : Cases norm_fb8c9920aa3f_5 .aligned .opposed := obligation _ _

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
-/
/- 原文节选　第三条　县级以上人民政府应当把城镇园林绿化建设纳入国民经济和社会发展计划，公共绿地建设和养护经费列入本级财政预算。 -/
def norm_aeadc4615c3a_3 : Norm := ⟨"县级以上人民政府", "把城镇园林绿化建设纳入国民经济和社会发展计划，公共绿地建设和养护经费列入本级财政预算", .require⟩
theorem cases_aeadc4615c3a_3 : Cases norm_aeadc4615c3a_3 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城镇园林绿化主管部门应当建立现有绿地和规划绿地的数据库，实施绿地数据的动态管理，并向社会开放，方便单位和个人查询。 -/
def norm_aeadc4615c3a_13 : Norm := ⟨"城镇园林绿化主管部门", "建立现有绿地和规划绿地的数据库，实施绿地数据的动态管理，并向社会开放，方便单位和个人查询", .require⟩
theorem cases_aeadc4615c3a_13 : Cases norm_aeadc4615c3a_13 .aligned .opposed := obligation _ _

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
-/
/- 原文节选　第六条　县级以上人民政府应当发挥多元化解纠纷工作的主导作用，将多元化解纠纷工作纳入法治政府建设规划，健全协调机制，督促政府有关部门建立健全化解纠纷责任制度，落实化解纠纷工作职责，引导社会力量参与化解纠纷。 -/
def norm_efdd6ec6e3bf_6 : Norm := ⟨"县级以上人民政府", "发挥多元化解纠纷工作的主导作用，将多元化解纠纷工作纳入法治政府建设规划，健全协调机制，督促政府有关部门建立健全化解纠纷责任制度，落实化解纠纷工作职责，引导社会力量参与化解纠纷", .require⟩
theorem cases_efdd6ec6e3bf_6 : Cases norm_efdd6ec6e3bf_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公安机关应当依法完善治安、交通事故调解和轻微刑事案件和解工作机制，依法协调当事人和解、调解。 -/
def norm_efdd6ec6e3bf_10 : Norm := ⟨"公安机关", "依法完善治安、交通事故调解和轻微刑事案件和解工作机制，依法协调当事人和解、调解", .require⟩
theorem cases_efdd6ec6e3bf_10 : Cases norm_efdd6ec6e3bf_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　信访工作机构应当通过法定途径分类处理信访事项，理顺信访与行政裁决、行政复议、仲裁和诉讼等制度的关系，畅通信访渠道，跟踪、督促和协调信访事项的办理。 -/
def norm_efdd6ec6e3bf_12 : Norm := ⟨"信访工作机构", "通过法定途径分类处理信访事项，理顺信访与行政裁决、行政复议、仲裁和诉讼等制度的关系，畅通信访渠道，跟踪、督促和协调信访事项的办理", .require⟩
theorem cases_efdd6ec6e3bf_12 : Cases norm_efdd6ec6e3bf_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府及有关部门应当健全纠纷排查分析预警调处工作制度。 -/
def norm_efdd6ec6e3bf_18 : Norm := ⟨"各级人民政府及有关部门", "健全纠纷排查分析预警调处工作制度", .require⟩
theorem cases_efdd6ec6e3bf_18 : Cases norm_efdd6ec6e3bf_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当为多元化解纠纷工作提供必要的经费保障，并纳入本级财政预算。 -/
def norm_efdd6ec6e3bf_39 : Norm := ⟨"各级人民政府", "为多元化解纠纷工作提供必要的经费保障，并纳入本级财政预算", .require⟩
theorem cases_efdd6ec6e3bf_39 : Cases norm_efdd6ec6e3bf_39 .aligned .opposed := obligation _ _

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
-/
/- 原文节选　第六条　省人民政府信息化主管部门应当会同省大数据管理机构和有关部门，按照适度超前、合理布局、绿色集约、资源共享的原则，编制本省大数据开发应用总体规划，报省人民政府批准后公布实施。 -/
def norm_9693e8ff41f2_6 : Norm := ⟨"省人民政府信息化主管部门", "会同省大数据管理机构和有关部门，按照适度超前、合理布局、绿色集约、资源共享的原则，编制本省大数据开发应用总体规划，报省人民政府批准后公布实施", .require⟩
theorem cases_9693e8ff41f2_6 : Cases norm_9693e8ff41f2_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府标准化主管部门应当会同省人民政府信息化主管部门和省大数据管理机构制定数据采集、开发、交换、共享、开放、安全等标准，实现数据准确、完整、规范，促进大数据的开发应用。 -/
def norm_9693e8ff41f2_7 : Norm := ⟨"省人民政府标准化主管部门", "会同省人民政府信息化主管部门和省大数据管理机构制定数据采集、开发、交换、共享、开放、安全等标准，实现数据准确、完整、规范，促进大数据的开发应用", .require⟩
theorem cases_9693e8ff41f2_7 : Cases norm_9693e8ff41f2_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府及有关部门应当加强大数据开发应用、安全等方面知识的宣传普及、教育培训，增强全社会大数据安全意识，提高大数据开发应用和安全风险防范能力。 -/
def norm_9693e8ff41f2_9 : Norm := ⟨"县级以上人民政府及有关部门", "加强大数据开发应用、安全等方面知识的宣传普及、教育培训，增强全社会大数据安全意识，提高大数据开发应用和安全风险防范能力", .require⟩
theorem cases_9693e8ff41f2_9 : Cases norm_9693e8ff41f2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当建立跨部门、跨区域、跨行业的大数据信息资源协同推进机制，统筹规划全省信息基础设施，推进信息资源的归集整合、共享开放和融合应用。 -/
def norm_9693e8ff41f2_10 : Norm := ⟨"省人民政府", "建立跨部门、跨区域、跨行业的大数据信息资源协同推进机制，统筹规划全省信息基础设施，推进信息资源的归集整合、共享开放和融合应用", .require⟩
theorem cases_9693e8ff41f2_10 : Cases norm_9693e8ff41f2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省大数据管理机构应当建设、管理全省统一的政务数据中心、信息共享交换平台、政务大数据公共服务平台和政务数据开放平台等政务信息资源共享开放基础设施以及全省基础性、公共性政务信息化项目。 -/
def norm_9693e8ff41f2_11 : Norm := ⟨"省大数据管理机构", "建设、管理全省统一的政务数据中心、信息共享交换平台、政务大数据公共服务平台和政务数据开放平台等政务信息资源共享开放基础设施以及全省基础性、公共性政务信息化项目", .require⟩
theorem cases_9693e8ff41f2_11 : Cases norm_9693e8ff41f2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省大数据管理机构应当统筹推动政务数据采集汇聚、登记管理、共享开放，推动社会数据汇聚融合、互联互通、开发利用。 -/
def norm_9693e8ff41f2_13 : Norm := ⟨"省大数据管理机构", "统筹推动政务数据采集汇聚、登记管理、共享开放，推动社会数据汇聚融合、互联互通、开发利用", .require⟩
theorem cases_9693e8ff41f2_13 : Cases norm_9693e8ff41f2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　政务部门应当按照采集数据类型、登记信息以及标准规范，在规定期限内将政务信息资源目录中的共享数据向全省统一的信息共享交换平台进行汇聚共享。 -/
def norm_9693e8ff41f2_16 : Norm := ⟨"政务部门", "按照采集数据类型、登记信息以及标准规范，在规定期限内将政务信息资源目录中的共享数据向全省统一的信息共享交换平台进行汇聚共享", .require⟩
theorem cases_9693e8ff41f2_16 : Cases norm_9693e8ff41f2_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　政务部门应当按照国家和本省有关规定提供和使用共享数据，并确保其共享开放的政务信息资源准确、完整、可用、及时更新。 -/
def norm_9693e8ff41f2_17 : Norm := ⟨"政务部门", "按照国家和本省有关规定提供和使用共享数据，并确保其共享开放的政务信息资源准确、完整、可用、及时更新", .require⟩
theorem cases_9693e8ff41f2_17 : Cases norm_9693e8ff41f2_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省大数据管理机构和政务部门应当推动原始性、可机器读取、可供社会化再利用的政务信息资源向社会开放，推动政务信息资源挖掘、增值利用和大数据产业发展。 -/
def norm_9693e8ff41f2_27 : Norm := ⟨"省大数据管理机构和政务部门", "推动原始性、可机器读取、可供社会化再利用的政务信息资源向社会开放，推动政务信息资源挖掘、增值利用和大数据产业发展", .require⟩
theorem cases_9693e8ff41f2_27 : Cases norm_9693e8ff41f2_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府及其部门应当加强大数据在政府决策、监督管理与服务等方面的应用，推动放管服改革，优化营商环境。 -/
def norm_9693e8ff41f2_28 : Norm := ⟨"县级以上人民政府及其部门", "加强大数据在政府决策、监督管理与服务等方面的应用，推动放管服改革，优化营商环境", .require⟩
theorem cases_9693e8ff41f2_28 : Cases norm_9693e8ff41f2_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及其部门应当推动大数据在公共安全、劳动就业、社会保障、城乡建设与管理、人口资源与环境、卫生健康、养老服务、社会救助、科技教育、文化旅游等领域的应用，优化公共资源配置，提升社会治理能力和服务民生水平。 -/
def norm_9693e8ff41f2_29 : Norm := ⟨"县级以上人民政府及其部门", "推动大数据在公共安全、劳动就业、社会保障、城乡建设与管理、人口资源与环境、卫生健康、养老服务、社会救助、科技教育、文化旅游等领域的应用，优化公共资源配置，提升社会治理能力和服务民生水平", .require⟩
theorem cases_9693e8ff41f2_29 : Cases norm_9693e8ff41f2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当制定大数据人才发展规划，培养和引进高端领军人才、急需紧缺人才，为大数据人才开展教学科研和创业创新等活动创造条件。 -/
def norm_9693e8ff41f2_36 : Norm := ⟨"县级以上人民政府", "制定大数据人才发展规划，培养和引进高端领军人才、急需紧缺人才，为大数据人才开展教学科研和创业创新等活动创造条件", .require⟩
theorem cases_9693e8ff41f2_36 : Cases norm_9693e8ff41f2_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省大数据管理机构应当培育数据交易市场，规范交易行为，鼓励和引导数据交易主体在依法设立的大数据交易平台进行数据交易，加强对大数据交易平台的监管。 -/
def norm_9693e8ff41f2_41 : Norm := ⟨"省大数据管理机构", "培育数据交易市场，规范交易行为，鼓励和引导数据交易主体在依法设立的大数据交易平台进行数据交易，加强对大数据交易平台的监管", .require⟩
theorem cases_9693e8ff41f2_41 : Cases norm_9693e8ff41f2_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　大数据交易平台建设单位应当制定和完善数据交易规则、信息披露规则、数据交易备案登记等管理制度。 -/
def norm_9693e8ff41f2_42 : Norm := ⟨"大数据交易平台建设单位", "制定和完善数据交易规则、信息披露规则、数据交易备案登记等管理制度", .require⟩
theorem cases_9693e8ff41f2_42 : Cases norm_9693e8ff41f2_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　政务部门和大数据生产经营单位应当制定数据安全等级、数据安全风险测评等管理制度，建立大数据安全重大风险识别处置机制，加强对大数据安全技术、设备和服务提供商的风险评估和安全管理。 -/
def norm_9693e8ff41f2_45 : Norm := ⟨"政务部门和大数据生产经营单位", "制定数据安全等级、数据安全风险测评等管理制度，建立大数据安全重大风险识别处置机制，加强对大数据安全技术、设备和服务提供商的风险评估和安全管理", .require⟩
theorem cases_9693e8ff41f2_45 : Cases norm_9693e8ff41f2_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　政务部门和大数据生产经营单位应当制定数据安全应急预案，采取有效的安全保护措施，防止数据丢失、毁损、泄露和篡改，确保数据安全。 -/
def norm_9693e8ff41f2_46 : Norm := ⟨"政务部门和大数据生产经营单位", "制定数据安全应急预案，采取有效的安全保护措施，防止数据丢失、毁损、泄露和篡改，确保数据安全", .require⟩
theorem cases_9693e8ff41f2_46 : Cases norm_9693e8ff41f2_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　省大数据管理机构应当会同有关部门建立大数据生产经营单位信用档案，记录数据生产、交易、应用、管理、安全等方面的信息，并按照有关规定纳入社会信用体系。 -/
def norm_9693e8ff41f2_50 : Norm := ⟨"省大数据管理机构", "会同有关部门建立大数据生产经营单位信用档案，记录数据生产、交易、应用、管理、安全等方面的信息，并按照有关规定纳入社会信用体系", .require⟩
theorem cases_9693e8ff41f2_50 : Cases norm_9693e8ff41f2_50 .aligned .opposed := obligation _ _

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
-/
/- 原文节选　第四条　县级以上人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入，明确相应责任主体、工作重点，督促有关部门依法履行监督管理职责。 -/
def norm_2d7c3fc23df0_4 : Norm := ⟨"县级以上人民政府", "将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入，明确相应责任主体、工作重点，督促有关部门依法履行监督管理职责", .require⟩
theorem cases_2d7c3fc23df0_4 : Cases norm_2d7c3fc23df0_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省人民政府应当制定考核办法，对省人民政府有关部门和市、县、自治县大气环境质量改善目标和大气污染防治重点任务完成情况开展考核评价，将考核结果纳入省人民政府有关部门及其负责人和市、县、自治县人民政府及其负责人年度考核评价的重要内容，并向社会公开考核结果。 -/
def norm_2d7c3fc23df0_5 : Norm := ⟨"省人民政府", "制定考核办法，对省人民政府有关部门和市、县、自治县大气环境质量改善目标和大气污染防治重点任务完成情况开展考核评价，将考核结果纳入省人民政府有关部门及其负责人和市、县、自治县人民政府及其负责人年度考核评价的重要内容，并向社会公开考核结果", .require⟩
theorem cases_2d7c3fc23df0_5 : Cases norm_2d7c3fc23df0_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及其有关部门应当加强大气环境保护宣传教育和普及工作，营造保护大气环境的良好氛围。 -/
def norm_2d7c3fc23df0_7 : Norm := ⟨"各级人民政府及其有关部门", "加强大气环境保护宣传教育和普及工作，营造保护大气环境的良好氛围", .require⟩
theorem cases_2d7c3fc23df0_7 : Cases norm_2d7c3fc23df0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　实行排污许可管理的企业事业单位和其他生产经营者应当按照国家和本省有关规定取得排污许可证，设置大气污染物排放口，并保持大气污染防治设施的正常使用。 -/
def norm_2d7c3fc23df0_10 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照国家和本省有关规定取得排污许可证，设置大气污染物排放口，并保持大气污染防治设施的正常使用", .require⟩
theorem cases_2d7c3fc23df0_10 : Cases norm_2d7c3fc23df0_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　设区的市级以上人民政府生态环境主管部门应当会同同级气象主管机构等有关部门建立污染天气监测预警、会商和信息通报等机制，对大气环境质量和污染天气进行预测预报。 -/
def norm_2d7c3fc23df0_14 : Norm := ⟨"设区的市级以上人民政府生态环境主管部门", "会同同级气象主管机构等有关部门建立污染天气监测预警、会商和信息通报等机制，对大气环境质量和污染天气进行预测预报", .require⟩
theorem cases_2d7c3fc23df0_14 : Cases norm_2d7c3fc23df0_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府工业和信息化主管部门应当制定全省新能源汽车推广使用规划，报省人民政府批准后实施。 -/
def norm_2d7c3fc23df0_21 : Norm := ⟨"省人民政府工业和信息化主管部门", "制定全省新能源汽车推广使用规划，报省人民政府批准后实施", .require⟩
theorem cases_2d7c3fc23df0_21 : Cases norm_2d7c3fc23df0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府市场监督管理主管部门应当会同商务、生态环境主管部门加强生产、销售成品油质量的监督检查。 -/
def norm_2d7c3fc23df0_25 : Norm := ⟨"县级以上人民政府市场监督管理主管部门", "会同商务、生态环境主管部门加强生产、销售成品油质量的监督检查", .require⟩
theorem cases_2d7c3fc23df0_25 : Cases norm_2d7c3fc23df0_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府及其农业农村等有关部门应当鼓励和支持采用先进适用技术，对秸秆、落叶等进行肥料化、饲料化、能源化、工业原料化、食用菌基料化等综合利用，加大对秸秆还田、收集一体化等农业机械的财政补贴力度。 -/
def norm_2d7c3fc23df0_37 : Norm := ⟨"各级人民政府及其农业农村等有关部门", "鼓励和支持采用先进适用技术，对秸秆、落叶等进行肥料化、饲料化、能源化、工业原料化、食用菌基料化等综合利用，加大对秸秆还田、收集一体化等农业机械的财政补贴力度", .require⟩
theorem cases_2d7c3fc23df0_37 : Cases norm_2d7c3fc23df0_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府应当科学精准加强秸秆、落叶等焚烧的组织、指导和管理。 -/
def norm_2d7c3fc23df0_38 : Norm := ⟨"各级人民政府", "科学精准加强秸秆、落叶等焚烧的组织、指导和管理", .require⟩
theorem cases_2d7c3fc23df0_38 : Cases norm_2d7c3fc23df0_38 .aligned .opposed := obligation _ _

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
-/
/- 原文节选　第二条　县级以上人民政府应当制定本行政区域的妇女发展规划，并将其纳入国民经济和社会发展规划。 -/
def norm_ca28d14acef3_2 : Norm := ⟨"县级以上人民政府", "制定本行政区域的妇女发展规划，并将其纳入国民经济和社会发展规划", .require⟩
theorem cases_ca28d14acef3_2 : Cases norm_ca28d14acef3_2 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当为权益受到侵害的妇女提供救助。 -/
def norm_ca28d14acef3_5 : Norm := ⟨"各级人民政府", "为权益受到侵害的妇女提供救助", .require⟩
theorem cases_ca28d14acef3_5 : Cases norm_ca28d14acef3_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各类学校不得拒收符合入学条件的专门学校结业、解除劳动教养及刑满释放的女性青少年入学，或者在接收其入学时附加其他条件。 -/
def norm_ca28d14acef3_10 : Norm := ⟨"各类学校", "拒收符合入学条件的专门学校结业、解除劳动教养及刑满释放的女性青少年入学，或者在接收其入学时附加其他条件", .forbid⟩
theorem cases_ca28d14acef3_10 : Cases norm_ca28d14acef3_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　县级以上人民政府应当采取措施，加大对妇女重大疾病救助和生育保障的经费投入，为城乡贫困妇女提供必要的医疗和生育救助。 -/
def norm_ca28d14acef3_13 : Norm := ⟨"县级以上人民政府", "采取措施，加大对妇女重大疾病救助和生育保障的经费投入，为城乡贫困妇女提供必要的医疗和生育救助", .require⟩
theorem cases_ca28d14acef3_13 : Cases norm_ca28d14acef3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何组织和个人不得以结婚、离婚、丧偶为由，强迫或者阻挠农村妇女迁移户籍。 -/
def norm_ca28d14acef3_15 : Norm := ⟨"任何组织和个人", "以结婚、离婚、丧偶为由，强迫或者阻挠农村妇女迁移户籍", .forbid⟩
theorem cases_ca28d14acef3_15 : Cases norm_ca28d14acef3_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　各级人民政府应当采取措施，保障农村纯女户家庭成员享有与本村集体经济组织其他成员平等的权益。 -/
def norm_ca28d14acef3_19 : Norm := ⟨"各级人民政府", "采取措施，保障农村纯女户家庭成员享有与本村集体经济组织其他成员平等的权益", .require⟩
theorem cases_ca28d14acef3_19 : Cases norm_ca28d14acef3_19 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
-/
/- 原文节选　第二条　县级以上人民政府应当加强对人民调解工作的领导，将人民调解工作纳入社会治理体系，推动人民调解组织建设和工作机制建设。 -/
def norm_78e0ec4873ab_2 : Norm := ⟨"县级以上人民政府", "加强对人民调解工作的领导，将人民调解工作纳入社会治理体系，推动人民调解组织建设和工作机制建设", .require⟩
theorem cases_78e0ec4873ab_2 : Cases norm_78e0ec4873ab_2 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府司法行政部门应当定期对人民调解员进行业务培训。 -/
def norm_78e0ec4873ab_12 : Norm := ⟨"县级以上人民政府司法行政部门", "定期对人民调解员进行业务培训", .require⟩
theorem cases_78e0ec4873ab_12 : Cases norm_78e0ec4873ab_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　人民调解委员会应当建立调解工作档案，将人民调解记录、调查记录、调解协议书、口头协议登记表、回访记录等材料立卷归档。 -/
def norm_78e0ec4873ab_33 : Norm := ⟨"人民调解委员会", "建立调解工作档案，将人民调解记录、调查记录、调解协议书、口头协议登记表、回访记录等材料立卷归档", .require⟩
theorem cases_78e0ec4873ab_33 : Cases norm_78e0ec4873ab_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当将司法行政部门指导人民调解工作经费、人民调解委员会工作补助经费和人民调解员补贴经费等人民调解工作所需经费列入财政预算。 -/
def norm_78e0ec4873ab_35 : Norm := ⟨"县级以上人民政府", "将司法行政部门指导人民调解工作经费、人民调解委员会工作补助经费和人民调解员补贴经费等人民调解工作所需经费列入财政预算", .require⟩
theorem cases_78e0ec4873ab_35 : Cases norm_78e0ec4873ab_35 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
-/
/- 原文节选　第五条　县级以上人民政府和军事机关应当制定本级防空袭方案及实施计划，并依照有关规定报请批准。 -/
def norm_a51a2802384c_5 : Norm := ⟨"县级以上人民政府和军事机关", "制定本级防空袭方案及实施计划，并依照有关规定报请批准", .require⟩
theorem cases_a51a2802384c_5 : Cases norm_a51a2802384c_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当根据国防建设的需要，结合城市建设和经济发展水平，制定人民防空工程建设规划，并纳入城市总体规划。 -/
def norm_a51a2802384c_8 : Norm := ⟨"县级以上人民政府", "根据国防建设的需要，结合城市建设和经济发展水平，制定人民防空工程建设规划，并纳入城市总体规划", .require⟩
theorem cases_a51a2802384c_8 : Cases norm_a51a2802384c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　人民防空主管部门应当会同工程质量监督部门对人民防空工程的质量进行监督检查。 -/
def norm_a51a2802384c_17 : Norm := ⟨"人民防空主管部门", "会同工程质量监督部门对人民防空工程的质量进行监督检查", .require⟩
theorem cases_a51a2802384c_17 : Cases norm_a51a2802384c_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　人民防空主管部门和规划主管部门应当共同确定人民防空工程地面的控制用地范围。 -/
def norm_a51a2802384c_20 : Norm := ⟨"人民防空主管部门和规划主管部门", "共同确定人民防空工程地面的控制用地范围", .require⟩
theorem cases_a51a2802384c_20 : Cases norm_a51a2802384c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自拆除人民防空工程。 -/
def norm_a51a2802384c_22 : Norm := ⟨"任何单位和个人", "擅自拆除人民防空工程", .forbid⟩
theorem cases_a51a2802384c_22 : Cases norm_a51a2802384c_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　县级以上人民政府应当组织有关部门制定城市人民防空疏散计划，并组织预定疏散地区的防空建设。 -/
def norm_a51a2802384c_26 : Norm := ⟨"县级以上人民政府", "组织有关部门制定城市人民防空疏散计划，并组织预定疏散地区的防空建设", .require⟩
theorem cases_a51a2802384c_26 : Cases norm_a51a2802384c_26 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
-/
/- 原文节选　第五条　人大常委会工作机构应当根据监督工作需要，围绕关系本省改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，于每年12月底前向人大常委会办事机构提出翌年监督工作计划的建议。 -/
def norm_2bb9efee1002_5 : Norm := ⟨"人大常委会工作机构", "根据监督工作需要，围绕关系本省改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，于每年12月底前向人大常委会办事机构提出翌年监督工作计划的建议", .require⟩
theorem cases_2bb9efee1002_5 : Cases norm_2bb9efee1002_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　人大常委会办事机构应当将翌年监督工作计划方案报秘书长（办公室主任）会议讨论后，于翌年第一季度前提请主任会议讨论通过。 -/
def norm_2bb9efee1002_6 : Norm := ⟨"人大常委会办事机构", "将翌年监督工作计划方案报秘书长（办公室主任）会议讨论后，于翌年第一季度前提请主任会议讨论通过", .require⟩
theorem cases_2bb9efee1002_6 : Cases norm_2bb9efee1002_6 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
-/
/- 原文节选　第四条　县级以上人民政府及其有关部门应当将推广普通话和推行规范汉字工作作为精神文明建设、爱国主义教育的重要内容，对开展国家通用语言文字工作所需人员和经费予以保障，为公民学习和使用国家通用语言文字提供条件。 -/
def norm_93a2bf78f879_4 : Norm := ⟨"县级以上人民政府及其有关部门", "将推广普通话和推行规范汉字工作作为精神文明建设、爱国主义教育的重要内容，对开展国家通用语言文字工作所需人员和经费予以保障，为公民学习和使用国家通用语言文字提供条件", .require⟩
theorem cases_93a2bf78f879_4 : Cases norm_93a2bf78f879_4 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
-/
/- 原文节选　第二条　县级以上人民政府应当将家庭教育工作纳入国民经济和社会发展规划，制定家庭教育工作专项规划，组织推进覆盖城乡的家庭教育指导服务体系建设，将家庭教育工作纳入基层社会治理体系、群众性精神文明创建活动。 -/
def norm_99cf8c9b3150_2 : Norm := ⟨"县级以上人民政府", "将家庭教育工作纳入国民经济和社会发展规划，制定家庭教育工作专项规划，组织推进覆盖城乡的家庭教育指导服务体系建设，将家庭教育工作纳入基层社会治理体系、群众性精神文明创建活动", .require⟩
theorem cases_99cf8c9b3150_2 : Cases norm_99cf8c9b3150_2 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府负责妇女儿童工作的机构应当组织教育、民政、卫生健康、妇女联合会等有关部门和单位，根据全国家庭教育指导大纲编写或者采用适合不同年龄段未成年人特点和本省实际的家庭教育指导读本，制定相应的家庭教育指导服务工作规范和评估规范。 -/
def norm_99cf8c9b3150_17 : Norm := ⟨"省人民政府负责妇女儿童工作的机构", "组织教育、民政、卫生健康、妇女联合会等有关部门和单位，根据全国家庭教育指导大纲编写或者采用适合不同年龄段未成年人特点和本省实际的家庭教育指导读本，制定相应的家庭教育指导服务工作规范和评估规范", .require⟩
theorem cases_99cf8c9b3150_17 : Cases norm_99cf8c9b3150_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府负责妇女儿童工作的机构应当组织教育、公安、民政、卫生健康、妇女联合会等有关部门和单位，统筹建设家庭教育信息化共享服务平台，开设公益性网上家长学校和网络课程，开通服务热线，提供线上家庭教育指导服务，促进优质家庭教育资源共建共享和推广应用。 -/
def norm_99cf8c9b3150_18 : Norm := ⟨"省人民政府负责妇女儿童工作的机构", "组织教育、公安、民政、卫生健康、妇女联合会等有关部门和单位，统筹建设家庭教育信息化共享服务平台，开设公益性网上家长学校和网络课程，开通服务热线，提供线上家庭教育指导服务，促进优质家庭教育资源共建共享和推广应用", .require⟩
theorem cases_99cf8c9b3150_18 : Cases norm_99cf8c9b3150_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当组织教育、民政、人力资源和社会保障、卫生健康、妇女联合会等有关部门和单位，建立家庭教育指导服务专业队伍，依托高等学校、科研机构或者互联网平台等，加强对专业人员的培养，提升其家庭教育指导服务水平。 -/
def norm_99cf8c9b3150_19 : Norm := ⟨"县级以上人民政府", "组织教育、民政、人力资源和社会保障、卫生健康、妇女联合会等有关部门和单位，建立家庭教育指导服务专业队伍，依托高等学校、科研机构或者互联网平台等，加强对专业人员的培养，提升其家庭教育指导服务水平", .require⟩
theorem cases_99cf8c9b3150_19 : Cases norm_99cf8c9b3150_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　家庭教育服务机构应当依法登记，加强自律管理，制定家庭教育服务规范，配备具有教育学、心理学、社会学等专业知识或者相关工作经验的从业人员，组织从业人员培训，提高从业人员的业务素质和能力。 -/
def norm_99cf8c9b3150_21 : Norm := ⟨"家庭教育服务机构", "依法登记，加强自律管理，制定家庭教育服务规范，配备具有教育学、心理学、社会学等专业知识或者相关工作经验的从业人员，组织从业人员培训，提高从业人员的业务素质和能力", .require⟩
theorem cases_99cf8c9b3150_21 : Cases norm_99cf8c9b3150_21 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
-/
/- 原文节选　第二条　县级以上人民政府应当将高质量充分就业纳入国民经济和社会发展规划，并制定促进就业的中长期规划和年度工作计划，实施积极的就业政策，多渠道扩大就业，以创业带动就业，逐步建立和完善市场就业机制。 -/
def norm_b63f335a2243_2 : Norm := ⟨"县级以上人民政府", "将高质量充分就业纳入国民经济和社会发展规划，并制定促进就业的中长期规划和年度工作计划，实施积极的就业政策，多渠道扩大就业，以创业带动就业，逐步建立和完善市场就业机制", .require⟩
theorem cases_b63f335a2243_2 : Cases norm_b63f335a2243_2 .aligned .opposed := obligation _ _

/- 原文节选　第三条　各级人民政府及有关部门应当建立促进就业目标责任制度。 -/
def norm_b63f335a2243_3 : Norm := ⟨"各级人民政府及有关部门", "建立促进就业目标责任制度", .require⟩
theorem cases_b63f335a2243_3 : Cases norm_b63f335a2243_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当加强对促进就业工作的组织领导，建立健全促进就业工作协调机制，完善就业工作联席会议制度，强化各部门分工协作，发挥工会、共青团、妇联、残联、工商联及其他社会组织的作用，共同做好促进就业工作。 -/
def norm_b63f335a2243_4 : Norm := ⟨"县级以上人民政府", "加强对促进就业工作的组织领导，建立健全促进就业工作协调机制，完善就业工作联席会议制度，强化各部门分工协作，发挥工会、共青团、妇联、残联、工商联及其他社会组织的作用，共同做好促进就业工作", .require⟩
theorem cases_b63f335a2243_4 : Cases norm_b63f335a2243_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当根据就业状况和就业工作目标，积极调整财政支出结构，结合财力加大资金投入，在同级财政预算中安排就业专项资金用于促进就业工作。 -/
def norm_b63f335a2243_5 : Norm := ⟨"县级以上人民政府", "根据就业状况和就业工作目标，积极调整财政支出结构，结合财力加大资金投入，在同级财政预算中安排就业专项资金用于促进就业工作", .require⟩
theorem cases_b63f335a2243_5 : Cases norm_b63f335a2243_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当统筹实施高校毕业生到基层从事支教、支农、支医和帮扶乡村振兴工作计划，农村义务教育阶段学校教师特设岗位计划，选聘高校毕业生到村任职工作计划，大学生志愿服务西部计划等专门项目，落实对到基层就业的高校毕业生各项优惠政策。 -/
def norm_b63f335a2243_10 : Norm := ⟨"县级以上人民政府", "统筹实施高校毕业生到基层从事支教、支农、支医和帮扶乡村振兴工作计划，农村义务教育阶段学校教师特设岗位计划，选聘高校毕业生到村任职工作计划，大学生志愿服务西部计划等专门项目，落实对到基层就业的高校毕业生各项优惠政策", .require⟩
theorem cases_b63f335a2243_10 : Cases norm_b63f335a2243_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当统筹城乡就业，完善进城就业农村劳动者户籍迁移、子女就学、公共卫生、住房租购和社会保障等方面政策措施，引导用人单位改善用工环境，为农村劳动者进城就业创造条件。 -/
def norm_b63f335a2243_12 : Norm := ⟨"县级以上人民政府", "统筹城乡就业，完善进城就业农村劳动者户籍迁移、子女就学、公共卫生、住房租购和社会保障等方面政策措施，引导用人单位改善用工环境，为农村劳动者进城就业创造条件", .require⟩
theorem cases_b63f335a2243_12 : Cases norm_b63f335a2243_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当通过组织发达地区与少数民族地区开展经济和劳务合作等途径，增加少数民族劳动者就业机会。 -/
def norm_b63f335a2243_13 : Norm := ⟨"县级以上人民政府", "通过组织发达地区与少数民族地区开展经济和劳务合作等途径，增加少数民族劳动者就业机会", .require⟩
theorem cases_b63f335a2243_13 : Cases norm_b63f335a2243_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当投资开发公益性岗位，拓宽公益性岗位范围，优先安排符合岗位要求的就业困难人员就业，按规定发放公益性岗位补贴。 -/
def norm_b63f335a2243_15 : Norm := ⟨"县级以上人民政府", "投资开发公益性岗位，拓宽公益性岗位范围，优先安排符合岗位要求的就业困难人员就业，按规定发放公益性岗位补贴", .require⟩
theorem cases_b63f335a2243_15 : Cases norm_b63f335a2243_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　人力资源社会保障行政部门应当加强对登记失业人员和领取失业保险金人员情况的信息监测。 -/
def norm_b63f335a2243_18 : Norm := ⟨"人力资源社会保障行政部门", "加强对登记失业人员和领取失业保险金人员情况的信息监测", .require⟩
theorem cases_b63f335a2243_18 : Cases norm_b63f335a2243_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当建立健全失业预警机制，根据失业率、长期失业者比例和失业平均周期等情况，确定失业预警线。 -/
def norm_b63f335a2243_19 : Norm := ⟨"县级以上人民政府", "建立健全失业预警机制，根据失业率、长期失业者比例和失业平均周期等情况，确定失业预警线", .require⟩
theorem cases_b63f335a2243_19 : Cases norm_b63f335a2243_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当面向社会征集创业项目，组建创业项目资源库，向创业者广泛推介。 -/
def norm_b63f335a2243_20 : Norm := ⟨"县级以上人民政府", "面向社会征集创业项目，组建创业项目资源库，向创业者广泛推介", .require⟩
theorem cases_b63f335a2243_20 : Cases norm_b63f335a2243_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当加强人力资源市场信息网络及相关设施建设，完善人力资源市场信息发布制度，利用电子政务网络平台、报刊、显示屏、公告栏等多种形式，定期向社会公布人力资源市场信息。 -/
def norm_b63f335a2243_21 : Norm := ⟨"县级以上人民政府", "加强人力资源市场信息网络及相关设施建设，完善人力资源市场信息发布制度，利用电子政务网络平台、报刊、显示屏、公告栏等多种形式，定期向社会公布人力资源市场信息", .require⟩
theorem cases_b63f335a2243_21 : Cases norm_b63f335a2243_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当建立健全覆盖城乡的公共就业服务体系，设立公共就业服务机构，开展公共就业服务。 -/
def norm_b63f335a2243_22 : Norm := ⟨"县级以上人民政府", "建立健全覆盖城乡的公共就业服务体系，设立公共就业服务机构，开展公共就业服务", .require⟩
theorem cases_b63f335a2243_22 : Cases norm_b63f335a2243_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　职业中介机构应当诚信服务，守法经营，在服务场所醒目位置放置许可证、营业执照等证件，标明服务项目、收费标准，公示工作人员姓名、照片等信息，公布投诉举报电话，并建立服务台账，记录服务对象、服务过程、服务结果和收费情况。 -/
def norm_b63f335a2243_24 : Norm := ⟨"职业中介机构", "诚信服务，守法经营，在服务场所醒目位置放置许可证、营业执照等证件，标明服务项目、收费标准，公示工作人员姓名、照片等信息，公布投诉举报电话，并建立服务台账，记录服务对象、服务过程、服务结果和收费情况", .require⟩
theorem cases_b63f335a2243_24 : Cases norm_b63f335a2243_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当结合财力加大对就业率高、技能人才培养成效显著的职业院校和技工学校的资金支持，并充分利用其现有资源开展职业技能培训。 -/
def norm_b63f335a2243_28 : Norm := ⟨"县级以上人民政府", "结合财力加大对就业率高、技能人才培养成效显著的职业院校和技工学校的资金支持，并充分利用其现有资源开展职业技能培训", .require⟩
theorem cases_b63f335a2243_28 : Cases norm_b63f335a2243_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当采取有效措施，大力开展职业技能培训，全面推行企业新型学徒制培训，构建贯穿劳动者学习工作终身、覆盖职业生涯全程的技能培训制度。 -/
def norm_b63f335a2243_31 : Norm := ⟨"县级以上人民政府", "采取有效措施，大力开展职业技能培训，全面推行企业新型学徒制培训，构建贯穿劳动者学习工作终身、覆盖职业生涯全程的技能培训制度", .require⟩
theorem cases_b63f335a2243_31 : Cases norm_b63f335a2243_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当组织中等职业学校、技工院校、职业技能培训机构开展劳动预备制培训，为不能继续升学的初中、高中毕业（肄业）生开展一定期限的职业技能教育和培训，使其取得相应的职业资格或者掌握一定的职业技能。 -/
def norm_b63f335a2243_32 : Norm := ⟨"县级以上人民政府", "组织中等职业学校、技工院校、职业技能培训机构开展劳动预备制培训，为不能继续升学的初中、高中毕业（肄业）生开展一定期限的职业技能教育和培训，使其取得相应的职业资格或者掌握一定的职业技能", .require⟩
theorem cases_b63f335a2243_32 : Cases norm_b63f335a2243_32 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
-/
/- 原文节选　第三条　各级工会及其工作人员应当认真履行职责，密切联系职工，代表职工利益，依法维护职工的合法权益。 -/
def norm_b30070b3e33a_3 : Norm := ⟨"各级工会及其工作人员", "认真履行职责，密切联系职工，代表职工利益，依法维护职工的合法权益", .require⟩
theorem cases_b30070b3e33a_3 : Cases norm_b30070b3e33a_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　用人单位应当支持、帮助职工依法建立工会。 -/
def norm_b30070b3e33a_4 : Norm := ⟨"用人单位", "支持、帮助职工依法建立工会", .require⟩
theorem cases_b30070b3e33a_4 : Cases norm_b30070b3e33a_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级工会的经费审查委员会应当每半年至少对工会财产和经费的使用、管理情况审查一次，并向全体职工公示。 -/
def norm_b30070b3e33a_7 : Norm := ⟨"各级工会的经费审查委员会", "每半年至少对工会财产和经费的使用、管理情况审查一次，并向全体职工公示", .require⟩
theorem cases_b30070b3e33a_7 : Cases norm_b30070b3e33a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上地方人民政府有关部门应当与同级工会建立劳动法律监督协作机制，依法支持工会开展劳动法律监督。 -/
def norm_b30070b3e33a_16 : Norm := ⟨"县级以上地方人民政府有关部门", "与同级工会建立劳动法律监督协作机制，依法支持工会开展劳动法律监督", .require⟩
theorem cases_b30070b3e33a_16 : Cases norm_b30070b3e33a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级劳动争议仲裁委员会应当有一名副主任委员由同级工会派出的代表出任，工会并可派出若干代表兼任仲裁员，参与劳动争议仲裁活动。 -/
def norm_b30070b3e33a_18 : Norm := ⟨"各级劳动争议仲裁委员会", "有一名副主任委员由同级工会派出的代表出任，工会并可派出若干代表兼任仲裁员，参与劳动争议仲裁活动", .require⟩
theorem cases_b30070b3e33a_18 : Cases norm_b30070b3e33a_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何组织和个人不得侵占、挪用和任意调拨工会的经费和财产。 -/
def norm_b30070b3e33a_31 : Norm := ⟨"任何组织和个人", "侵占、挪用和任意调拨工会的经费和财产", .forbid⟩
theorem cases_b30070b3e33a_31 : Cases norm_b30070b3e33a_31 .opposed .aligned := prohibition _ _

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
-/
/- 原文节选　第六条　省人民政府财政部门应当制定政府采购标准化工作程序，建立政府采购价格监测制度。 -/
def norm_fcd4a79e07d1_6 : Norm := ⟨"省人民政府财政部门", "制定政府采购标准化工作程序，建立政府采购价格监测制度", .require⟩
theorem cases_fcd4a79e07d1_6 : Cases norm_fcd4a79e07d1_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当推广电子化政府采购。 -/
def norm_fcd4a79e07d1_8 : Norm := ⟨"各级人民政府", "推广电子化政府采购", .require⟩
theorem cases_fcd4a79e07d1_8 : Cases norm_fcd4a79e07d1_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府财政部门应当根据采购人的政府采购需求，拟定适用协议供货的采购目录，并征询采购人意见后确定并公布。 -/
def norm_fcd4a79e07d1_26 : Norm := ⟨"县级以上人民政府财政部门", "根据采购人的政府采购需求，拟定适用协议供货的采购目录，并征询采购人意见后确定并公布", .require⟩
theorem cases_fcd4a79e07d1_26 : Cases norm_fcd4a79e07d1_26 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
-/
/- 原文节选　第三十五条　县级以上人民政府应当将村民自治经费补助资金列入财政预算，并建立随着经济社会发展视情逐步提高的增长机制，确保村民自治各项工作有效开展。 -/
def norm_c0a2890281fb_35 : Norm := ⟨"县级以上人民政府", "将村民自治经费补助资金列入财政预算，并建立随着经济社会发展视情逐步提高的增长机制，确保村民自治各项工作有效开展", .require⟩
theorem cases_c0a2890281fb_35 : Cases norm_c0a2890281fb_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　乡镇人民政府应当对村民委员会的工作给予指导、支持和帮助，对村民委员会协助政府开展工作提供必要的经费和条件。 -/
def norm_c0a2890281fb_36 : Norm := ⟨"乡镇人民政府", "对村民委员会的工作给予指导、支持和帮助，对村民委员会协助政府开展工作提供必要的经费和条件", .require⟩
theorem cases_c0a2890281fb_36 : Cases norm_c0a2890281fb_36 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
-/
/- 原文节选　第二条　各级人民政府应当加强对残疾人事业的领导，将残疾人事业纳入国民经济和社会发展计划，制定本行政区域的残疾人事业发展规划和年度计划，经费列入地方财政预算，建立稳定的经费保障机制，加大财政投入，促进残疾人事业与经济、社会协调发展。 -/
def norm_557cbf929148_2 : Norm := ⟨"各级人民政府", "加强对残疾人事业的领导，将残疾人事业纳入国民经济和社会发展计划，制定本行政区域的残疾人事业发展规划和年度计划，经费列入地方财政预算，建立稳定的经费保障机制，加大财政投入，促进残疾人事业与经济、社会协调发展", .require⟩
theorem cases_557cbf929148_2 : Cases norm_557cbf929148_2 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当将残疾人服务业纳入政府公共服务体系建设，以财政补贴、购买服务等方式扶持公民、法人和其他组织举办专门面向残疾人服务的社会组织和残疾人互助性社会组织。 -/
def norm_557cbf929148_5 : Norm := ⟨"各级人民政府", "将残疾人服务业纳入政府公共服务体系建设，以财政补贴、购买服务等方式扶持公民、法人和其他组织举办专门面向残疾人服务的社会组织和残疾人互助性社会组织", .require⟩
theorem cases_557cbf929148_5 : Cases norm_557cbf929148_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当将残疾人白内障复明手术、功能性肢体残疾矫治、小儿脑瘫治疗、精神病治疗等医疗康复项目纳入城镇居民基本医疗保险、城镇职工基本医疗保险、新型农村合作医疗范围。 -/
def norm_557cbf929148_8 : Norm := ⟨"县级以上人民政府", "将残疾人白内障复明手术、功能性肢体残疾矫治、小儿脑瘫治疗、精神病治疗等医疗康复项目纳入城镇居民基本医疗保险、城镇职工基本医疗保险、新型农村合作医疗范围", .require⟩
theorem cases_557cbf929148_8 : Cases norm_557cbf929148_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当完善残疾学生的助学制度，通过补助、资助和奖励等方式，对残疾学生、贫困残疾人家庭的学生提供帮助。 -/
def norm_557cbf929148_9 : Norm := ⟨"各级人民政府", "完善残疾学生的助学制度，通过补助、资助和奖励等方式，对残疾学生、贫困残疾人家庭的学生提供帮助", .require⟩
theorem cases_557cbf929148_9 : Cases norm_557cbf929148_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当设立特殊教育专项资金，用于发展特殊教育事业。 -/
def norm_557cbf929148_10 : Norm := ⟨"省人民政府", "设立特殊教育专项资金，用于发展特殊教育事业", .require⟩
theorem cases_557cbf929148_10 : Cases norm_557cbf929148_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府和有关部门应当采取措施，开发适合残疾人就业的公益性岗位，促进残疾人就业。 -/
def norm_557cbf929148_14 : Norm := ⟨"各级人民政府和有关部门", "采取措施，开发适合残疾人就业的公益性岗位，促进残疾人就业", .require⟩
theorem cases_557cbf929148_14 : Cases norm_557cbf929148_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府和有关部门应当鼓励残疾人自主择业和自主创业，在资金、经营场地等方面给予扶持，依法减免税费。 -/
def norm_557cbf929148_16 : Norm := ⟨"各级人民政府和有关部门", "鼓励残疾人自主择业和自主创业，在资金、经营场地等方面给予扶持，依法减免税费", .require⟩
theorem cases_557cbf929148_16 : Cases norm_557cbf929148_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当适当放宽贫困残疾人享受最低生活保障和生活救助待遇条件，对无劳动能力、无经济来源且无法定赡养、扶养、抚养人或者法定赡养、扶养、抚养人无赡养、扶养、抚养能力的残疾人按规定给予供养和救济。 -/
def norm_557cbf929148_18 : Norm := ⟨"县级以上人民政府", "适当放宽贫困残疾人享受最低生活保障和生活救助待遇条件，对无劳动能力、无经济来源且无法定赡养、扶养、抚养人或者法定赡养、扶养、抚养人无赡养、扶养、抚养能力的残疾人按规定给予供养和救济", .require⟩
theorem cases_557cbf929148_18 : Cases norm_557cbf929148_18 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
-/
/- 原文节选　第八条　医疗保健机构应当按照国家和本省有关规定，为育龄妇女、孕产妇、婴幼儿提供保健服务。 -/
def norm_f3c812443516_8 : Norm := ⟨"医疗保健机构", "按照国家和本省有关规定，为育龄妇女、孕产妇、婴幼儿提供保健服务", .require⟩
theorem cases_f3c812443516_8 : Cases norm_f3c812443516_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　婚前医学检查单位应当对接受婚前医学检查的人员，及时出具婚前医学检查证明，并建立婚前医学检查档案。 -/
def norm_f3c812443516_10 : Norm := ⟨"婚前医学检查单位", "对接受婚前医学检查的人员，及时出具婚前医学检查证明，并建立婚前医学检查档案", .require⟩
theorem cases_f3c812443516_10 : Cases norm_f3c812443516_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　医疗保健机构应当为孕产妇提供建立孕产妇保健手册、定期产前检查、孕产期保健教育和医学指导等孕产期保健服务。 -/
def norm_f3c812443516_12 : Norm := ⟨"医疗保健机构", "为孕产妇提供建立孕产妇保健手册、定期产前检查、孕产期保健教育和医学指导等孕产期保健服务", .require⟩
theorem cases_f3c812443516_12 : Cases norm_f3c812443516_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　医疗保健机构应当为婴幼儿建立儿童保健手册，对新生儿进行访视，并定期对婴幼儿进行健康检查和预防接种，为婴幼儿健康成长提供医疗保健服务。 -/
def norm_f3c812443516_19 : Norm := ⟨"医疗保健机构", "为婴幼儿建立儿童保健手册，对新生儿进行访视，并定期对婴幼儿进行健康检查和预防接种，为婴幼儿健康成长提供医疗保健服务", .require⟩
theorem cases_f3c812443516_19 : Cases norm_f3c812443516_19 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
-/
/- 原文节选　第三条　县级以上人民政府应当加强对水土保持工作的统一领导，将水土保持工作纳入国民经济和社会发展规划，对水土保持规划确定的任务，所需资金纳入本级财政预算，并组织实施。 -/
def norm_1a0fea2e80a9_3 : Norm := ⟨"县级以上人民政府", "加强对水土保持工作的统一领导，将水土保持工作纳入国民经济和社会发展规划，对水土保持规划确定的任务，所需资金纳入本级财政预算，并组织实施", .require⟩
theorem cases_1a0fea2e80a9_3 : Cases norm_1a0fea2e80a9_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上水行政主管部门应当会同有关部门，依据水土流失调查结果，在上级水土流失重点预防区和重点治理区划定结果的基础上，提出本级水土流失重点预防区和重点治理区划定方案，报本级人民政府批准后依法向社会公告，并报上一级水行政主管部门备案。 -/
def norm_1a0fea2e80a9_6 : Norm := ⟨"县级以上水行政主管部门", "会同有关部门，依据水土流失调查结果，在上级水土流失重点预防区和重点治理区划定结果的基础上，提出本级水土流失重点预防区和重点治理区划定方案，报本级人民政府批准后依法向社会公告，并报上一级水行政主管部门备案", .require⟩
theorem cases_1a0fea2e80a9_6 : Cases norm_1a0fea2e80a9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当加强对取土、挖砂、采石、采矿等活动的管理，预防和减轻水土流失。 -/
def norm_1a0fea2e80a9_10 : Norm := ⟨"县级以上人民政府", "加强对取土、挖砂、采石、采矿等活动的管理，预防和减轻水土流失", .require⟩
theorem cases_1a0fea2e80a9_10 : Cases norm_1a0fea2e80a9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当确定本行政区域内河流两岸、水库和湖泊周边、海岸带、侵蚀沟沟坡和沟岸的植物保护带范围，落实植物保护带的营造主体和管护主体，设立标志。 -/
def norm_1a0fea2e80a9_11 : Norm := ⟨"县级以上人民政府", "确定本行政区域内河流两岸、水库和湖泊周边、海岸带、侵蚀沟沟坡和沟岸的植物保护带范围，落实植物保护带的营造主体和管护主体，设立标志", .require⟩
theorem cases_1a0fea2e80a9_11 : Cases norm_1a0fea2e80a9_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上水行政主管部门应当对生产建设项目水土保持方案的实施情况进行跟踪检查，发现问题及时处理。 -/
def norm_1a0fea2e80a9_22 : Norm := ⟨"县级以上水行政主管部门", "对生产建设项目水土保持方案的实施情况进行跟踪检查，发现问题及时处理", .require⟩
theorem cases_1a0fea2e80a9_22 : Cases norm_1a0fea2e80a9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当根据水土保持规划确定的水土流失防治目标和任务，组织有关部门和单位开展水土流失重点预防区和重点治理区的水土保持重点工程建设，加大生态修复力度。 -/
def norm_1a0fea2e80a9_24 : Norm := ⟨"县级以上人民政府", "根据水土保持规划确定的水土流失防治目标和任务，组织有关部门和单位开展水土流失重点预防区和重点治理区的水土保持重点工程建设，加大生态修复力度", .require⟩
theorem cases_1a0fea2e80a9_24 : Cases norm_1a0fea2e80a9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上水行政主管部门应当加强水土保持监测工作，发挥水土保持监测工作在政府决策、经济社会发展和社会公众服务中的作用。 -/
def norm_1a0fea2e80a9_27 : Norm := ⟨"县级以上水行政主管部门", "加强水土保持监测工作，发挥水土保持监测工作在政府决策、经济社会发展和社会公众服务中的作用", .require⟩
theorem cases_1a0fea2e80a9_27 : Cases norm_1a0fea2e80a9_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省水行政主管部门应当建立健全全省水土保持监测网络，科学规划、合理设置水土保持监测站点，对全省水土流失进行动态监测，并定期公告监测结果。 -/
def norm_1a0fea2e80a9_28 : Norm := ⟨"省水行政主管部门", "建立健全全省水土保持监测网络，科学规划、合理设置水土保持监测站点，对全省水土流失进行动态监测，并定期公告监测结果", .require⟩
theorem cases_1a0fea2e80a9_28 : Cases norm_1a0fea2e80a9_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上水行政主管部门应当及时准确披露水土保持信息，保障公众知情权，维护公众环境权益。 -/
def norm_1a0fea2e80a9_32 : Norm := ⟨"县级以上水行政主管部门", "及时准确披露水土保持信息，保障公众知情权，维护公众环境权益", .require⟩
theorem cases_1a0fea2e80a9_32 : Cases norm_1a0fea2e80a9_32 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
-/
/- 原文节选　第四条　省人民政府自然资源和规划主管部门应当会同海洋行政主管部门，依据省国土空间总体规划组织编制省海岸带及海洋空间相关专项规划，报省人民政府批准。 -/
def norm_8cd26a304bbc_4 : Norm := ⟨"省人民政府自然资源和规划主管部门", "会同海洋行政主管部门，依据省国土空间总体规划组织编制省海岸带及海洋空间相关专项规划，报省人民政府批准", .require⟩
theorem cases_8cd26a304bbc_4 : Cases norm_8cd26a304bbc_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　有审批权的人民政府自然资源和规划主管部门应当对编制完成的海域使用论证报告书（表）组织专家评审并进行审查。 -/
def norm_8cd26a304bbc_12 : Norm := ⟨"有审批权的人民政府自然资源和规划主管部门", "对编制完成的海域使用论证报告书（表）组织专家评审并进行审查", .require⟩
theorem cases_8cd26a304bbc_12 : Cases norm_8cd26a304bbc_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　海域使用权人不得擅自改变用海批复和海域使用权出让合同确定的海域用途。 -/
def norm_8cd26a304bbc_26 : Norm := ⟨"海域使用权人", "擅自改变用海批复和海域使用权出让合同确定的海域用途", .forbid⟩
theorem cases_8cd26a304bbc_26 : Cases norm_8cd26a304bbc_26 .opposed .aligned := prohibition _ _

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
-/
/- 原文节选　第六条　消费者应当尊重经营者的劳动、人格和合法权益，挑选商品时爱护商品，举报、投诉、起诉时，实事求是并提供有关证据。 -/
def norm_f748abf5ed92_6 : Norm := ⟨"消费者", "尊重经营者的劳动、人格和合法权益，挑选商品时爱护商品，举报、投诉、起诉时，实事求是并提供有关证据", .require⟩
theorem cases_f748abf5ed92_6 : Cases norm_f748abf5ed92_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　有条件的经营者应当设立监督投诉电话。 -/
def norm_f748abf5ed92_10 : Norm := ⟨"有条件的经营者", "设立监督投诉电话", .require⟩
theorem cases_f748abf5ed92_10 : Cases norm_f748abf5ed92_10 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
-/
/- 原文节选　第四条　各级人民政府应当加强渔业水域的统一规划和综合开发利用，负责渔业法律法规和本办法的组织实施和监督检查。 -/
def norm_0e1f08581592_4 : Norm := ⟨"各级人民政府", "加强渔业水域的统一规划和综合开发利用，负责渔业法律法规和本办法的组织实施和监督检查", .require⟩
theorem cases_0e1f08581592_4 : Cases norm_0e1f08581592_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　渔业行政执法人员应当依法对渔业船舶、渔具、渔获物、捕捞方法、安全设施、船员证件以及从事渔业生产和经营活动的场所进行检查。 -/
def norm_0e1f08581592_9 : Norm := ⟨"渔业行政执法人员", "依法对渔业船舶、渔具、渔获物、捕捞方法、安全设施、船员证件以及从事渔业生产和经营活动的场所进行检查", .require⟩
theorem cases_0e1f08581592_9 : Cases norm_0e1f08581592_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府渔业行政主管部门应当会同有关部门，根据海洋功能区划、土地利用总体规划、城乡规划和环境保护规划、沿海防护林规划等相关专项规划，本省海岸带保护与开发管理有关规定和渔业资源状况及增养殖容量的要求，依法编制水域、滩涂养殖规划，报同级人民政府批准后公布实施。 -/
def norm_0e1f08581592_11 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "会同有关部门，根据海洋功能区划、土地利用总体规划、城乡规划和环境保护规划、沿海防护林规划等相关专项规划，本省海岸带保护与开发管理有关规定和渔业资源状况及增养殖容量的要求，依法编制水域、滩涂养殖规划，报同级人民政府批准后公布实施", .require⟩
theorem cases_0e1f08581592_11 : Cases norm_0e1f08581592_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何组织和个人不得擅自填毁或者围垦养殖的水域、滩涂、渔港或者渔业港湾。 -/
def norm_0e1f08581592_16 : Norm := ⟨"任何组织和个人", "擅自填毁或者围垦养殖的水域、滩涂、渔港或者渔业港湾", .forbid⟩
theorem cases_0e1f08581592_16 : Cases norm_0e1f08581592_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　县级以上人民政府渔业行政主管部门应当加强水产苗种和水产品质量管理，定期组织开展水产苗种和水产品免费质量检测，并采取措施发展无公害水产品养殖。 -/
def norm_0e1f08581592_19 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "加强水产苗种和水产品质量管理，定期组织开展水产苗种和水产品免费质量检测，并采取措施发展无公害水产品养殖", .require⟩
theorem cases_0e1f08581592_19 : Cases norm_0e1f08581592_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府渔业行政主管部门应当加强对养殖的水域环境、水质状况、水生生物毒性和疫情等的监控。 -/
def norm_0e1f08581592_20 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "加强对养殖的水域环境、水质状况、水生生物毒性和疫情等的监控", .require⟩
theorem cases_0e1f08581592_20 : Cases norm_0e1f08581592_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当在财政、信贷等方面支持发展外海和远洋捕捞业，鼓励、支持和引导从事捕捞生产的单位和个人加入专业合作经济组织，参加渔业互助保险组织。 -/
def norm_0e1f08581592_21 : Norm := ⟨"县级以上人民政府", "在财政、信贷等方面支持发展外海和远洋捕捞业，鼓励、支持和引导从事捕捞生产的单位和个人加入专业合作经济组织，参加渔业互助保险组织", .require⟩
theorem cases_0e1f08581592_21 : Cases norm_0e1f08581592_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府应当建设水生动物疫病防治和水产品质量安全检验检测网络，完善水产品质量安全防控体系。 -/
def norm_0e1f08581592_26 : Norm := ⟨"省人民政府", "建设水生动物疫病防治和水产品质量安全检验检测网络，完善水产品质量安全防控体系", .require⟩
theorem cases_0e1f08581592_26 : Cases norm_0e1f08581592_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府渔业行政主管部门应当做好渔业资源增殖工作，保护好人工增殖设施。 -/
def norm_0e1f08581592_29 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "做好渔业资源增殖工作，保护好人工增殖设施", .require⟩
theorem cases_0e1f08581592_29 : Cases norm_0e1f08581592_29 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
-/
/- 原文节选　第三条　县级以上人民政府应当加强对职业教育工作的领导、统筹协调和督导评估。 -/
def norm_467d15cffff0_3 : Norm := ⟨"县级以上人民政府", "加强对职业教育工作的领导、统筹协调和督导评估", .require⟩
theorem cases_467d15cffff0_3 : Cases norm_467d15cffff0_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　举办职业教育机构应当具备法律法规规定的条件，符合职业教育的统筹规划。 -/
def norm_467d15cffff0_6 : Norm := ⟨"举办职业教育机构", "具备法律法规规定的条件，符合职业教育的统筹规划", .require⟩
theorem cases_467d15cffff0_6 : Cases norm_467d15cffff0_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当调整中等职业教育结构，优化资源配置，合理扩大办学规模，根据社会需求设置专业，引导初中毕业生报考职业教育学校，促使中等职业教育与普通高中教育协调发展。 -/
def norm_467d15cffff0_9 : Norm := ⟨"县级以上人民政府", "调整中等职业教育结构，优化资源配置，合理扩大办学规模，根据社会需求设置专业，引导初中毕业生报考职业教育学校，促使中等职业教育与普通高中教育协调发展", .require⟩
theorem cases_467d15cffff0_9 : Cases norm_467d15cffff0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各类职业教育机构应当根据本省产业发展战略的要求面向社会开展多种职业培训。 -/
def norm_467d15cffff0_12 : Norm := ⟨"各类职业教育机构", "根据本省产业发展战略的要求面向社会开展多种职业培训", .require⟩
theorem cases_467d15cffff0_12 : Cases norm_467d15cffff0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当增加农村职业教育投入，落实农村职业教育机构的实习基地，并在项目、资金、信息、技术、师资、教学设备等方面给予扶持。 -/
def norm_467d15cffff0_13 : Norm := ⟨"县级以上人民政府", "增加农村职业教育投入，落实农村职业教育机构的实习基地，并在项目、资金、信息、技术、师资、教学设备等方面给予扶持", .require⟩
theorem cases_467d15cffff0_13 : Cases norm_467d15cffff0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府及其有关部门应当扶持残疾人职业教育的发展，对残疾青少年适当开展职业学校教育或职业技能培训。 -/
def norm_467d15cffff0_17 : Norm := ⟨"各级人民政府及其有关部门", "扶持残疾人职业教育的发展，对残疾青少年适当开展职业学校教育或职业技能培训", .require⟩
theorem cases_467d15cffff0_17 : Cases norm_467d15cffff0_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府及其有关部门应当做好劳动就业市场需求预测工作，强化对职业教育毕业生就业的规划、协调、管理、服务职能，采取多种形式，为毕（结）业生提供就业信息和求职场所。 -/
def norm_467d15cffff0_24 : Norm := ⟨"县级以上人民政府及其有关部门", "做好劳动就业市场需求预测工作，强化对职业教育毕业生就业的规划、协调、管理、服务职能，采取多种形式，为毕（结）业生提供就业信息和求职场所", .require⟩
theorem cases_467d15cffff0_24 : Cases norm_467d15cffff0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当依法保障职业教育教师的合法权益，提高其社会地位和物质待遇，逐步改善其工作、学习和生活条件。 -/
def norm_467d15cffff0_25 : Norm := ⟨"各级人民政府", "依法保障职业教育教师的合法权益，提高其社会地位和物质待遇，逐步改善其工作、学习和生活条件", .require⟩
theorem cases_467d15cffff0_25 : Cases norm_467d15cffff0_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府及其有关部门应当切实减轻职业教育机构的负担。 -/
def norm_467d15cffff0_32 : Norm := ⟨"各级人民政府及其有关部门", "切实减轻职业教育机构的负担", .require⟩
theorem cases_467d15cffff0_32 : Cases norm_467d15cffff0_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府及其有关部门应当定期对本行政区域职业教育机构的办学条件、教学管理、教学质量等方面进行检查评估。 -/
def norm_467d15cffff0_34 : Norm := ⟨"县级以上人民政府及其有关部门", "定期对本行政区域职业教育机构的办学条件、教学管理、教学质量等方面进行检查评估", .require⟩
theorem cases_467d15cffff0_34 : Cases norm_467d15cffff0_34 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
-/
/- 原文节选　第三条　县级以上人民政府应当加强道路交通安全工作，制定实施道路交通安全管理规划，改善道路通行条件，完善道路基础设施，保障道路交通安全经费。 -/
def norm_e83476478a4d_3 : Norm := ⟨"县级以上人民政府", "加强道路交通安全工作，制定实施道路交通安全管理规划，改善道路通行条件，完善道路基础设施，保障道路交通安全经费", .require⟩
theorem cases_e83476478a4d_3 : Cases norm_e83476478a4d_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何单位和个人应当依法履行道路交通安全义务，服从公安机关交通管理部门及其交通警察的管理，有权劝阻、举报道路交通安全违法行为，报告道路交通安全隐患。 -/
def norm_e83476478a4d_7 : Norm := ⟨"任何单位和个人", "依法履行道路交通安全义务，服从公安机关交通管理部门及其交通警察的管理，有权劝阻、举报道路交通安全违法行为，报告道路交通安全隐患", .require⟩
theorem cases_e83476478a4d_7 : Cases norm_e83476478a4d_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　机动车生产企业应当按照国家强制性标准要求，在国家规定的整车产品生产地，完成机动车装配。 -/
def norm_e83476478a4d_8 : Norm := ⟨"机动车生产企业", "按照国家强制性标准要求，在国家规定的整车产品生产地，完成机动车装配", .require⟩
theorem cases_e83476478a4d_8 : Cases norm_e83476478a4d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　机动车回收企业应当登记报废机动车回收拆解信息，建立报废回收机动车信息共享平台，接受公安机关交通管理、商务等主管部门监督。 -/
def norm_e83476478a4d_11 : Norm := ⟨"机动车回收企业", "登记报废机动车回收拆解信息，建立报废回收机动车信息共享平台，接受公安机关交通管理、商务等主管部门监督", .require⟩
theorem cases_e83476478a4d_11 : Cases norm_e83476478a4d_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　道路主管部门应当在没有交通信号灯控制的道路交叉路口及其他机动车出入口，设置警示标志、让行标志以及减速设施。 -/
def norm_e83476478a4d_22 : Norm := ⟨"道路主管部门", "在没有交通信号灯控制的道路交叉路口及其他机动车出入口，设置警示标志、让行标志以及减速设施", .require⟩
theorem cases_e83476478a4d_22 : Cases norm_e83476478a4d_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　道路主管部门应当根据需要在高速公路、城市快速路出入口和其他道路设置车辆载重检测设备。 -/
def norm_e83476478a4d_30 : Norm := ⟨"道路主管部门", "根据需要在高速公路、城市快速路出入口和其他道路设置车辆载重检测设备", .require⟩
theorem cases_e83476478a4d_30 : Cases norm_e83476478a4d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上公安机关交通管理部门应当依法建设、管理道路交通技术监控系统。 -/
def norm_e83476478a4d_31 : Norm := ⟨"县级以上公安机关交通管理部门", "依法建设、管理道路交通技术监控系统", .require⟩
theorem cases_e83476478a4d_31 : Cases norm_e83476478a4d_31 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当建立道路交通安全责任制和交通事故应急机制，将道路交通安全工作纳入安全生产和社会管理综合治理考核内容，定期组织评价交通安全状况，依法追究对发生重特大交通事故负有责任的单位和人员的行政责任。 -/
def norm_e83476478a4d_52 : Norm := ⟨"县级以上人民政府", "建立道路交通安全责任制和交通事故应急机制，将道路交通安全工作纳入安全生产和社会管理综合治理考核内容，定期组织评价交通安全状况，依法追究对发生重特大交通事故负有责任的单位和人员的行政责任", .require⟩
theorem cases_e83476478a4d_52 : Cases norm_e83476478a4d_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当组织交通运输、公安、工商等部门完善联合治理车辆超限超载超速运输和路面执法协作工作机制，加强车辆超限超载超速运输的综合治理。 -/
def norm_e83476478a4d_53 : Norm := ⟨"县级以上人民政府", "组织交通运输、公安、工商等部门完善联合治理车辆超限超载超速运输和路面执法协作工作机制，加强车辆超限超载超速运输的综合治理", .require⟩
theorem cases_e83476478a4d_53 : Cases norm_e83476478a4d_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　公安机关交通管理部门应当建立交通警察路面巡查制，加强路面巡查执法监管，并将巡查路线和责任人员向社会公布，接受社会监督。 -/
def norm_e83476478a4d_54 : Norm := ⟨"公安机关交通管理部门", "建立交通警察路面巡查制，加强路面巡查执法监管，并将巡查路线和责任人员向社会公布，接受社会监督", .require⟩
theorem cases_e83476478a4d_54 : Cases norm_e83476478a4d_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　公安机关交通管理部门不得在法定的收费项目和标准以外收取任何费用。 -/
def norm_e83476478a4d_55 : Norm := ⟨"公安机关交通管理部门", "在法定的收费项目和标准以外收取任何费用", .forbid⟩
theorem cases_e83476478a4d_55 : Cases norm_e83476478a4d_55 .opposed .aligned := prohibition _ _

/- 原文节选　第五十七条　交通运输管理部门应当依法实施对道路运输企业、机动车维修经营企业以及机动车驾驶人培训机构的管理，按照职能划分负责公路及其交通安全设施的建设、维护和管理。 -/
def norm_e83476478a4d_57 : Norm := ⟨"交通运输管理部门", "依法实施对道路运输企业、机动车维修经营企业以及机动车驾驶人培训机构的管理，按照职能划分负责公路及其交通安全设施的建设、维护和管理", .require⟩
theorem cases_e83476478a4d_57 : Cases norm_e83476478a4d_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　教育行政部门应当将道路交通安全教育纳入安全和法制教育内容，督促各级各类学校落实道路交通安全措施。 -/
def norm_e83476478a4d_59 : Norm := ⟨"教育行政部门", "将道路交通安全教育纳入安全和法制教育内容，督促各级各类学校落实道路交通安全措施", .require⟩
theorem cases_e83476478a4d_59 : Cases norm_e83476478a4d_59 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
-/
/- 原文节选　第三条　各级人民政府及有关部门应当落实林长制，加强现代信息技术应用，实行生态护林员等管护人员网格化管理，加强巡护，强化野生动物及其栖息地保护。 -/
def norm_a98e0f40762a_3 : Norm := ⟨"各级人民政府及有关部门", "落实林长制，加强现代信息技术应用，实行生态护林员等管护人员网格化管理，加强巡护，强化野生动物及其栖息地保护", .require⟩
theorem cases_a98e0f40762a_3 : Cases norm_a98e0f40762a_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　省人民政府及有关部门应当加强保护生物多样性、保护野生动物迁徙通道、打击野生动物及其制品走私和非法贸易等重点领域的国际合作与交流。 -/
def norm_a98e0f40762a_4 : Norm := ⟨"省人民政府及有关部门", "加强保护生物多样性、保护野生动物迁徙通道、打击野生动物及其制品走私和非法贸易等重点领域的国际合作与交流", .require⟩
theorem cases_a98e0f40762a_4 : Cases norm_a98e0f40762a_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府野生动物保护主管部门应当采取多种形式组织开展经常性的野生动物保护宣传活动。 -/
def norm_a98e0f40762a_5 : Norm := ⟨"县级以上人民政府野生动物保护主管部门", "采取多种形式组织开展经常性的野生动物保护宣传活动", .require⟩
theorem cases_a98e0f40762a_5 : Cases norm_a98e0f40762a_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府野生动物保护主管部门应当定期组织野生动物资源调查，建立健全野生动物及其栖息地档案和监测机制。 -/
def norm_a98e0f40762a_7 : Norm := ⟨"县级以上人民政府野生动物保护主管部门", "定期组织野生动物资源调查，建立健全野生动物及其栖息地档案和监测机制", .require⟩
theorem cases_a98e0f40762a_7 : Cases norm_a98e0f40762a_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府野生动物保护主管部门应当采取栖息地修复、生态廊道建设、迁地保护等措施，对海南长臂猿、坡鹿等珍贵、濒危野生动物实施抢救性保护。 -/
def norm_a98e0f40762a_9 : Norm := ⟨"县级以上人民政府野生动物保护主管部门", "采取栖息地修复、生态廊道建设、迁地保护等措施，对海南长臂猿、坡鹿等珍贵、濒危野生动物实施抢救性保护", .require⟩
theorem cases_a98e0f40762a_9 : Cases norm_a98e0f40762a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当加强野生动物收容救护能力建设，将野生动物收容救护经费列入同级财政预算。 -/
def norm_a98e0f40762a_10 : Norm := ⟨"县级以上人民政府", "加强野生动物收容救护能力建设，将野生动物收容救护经费列入同级财政预算", .require⟩
theorem cases_a98e0f40762a_10 : Cases norm_a98e0f40762a_10 .aligned .opposed := obligation _ _

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
-/
/- 原文节选　第三条　各级人民政府及其主管机关必须对公民依法行使集会、游行、示威的权利给予保障。 -/
def norm_b0ec215c7918_3 : Norm := ⟨"各级人民政府及其主管机关", "对公民依法行使集会、游行、示威的权利给予保障", .require⟩
theorem cases_b0ec215c7918_3 : Cases norm_b0ec215c7918_3 .aligned .opposed := obligation _ _

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
-/
/- 原文节选　第四条　审计机关应当加强绩效审计工作，评价被审计单位财政、财务收支及其相关经济活动的经济性、效率性和效果性，促进管理绩效的提高。 -/
def norm_c1ad6430e66b_4 : Norm := ⟨"审计机关", "加强绩效审计工作，评价被审计单位财政、财务收支及其相关经济活动的经济性、效率性和效果性，促进管理绩效的提高", .require⟩
theorem cases_c1ad6430e66b_4 : Cases norm_c1ad6430e66b_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　审计机关应当加强对被审计单位财政、财务收支有关的计算机数据信息和网络信息系统进行审计监督。 -/
def norm_c1ad6430e66b_5 : Norm := ⟨"审计机关", "加强对被审计单位财政、财务收支有关的计算机数据信息和网络信息系统进行审计监督", .require⟩
theorem cases_c1ad6430e66b_5 : Cases norm_c1ad6430e66b_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当每年向本级人民代表大会常务委员会提出审计机关对预算执行和其他财政收支的审计工作报告。 -/
def norm_c1ad6430e66b_7 : Norm := ⟨"县级以上人民政府", "每年向本级人民代表大会常务委员会提出审计机关对预算执行和其他财政收支的审计工作报告", .require⟩
theorem cases_c1ad6430e66b_7 : Cases norm_c1ad6430e66b_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　被审计单位不得拒绝、拖延提供或者转移、隐匿、篡改、毁弃、谎报与财政、财务收支有关的资料和数据信息。 -/
def norm_c1ad6430e66b_20 : Norm := ⟨"被审计单位", "拒绝、拖延提供或者转移、隐匿、篡改、毁弃、谎报与财政、财务收支有关的资料和数据信息", .forbid⟩
theorem cases_c1ad6430e66b_20 : Cases norm_c1ad6430e66b_20 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　审计机关应当根据负责管理被审计人部门的建议，按照国家和本省的有关规定，有计划地进行经济责任审计，并纳入其审计工作计划组织实施。 -/
def norm_c1ad6430e66b_40 : Norm := ⟨"审计机关", "根据负责管理被审计人部门的建议，按照国家和本省的有关规定，有计划地进行经济责任审计，并纳入其审计工作计划组织实施", .require⟩
theorem cases_c1ad6430e66b_40 : Cases norm_c1ad6430e66b_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　审计机关应当建立被审计对象数据库，根据管理信息及时掌握被审计对象的情况，按照国家和本省的有关规定，适时开展审计工作。 -/
def norm_c1ad6430e66b_45 : Norm := ⟨"审计机关", "建立被审计对象数据库，根据管理信息及时掌握被审计对象的情况，按照国家和本省的有关规定，适时开展审计工作", .require⟩
theorem cases_c1ad6430e66b_45 : Cases norm_c1ad6430e66b_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府应当建立审计结果使用和落实情况的督察制度，促进审计整改工作。 -/
def norm_c1ad6430e66b_58 : Norm := ⟨"县级以上人民政府", "建立审计结果使用和落实情况的督察制度，促进审计整改工作", .require⟩
theorem cases_c1ad6430e66b_58 : Cases norm_c1ad6430e66b_58 .aligned .opposed := obligation _ _

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
-/
/- 原文节选　第五条　县级以上人民政府应当加强对本行政区域内少数民族文化保护与开发工作的领导，将少数民族文化保护与开发工作纳入国民经济和社会发展规划。 -/
def norm_a301548b3d4d_5 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内少数民族文化保护与开发工作的领导，将少数民族文化保护与开发工作纳入国民经济和社会发展规划", .require⟩
theorem cases_a301548b3d4d_5 : Cases norm_a301548b3d4d_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府文化主管部门应当会同省人民政府民族工作部门，根据省文化事业发展规划，编制全省少数民族文化保护与开发规划，报省人民政府批准后实施。 -/
def norm_a301548b3d4d_8 : Norm := ⟨"省人民政府文化主管部门", "会同省人民政府民族工作部门，根据省文化事业发展规划，编制全省少数民族文化保护与开发规划，报省人民政府批准后实施", .require⟩
theorem cases_a301548b3d4d_8 : Cases norm_a301548b3d4d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当组织文化、民族等部门对本行政区域内的少数民族文化进行普查、搜集和研究，并将征集、搜集的文化资料和实物进行系统的整理、归档，逐步建立信息查询系统。 -/
def norm_a301548b3d4d_9 : Norm := ⟨"县级以上人民政府", "组织文化、民族等部门对本行政区域内的少数民族文化进行普查、搜集和研究，并将征集、搜集的文化资料和实物进行系统的整理、归档，逐步建立信息查询系统", .require⟩
theorem cases_a301548b3d4d_9 : Cases norm_a301548b3d4d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府文化主管部门应当会同省人民政府民族工作部门建立省少数民族文化保护名录，将具有重大历史、文学、艺术、科学价值的少数民族优秀传统文化列入名录，报省人民政府批准公布。 -/
def norm_a301548b3d4d_11 : Norm := ⟨"省人民政府文化主管部门", "会同省人民政府民族工作部门建立省少数民族文化保护名录，将具有重大历史、文学、艺术、科学价值的少数民族优秀传统文化列入名录，报省人民政府批准公布", .require⟩
theorem cases_a301548b3d4d_11 : Cases norm_a301548b3d4d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当及时组织抢救濒临消失的少数民族传统文化。 -/
def norm_a301548b3d4d_13 : Norm := ⟨"县级以上人民政府", "及时组织抢救濒临消失的少数民族传统文化", .require⟩
theorem cases_a301548b3d4d_13 : Cases norm_a301548b3d4d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当鼓励和支持公民、法人和其他组织将具有重大保护价值的历史、文学、艺术、科学等少数民族非物质文化遗产申报国家、省、市县级非物质文化遗产代表性项目名录和联合国教科文组织人类非物质文化遗产代表作名录。 -/
def norm_a301548b3d4d_15 : Norm := ⟨"县级以上人民政府", "鼓励和支持公民、法人和其他组织将具有重大保护价值的历史、文学、艺术、科学等少数民族非物质文化遗产申报国家、省、市县级非物质文化遗产代表性项目名录和联合国教科文组织人类非物质文化遗产代表作名录", .require⟩
theorem cases_a301548b3d4d_15 : Cases norm_a301548b3d4d_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府文化主管部门应当会同同级民族工作部门有计划地组织开展优秀少数民族文化的展演及其他活动，挖掘、整理和开发有本地特色的、健康的民俗活动表演项目，增强其艺术性和观赏性。 -/
def norm_a301548b3d4d_23 : Norm := ⟨"县级以上人民政府文化主管部门", "会同同级民族工作部门有计划地组织开展优秀少数民族文化的展演及其他活动，挖掘、整理和开发有本地特色的、健康的民俗活动表演项目，增强其艺术性和观赏性", .require⟩
theorem cases_a301548b3d4d_23 : Cases norm_a301548b3d4d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当鼓励以弘扬少数民族优秀文化为目的的各类创作活动，有重点地做好少数民族文献、典籍、音乐、舞蹈等的记录、翻译、校订、出版、研究和开发利用等工作。 -/
def norm_a301548b3d4d_24 : Norm := ⟨"县级以上人民政府", "鼓励以弘扬少数民族优秀文化为目的的各类创作活动，有重点地做好少数民族文献、典籍、音乐、舞蹈等的记录、翻译、校订、出版、研究和开发利用等工作", .require⟩
theorem cases_a301548b3d4d_24 : Cases norm_a301548b3d4d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当重视保护和发展少数民族传统医药，推广和利用少数民族特色疗法，加大对少数民族传统医药的科研投入，开发有重要临床治疗意义的医药产品，促进少数民族传统医药的产业化发展。 -/
def norm_a301548b3d4d_26 : Norm := ⟨"县级以上人民政府", "重视保护和发展少数民族传统医药，推广和利用少数民族特色疗法，加大对少数民族传统医药的科研投入，开发有重要临床治疗意义的医药产品，促进少数民族传统医药的产业化发展", .require⟩
theorem cases_a301548b3d4d_26 : Cases norm_a301548b3d4d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当鼓励企业、院校、科研机构及公民从事少数民族文化项目的研发、生产、销售、传播等活动，依照国家和本省有关规定，在税费、金融、供地等方面给予政策支持。 -/
def norm_a301548b3d4d_27 : Norm := ⟨"县级以上人民政府", "鼓励企业、院校、科研机构及公民从事少数民族文化项目的研发、生产、销售、传播等活动，依照国家和本省有关规定，在税费、金融、供地等方面给予政策支持", .require⟩
theorem cases_a301548b3d4d_27 : Cases norm_a301548b3d4d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当鼓励公民和其他组织兴办少数民族文化博物馆、展示馆、传习所等场所，开展保护和传承活动。 -/
def norm_a301548b3d4d_28 : Norm := ⟨"县级以上人民政府", "鼓励公民和其他组织兴办少数民族文化博物馆、展示馆、传习所等场所，开展保护和传承活动", .require⟩
theorem cases_a301548b3d4d_28 : Cases norm_a301548b3d4d_28 .aligned .opposed := obligation _ _

end LocalLaw.Duty

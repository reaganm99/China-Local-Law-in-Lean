import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
-/
/- 原文节选　第六条　县级以上人民政府应当加强对河道管理与保护的领导，按照河湖长制有关要求，建立健全部门联动综合治理保护长效机制，统筹推进水资源保护、水污染防治、水环境治理、水生态修复，维护河道健康和公共安全，提升河道综合功能。 -/
def norm_01dab53e3469_6 : Norm := ⟨"县级以上人民政府", "加强对河道管理与保护的领导，按照河湖长制有关要求，建立健全部门联动综合治理保护长效机制，统筹推进水资源保护、水污染防治、水环境治理、水生态修复，维护河道健康和公共安全，提升河道综合功能", .require⟩
theorem cases_01dab53e3469_6 : Cases norm_01dab53e3469_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当将河道管理与保护纳入国民经济和社会发展规划，所需经费列入同级年度财政预算。 -/
def norm_01dab53e3469_7 : Norm := ⟨"县级以上人民政府", "将河道管理与保护纳入国民经济和社会发展规划，所需经费列入同级年度财政预算", .require⟩
theorem cases_01dab53e3469_7 : Cases norm_01dab53e3469_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及县级以上人民政府水行政主管部门应当加强河道管理与保护的宣传教育，普及河道管理与保护的相关知识，引导公众自觉遵守河道管理的法律法规。 -/
def norm_01dab53e3469_8 : Norm := ⟨"各级人民政府及县级以上人民政府水行政主管部门", "加强河道管理与保护的宣传教育，普及河道管理与保护的相关知识，引导公众自觉遵守河道管理的法律法规", .require⟩
theorem cases_01dab53e3469_8 : Cases norm_01dab53e3469_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当划定本行政区域内河道的管理范围。 -/
def norm_01dab53e3469_10 : Norm := ⟨"县级以上人民政府", "划定本行政区域内河道的管理范围", .require⟩
theorem cases_01dab53e3469_10 : Cases norm_01dab53e3469_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强对河道采砂管理工作的领导，建立河道采砂管理工作协调机制，加强监管，调节砂石供应，协调处理河道采砂管理中的重大问题。 -/
def norm_01dab53e3469_32 : Norm := ⟨"县级以上人民政府", "加强对河道采砂管理工作的领导，建立河道采砂管理工作协调机制，加强监管，调节砂石供应，协调处理河道采砂管理中的重大问题", .require⟩
theorem cases_01dab53e3469_32 : Cases norm_01dab53e3469_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府水行政主管部门应当坚持保护生态、有序开采、确保安全、兼顾景观的原则编制采砂规划，报上一级人民政府水行政主管部门审查同意后，由本级人民政府批准后实施。 -/
def norm_01dab53e3469_33 : Norm := ⟨"县级以上人民政府水行政主管部门", "坚持保护生态、有序开采、确保安全、兼顾景观的原则编制采砂规划，报上一级人民政府水行政主管部门审查同意后，由本级人民政府批准后实施", .require⟩
theorem cases_01dab53e3469_33 : Cases norm_01dab53e3469_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府水行政主管部门应当按照管理权限，依据河道采砂规划编制年度采砂计划，报同级人民政府批准后实施。 -/
def norm_01dab53e3469_36 : Norm := ⟨"县级以上人民政府水行政主管部门", "按照管理权限，依据河道采砂规划编制年度采砂计划，报同级人民政府批准后实施", .require⟩
theorem cases_01dab53e3469_36 : Cases norm_01dab53e3469_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府有关部门应当按照各自职责，加强对河道采砂及相关活动的监督管理。 -/
def norm_01dab53e3469_45 : Norm := ⟨"县级以上人民政府有关部门", "按照各自职责，加强对河道采砂及相关活动的监督管理", .require⟩
theorem cases_01dab53e3469_45 : Cases norm_01dab53e3469_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府水行政主管部门应当建立河道采砂现场监管制度，强化现场巡查、检查，对危及河势、岸线稳定、生态环境以及破坏水工程设施的采砂行为，及时责令停止。 -/
def norm_01dab53e3469_47 : Norm := ⟨"县级以上人民政府水行政主管部门", "建立河道采砂现场监管制度，强化现场巡查、检查，对危及河势、岸线稳定、生态环境以及破坏水工程设施的采砂行为，及时责令停止", .require⟩
theorem cases_01dab53e3469_47 : Cases norm_01dab53e3469_47 .aligned .opposed := obligation _ _

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
-/
/- 原文节选　第四条　县级以上人民政府应当将法律援助纳入国民经济和社会发展规划，纳入基本公共服务体系和民生工程。 -/
def norm_b04da6b8ebff_4 : Norm := ⟨"县级以上人民政府", "将法律援助纳入国民经济和社会发展规划，纳入基本公共服务体系和民生工程", .require⟩
theorem cases_b04da6b8ebff_4 : Cases norm_b04da6b8ebff_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　法律服务机构和法律援助人员应当依法履行法律援助义务，为受援人提供符合业务标准的法律服务。 -/
def norm_b04da6b8ebff_7 : Norm := ⟨"法律服务机构和法律援助人员", "依法履行法律援助义务，为受援人提供符合业务标准的法律服务", .require⟩
theorem cases_b04da6b8ebff_7 : Cases norm_b04da6b8ebff_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府司法行政部门以及相关部门应当组织开展法律援助宣传。 -/
def norm_b04da6b8ebff_10 : Norm := ⟨"县级以上人民政府司法行政部门以及相关部门", "组织开展法律援助宣传", .require⟩
theorem cases_b04da6b8ebff_10 : Cases norm_b04da6b8ebff_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　法律援助机构应当根据本机构、律师事务所、基层法律服务所、其他社会组织的人员数量、资质、专业特长、承办法律援助案件的情况、受援人意愿等因素合理指派或者安排承办机构、人员。 -/
def norm_b04da6b8ebff_33 : Norm := ⟨"法律援助机构", "根据本机构、律师事务所、基层法律服务所、其他社会组织的人员数量、资质、专业特长、承办法律援助案件的情况、受援人意愿等因素合理指派或者安排承办机构、人员", .require⟩
theorem cases_b04da6b8ebff_33 : Cases norm_b04da6b8ebff_33 .aligned .opposed := obligation _ _

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
-/
/- 原文节选　第五条　县级以上人民政府应当加强对测绘地理信息工作的领导，鼓励测绘地理信息科学技术的创新和进步，支持地理信息产业发展，推进测绘地理信息资源共享，促进测绘地理信息成果应用，推动军地统筹、军民融合。 -/
def norm_6d08c8f9923f_5 : Norm := ⟨"县级以上人民政府", "加强对测绘地理信息工作的领导，鼓励测绘地理信息科学技术的创新和进步，支持地理信息产业发展，推进测绘地理信息资源共享，促进测绘地理信息成果应用，推动军地统筹、军民融合", .require⟩
theorem cases_6d08c8f9923f_5 : Cases norm_6d08c8f9923f_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府及其测绘地理信息主管部门和其他有关部门应当加强对国家版图意识的宣传教育，增强公民的国家版图意识，促进公民自觉维护国家安全、主权和利益。 -/
def norm_6d08c8f9923f_6 : Norm := ⟨"各级人民政府及其测绘地理信息主管部门和其他有关部门", "加强对国家版图意识的宣传教育，增强公民的国家版图意识，促进公民自觉维护国家安全、主权和利益", .require⟩
theorem cases_6d08c8f9923f_6 : Cases norm_6d08c8f9923f_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当将基础测绘纳入本级国民经济和社会发展年度计划，将基础测绘工作所需经费列入本级政府预算。 -/
def norm_6d08c8f9923f_8 : Norm := ⟨"县级以上人民政府", "将基础测绘纳入本级国民经济和社会发展年度计划，将基础测绘工作所需经费列入本级政府预算", .require⟩
theorem cases_6d08c8f9923f_8 : Cases norm_6d08c8f9923f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当建立地理国情监测协作与信息交换共享机制，并将地理国情监测纳入本行政区域国民经济和社会发展年度计划。 -/
def norm_6d08c8f9923f_10 : Norm := ⟨"县级以上人民政府", "建立地理国情监测协作与信息交换共享机制，并将地理国情监测纳入本行政区域国民经济和社会发展年度计划", .require⟩
theorem cases_6d08c8f9923f_10 : Cases norm_6d08c8f9923f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当发挥地理国情监测成果在政府决策、经济社会发展、社会公众服务和生态文明建设中的作用。 -/
def norm_6d08c8f9923f_11 : Norm := ⟨"县级以上人民政府", "发挥地理国情监测成果在政府决策、经济社会发展、社会公众服务和生态文明建设中的作用", .require⟩
theorem cases_6d08c8f9923f_11 : Cases norm_6d08c8f9923f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当加强地下空间地理信息的监测及相关基础设施建设，加强地下空间地理信息的采集和更新，提高地下空间地理信息资源的共享水平。 -/
def norm_6d08c8f9923f_13 : Norm := ⟨"县级以上人民政府", "加强地下空间地理信息的监测及相关基础设施建设，加强地下空间地理信息的采集和更新，提高地下空间地理信息资源的共享水平", .require⟩
theorem cases_6d08c8f9923f_13 : Cases norm_6d08c8f9923f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府测绘地理信息主管部门应当依法提供基础测绘成果。 -/
def norm_6d08c8f9923f_15 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "依法提供基础测绘成果", .require⟩
theorem cases_6d08c8f9923f_15 : Cases norm_6d08c8f9923f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府测绘地理信息主管部门应当做好应急测绘保障工作，建立应急测绘保障机制，制定应急测绘保障预案。 -/
def norm_6d08c8f9923f_16 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "做好应急测绘保障工作，建立应急测绘保障机制，制定应急测绘保障预案", .require⟩
theorem cases_6d08c8f9923f_16 : Cases norm_6d08c8f9923f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府测绘地理信息主管部门应当推动军地测绘地理信息融合发展，加强边境地区测绘地理信息交流与合作，共建智慧边防，推进军队测绘地理信息技术及成果的社会化应用。 -/
def norm_6d08c8f9923f_18 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "推动军地测绘地理信息融合发展，加强边境地区测绘地理信息交流与合作，共建智慧边防，推进军队测绘地理信息技术及成果的社会化应用", .require⟩
theorem cases_6d08c8f9923f_18 : Cases norm_6d08c8f9923f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府测绘地理信息主管部门应当按照国家和省有关规定，加强对本行政区域内注册测绘师执业机构和注册测绘师执业行为的监督管理。 -/
def norm_6d08c8f9923f_22 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "按照国家和省有关规定，加强对本行政区域内注册测绘师执业机构和注册测绘师执业行为的监督管理", .require⟩
theorem cases_6d08c8f9923f_22 : Cases norm_6d08c8f9923f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府测绘地理信息主管部门应当加强对测绘地理信息成果的管理，依法实行测绘地理信息成果汇交制度。 -/
def norm_6d08c8f9923f_26 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "加强对测绘地理信息成果的管理，依法实行测绘地理信息成果汇交制度", .require⟩
theorem cases_6d08c8f9923f_26 : Cases norm_6d08c8f9923f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　测绘地理信息成果保管单位应当建立测绘地理信息成果资料保管制度，配备必要的设施，对基础测绘地理信息成果资料实行异地备份存放，确保测绘地理信息成果的完整和安全，并按照国家和省有关规定向社会公开和提供利用服务。 -/
def norm_6d08c8f9923f_28 : Norm := ⟨"测绘地理信息成果保管单位", "建立测绘地理信息成果资料保管制度，配备必要的设施，对基础测绘地理信息成果资料实行异地备份存放，确保测绘地理信息成果的完整和安全，并按照国家和省有关规定向社会公开和提供利用服务", .require⟩
theorem cases_6d08c8f9923f_28 : Cases norm_6d08c8f9923f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　测绘单位应当对完成的测绘地理信息成果质量负责。 -/
def norm_6d08c8f9923f_29 : Norm := ⟨"测绘单位", "对完成的测绘地理信息成果质量负责", .require⟩
theorem cases_6d08c8f9923f_29 : Cases norm_6d08c8f9923f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府测绘地理信息主管部门应当会同其他有关部门加强对互联网地图的监督管理。 -/
def norm_6d08c8f9923f_32 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "会同其他有关部门加强对互联网地图的监督管理", .require⟩
theorem cases_6d08c8f9923f_32 : Cases norm_6d08c8f9923f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省人民政府测绘地理信息主管部门应当编制全省测绘地理信息基础设施发展规划，报省人民政府批准后实施。 -/
def norm_6d08c8f9923f_33 : Norm := ⟨"省人民政府测绘地理信息主管部门", "编制全省测绘地理信息基础设施发展规划，报省人民政府批准后实施", .require⟩
theorem cases_6d08c8f9923f_33 : Cases norm_6d08c8f9923f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府测绘地理信息主管部门应当会同本级人民政府其他有关部门，按照统筹建设、资源共享的原则，建设全省统一的卫星导航定位基准服务系统，加强北斗卫星导航定位系统配套建设，提供导航定位基准信息公共服务。 -/
def norm_6d08c8f9923f_34 : Norm := ⟨"省人民政府测绘地理信息主管部门", "会同本级人民政府其他有关部门，按照统筹建设、资源共享的原则，建设全省统一的卫星导航定位基准服务系统，加强北斗卫星导航定位系统配套建设，提供导航定位基准信息公共服务", .require⟩
theorem cases_6d08c8f9923f_34 : Cases norm_6d08c8f9923f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　任何单位和个人不得损毁、破坏测绘地理信息基础设施，或者从事危害测绘地理信息基础设施安全和使用效能的活动。 -/
def norm_6d08c8f9923f_37 : Norm := ⟨"任何单位和个人", "损毁、破坏测绘地理信息基础设施，或者从事危害测绘地理信息基础设施安全和使用效能的活动", .forbid⟩
theorem cases_6d08c8f9923f_37 : Cases norm_6d08c8f9923f_37 .opposed .aligned := prohibition _ _

/- 原文节选　第三十八条　测绘单位应当在测绘地理信息项目实施前，向项目所在地县级以上人民政府测绘地理信息主管部门进行备案。 -/
def norm_6d08c8f9923f_38 : Norm := ⟨"测绘单位", "在测绘地理信息项目实施前，向项目所在地县级以上人民政府测绘地理信息主管部门进行备案", .require⟩
theorem cases_6d08c8f9923f_38 : Cases norm_6d08c8f9923f_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府测绘地理信息主管部门应当加强对外国的组织或者个人在本行政区域内从事测绘地理信息活动的监督管理。 -/
def norm_6d08c8f9923f_41 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "加强对外国的组织或者个人在本行政区域内从事测绘地理信息活动的监督管理", .require⟩
theorem cases_6d08c8f9923f_41 : Cases norm_6d08c8f9923f_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府测绘地理信息主管部门应当会同其他有关部门加强对测绘单位的信用管理，依法公示其信用信息，对测绘单位实行守信激励和失信联合惩戒制度。 -/
def norm_6d08c8f9923f_42 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "会同其他有关部门加强对测绘单位的信用管理，依法公示其信用信息，对测绘单位实行守信激励和失信联合惩戒制度", .require⟩
theorem cases_6d08c8f9923f_42 : Cases norm_6d08c8f9923f_42 .aligned .opposed := obligation _ _

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
-/
/- 原文节选　第五条　本省各级国家机关应当根据各自职责采取措施，依法保护消费者合法权益不受侵害。 -/
def norm_e9cd50e8c94a_5 : Norm := ⟨"本省各级国家机关", "根据各自职责采取措施，依法保护消费者合法权益不受侵害", .require⟩
theorem cases_e9cd50e8c94a_5 : Cases norm_e9cd50e8c94a_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　消费者协会应当依法履行职责，发挥维护消费者合法权益的作用。 -/
def norm_e9cd50e8c94a_6 : Norm := ⟨"消费者协会", "依法履行职责，发挥维护消费者合法权益的作用", .require⟩
theorem cases_e9cd50e8c94a_6 : Cases norm_e9cd50e8c94a_6 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　金融机构应当按照相关监管规定以有利于消费者接收、理解的方式，披露与消费者权益保护相关的经营信息、金融产品和服务信息以及其他信息。 -/
def norm_e9cd50e8c94a_45 : Norm := ⟨"金融机构", "按照相关监管规定以有利于消费者接收、理解的方式，披露与消费者权益保护相关的经营信息、金融产品和服务信息以及其他信息", .require⟩
theorem cases_e9cd50e8c94a_45 : Cases norm_e9cd50e8c94a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当加强对消费者合法权益保护工作的领导，研究、解决消费者合法权益保护工作中的重大问题，组织、协调、督促行政部门做好消费者合法权益保护工作，建立消费争议解决机制，为消费者协会依法履行职责给予人员、经费等必要保障。 -/
def norm_e9cd50e8c94a_46 : Norm := ⟨"县级以上人民政府", "加强对消费者合法权益保护工作的领导，研究、解决消费者合法权益保护工作中的重大问题，组织、协调、督促行政部门做好消费者合法权益保护工作，建立消费争议解决机制，为消费者协会依法履行职责给予人员、经费等必要保障", .require⟩
theorem cases_e9cd50e8c94a_46 : Cases norm_e9cd50e8c94a_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府市场监督管理部门应当组织建立以政府为主导，行政部门和消费者协会以及其他消费者组织参加的消费者权益保护工作联席会议制度，加强“12315”消费投诉、举报受理机制和举报奖励机制建设。 -/
def norm_e9cd50e8c94a_47 : Norm := ⟨"县级以上人民政府市场监督管理部门", "组织建立以政府为主导，行政部门和消费者协会以及其他消费者组织参加的消费者权益保护工作联席会议制度，加强“12315”消费投诉、举报受理机制和举报奖励机制建设", .require⟩
theorem cases_e9cd50e8c94a_47 : Cases norm_e9cd50e8c94a_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　行政部门应当依法组织对经营者提供的商品或者服务进行抽查检验。 -/
def norm_e9cd50e8c94a_48 : Norm := ⟨"行政部门", "依法组织对经营者提供的商品或者服务进行抽查检验", .require⟩
theorem cases_e9cd50e8c94a_48 : Cases norm_e9cd50e8c94a_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　消费者协会及其工作人员应当秉持公平、公正、客观的原则依法处理消费纠纷，听取消费者的意见和建议，接受社会监督。 -/
def norm_e9cd50e8c94a_53 : Norm := ⟨"消费者协会及其工作人员", "秉持公平、公正、客观的原则依法处理消费纠纷，听取消费者的意见和建议，接受社会监督", .require⟩
theorem cases_e9cd50e8c94a_53 : Cases norm_e9cd50e8c94a_53 .aligned .opposed := obligation _ _

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
-/
/- 原文节选　第十七条　公民应当遵守消防法律法规，学习消防常识以及逃生技能，安全用火、用电、用气，增强自防、自救和互救能力。 -/
def norm_25a3e998ed82_17 : Norm := ⟨"公民", "遵守消防法律法规，学习消防常识以及逃生技能，安全用火、用电、用气，增强自防、自救和互救能力", .require⟩
theorem cases_25a3e998ed82_17 : Cases norm_25a3e998ed82_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　灭火器维修单位应当按照国家标准、行业标准开展维修活动。 -/
def norm_25a3e998ed82_26 : Norm := ⟨"灭火器维修单位", "按照国家标准、行业标准开展维修活动", .require⟩
theorem cases_25a3e998ed82_26 : Cases norm_25a3e998ed82_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当加强对农村消防工作的领导，将农村消防工作经费纳入政府消防工作目标责任书，建立和完善农村消防工作经费保障机制，采取有效措施加强农村公共消防设施建设，建立健全农村消防组织，督促落实消防安全责任制。 -/
def norm_25a3e998ed82_32 : Norm := ⟨"各级人民政府", "加强对农村消防工作的领导，将农村消防工作经费纳入政府消防工作目标责任书，建立和完善农村消防工作经费保障机制，采取有效措施加强农村公共消防设施建设，建立健全农村消防组织，督促落实消防安全责任制", .require⟩
theorem cases_25a3e998ed82_32 : Cases norm_25a3e998ed82_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当按照国家规定建立公安消防队或者专职消防队，并按照城市消防站建设标准配备消防装备器材，承担火灾扑救工作。 -/
def norm_25a3e998ed82_36 : Norm := ⟨"县级以上人民政府", "按照国家规定建立公安消防队或者专职消防队，并按照城市消防站建设标准配备消防装备器材，承担火灾扑救工作", .require⟩
theorem cases_25a3e998ed82_36 : Cases norm_25a3e998ed82_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当依托公安消防队、政府专职消防队建立综合性应急救援队，加强灭火和应急救援训练设施建设，按照国家有关标准配备应急救援器材、装备，承担重大灾害事故和其他以抢救人员生命为主的应急救援工作。 -/
def norm_25a3e998ed82_38 : Norm := ⟨"县级以上人民政府", "依托公安消防队、政府专职消防队建立综合性应急救援队，加强灭火和应急救援训练设施建设，按照国家有关标准配备应急救援器材、装备，承担重大灾害事故和其他以抢救人员生命为主的应急救援工作", .require⟩
theorem cases_25a3e998ed82_38 : Cases norm_25a3e998ed82_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　专职消防队所在单位应当为消防队员办理基本养老、医疗、工伤、失业、生育等社会保险和购买人身意外伤亡商业保险。 -/
def norm_25a3e998ed82_41 : Norm := ⟨"专职消防队所在单位", "为消防队员办理基本养老、医疗、工伤、失业、生育等社会保险和购买人身意外伤亡商业保险", .require⟩
theorem cases_25a3e998ed82_41 : Cases norm_25a3e998ed82_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当组织公安、消防、供水、供电、供气、通信、医疗救护、交通运输、环境保护等相关部门和单位，针对本行政区域内的火灾预防特点制定应急预案，建立并完善应急反应和处置机制。 -/
def norm_25a3e998ed82_42 : Norm := ⟨"县级以上人民政府", "组织公安、消防、供水、供电、供气、通信、医疗救护、交通运输、环境保护等相关部门和单位，针对本行政区域内的火灾预防特点制定应急预案，建立并完善应急反应和处置机制", .require⟩
theorem cases_25a3e998ed82_42 : Cases norm_25a3e998ed82_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　公安机关消防机构应当对机关、团体、企业、事业等单位遵守消防法律法规的情况依法进行监督检查。 -/
def norm_25a3e998ed82_50 : Norm := ⟨"公安机关消防机构", "对机关、团体、企业、事业等单位遵守消防法律法规的情况依法进行监督检查", .require⟩
theorem cases_25a3e998ed82_50 : Cases norm_25a3e998ed82_50 .aligned .opposed := obligation _ _

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
-/
/- 原文节选　第四条　各级人民政府应当将清真食品网点建设纳入城乡建设总体规划，加强对清真食品的管理，保护具有悠久历史和较高知名度的老字号清真食品生产、经营企业和清真食品知名品牌。 -/
def norm_218f4dce1bfa_4 : Norm := ⟨"各级人民政府", "将清真食品网点建设纳入城乡建设总体规划，加强对清真食品的管理，保护具有悠久历史和较高知名度的老字号清真食品生产、经营企业和清真食品知名品牌", .require⟩
theorem cases_218f4dce1bfa_4 : Cases norm_218f4dce1bfa_4 .aligned .opposed := obligation _ _

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
-/
/- 原文节选　第三条　各级人民政府应当把渔业生产纳入国民经济发展规划，加强水域的统一规划和综合利用，保护渔业资源和渔业生态环境，推广先进技术，提高渔业科学技术水平，促进产业化经营，提高生产效率和产品质量。 -/
def norm_cd30c5ab4628_3 : Norm := ⟨"各级人民政府", "把渔业生产纳入国民经济发展规划，加强水域的统一规划和综合利用，保护渔业资源和渔业生态环境，推广先进技术，提高渔业科学技术水平，促进产业化经营，提高生产效率和产品质量", .require⟩
theorem cases_cd30c5ab4628_3 : Cases norm_cd30c5ab4628_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府渔业行政主管部门应当结合本地区水域利用总体规划和环境资源状况、水域养殖容量等，依法编制水域、滩涂养殖发展规划，报同级人民政府批准后公布实施。 -/
def norm_cd30c5ab4628_6 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "结合本地区水域利用总体规划和环境资源状况、水域养殖容量等，依法编制水域、滩涂养殖发展规划，报同级人民政府批准后公布实施", .require⟩
theorem cases_cd30c5ab4628_6 : Cases norm_cd30c5ab4628_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府渔业行政主管部门应当对其管理的水域统一规划，采取措施，增殖与保护渔业资源。 -/
def norm_cd30c5ab4628_21 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "对其管理的水域统一规划，采取措施，增殖与保护渔业资源", .require⟩
theorem cases_cd30c5ab4628_21 : Cases norm_cd30c5ab4628_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府渔业行政主管部门应当确定禁渔区和禁渔期。 -/
def norm_cd30c5ab4628_22 : Norm := ⟨"省人民政府渔业行政主管部门", "确定禁渔区和禁渔期", .require⟩
theorem cases_cd30c5ab4628_22 : Cases norm_cd30c5ab4628_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府渔业行政主管部门应当定期对渔业水域生态环境进行监测。 -/
def norm_cd30c5ab4628_32 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "定期对渔业水域生态环境进行监测", .require⟩
theorem cases_cd30c5ab4628_32 : Cases norm_cd30c5ab4628_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府及其渔业行政主管部门应当加强对水产种质资源和珍稀、濒危水生野生动物资源的保护和管理。 -/
def norm_cd30c5ab4628_37 : Norm := ⟨"县级以上人民政府及其渔业行政主管部门", "加强对水产种质资源和珍稀、濒危水生野生动物资源的保护和管理", .require⟩
theorem cases_cd30c5ab4628_37 : Cases norm_cd30c5ab4628_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府渔业行政主管部门及其所属的渔政渔港监督管理机构应当按照规定配备渔政检查人员。 -/
def norm_cd30c5ab4628_40 : Norm := ⟨"县级以上人民政府渔业行政主管部门及其所属的渔政渔港监督管理机构", "按照规定配备渔政检查人员", .require⟩
theorem cases_cd30c5ab4628_40 : Cases norm_cd30c5ab4628_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当建立重大渔业事故应急处理体系，制定应急处理预案，减少渔业损失。 -/
def norm_cd30c5ab4628_43 : Norm := ⟨"县级以上人民政府", "建立重大渔业事故应急处理体系，制定应急处理预案，减少渔业损失", .require⟩
theorem cases_cd30c5ab4628_43 : Cases norm_cd30c5ab4628_43 .aligned .opposed := obligation _ _

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
-/
/- 原文节选　第六条　县级以上人民政府及其有关部门应当支持和鼓励湿地保护科学技术研究和开发应用，加强湿地保护专业技术人才培养，开展湿地保护的国内外交流合作。 -/
def norm_09d8848d4898_6 : Norm := ⟨"县级以上人民政府及其有关部门", "支持和鼓励湿地保护科学技术研究和开发应用，加强湿地保护专业技术人才培养，开展湿地保护的国内外交流合作", .require⟩
theorem cases_09d8848d4898_6 : Cases norm_09d8848d4898_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府和有关部门应当加强湿地保护宣传教育，增强全社会湿地保护意识，鼓励基层群众性自治组织、社会组织、志愿者开展湿地保护法律法规和湿地保护知识宣传活动。 -/
def norm_09d8848d4898_7 : Norm := ⟨"各级人民政府和有关部门", "加强湿地保护宣传教育，增强全社会湿地保护意识，鼓励基层群众性自治组织、社会组织、志愿者开展湿地保护法律法规和湿地保护知识宣传活动", .require⟩
theorem cases_09d8848d4898_7 : Cases norm_09d8848d4898_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府自然资源主管部门应当会同同级林业草原等有关部门，按照国家相关要求组织开展湿地资源调查评价工作，执行统一的信息发布和共享机制。 -/
def norm_09d8848d4898_10 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同同级林业草原等有关部门，按照国家相关要求组织开展湿地资源调查评价工作，执行统一的信息发布和共享机制", .require⟩
theorem cases_09d8848d4898_10 : Cases norm_09d8848d4898_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府林业草原主管部门应当在重要湿地周边设立保护标志，标明湿地类型、保护级别和保护范围。 -/
def norm_09d8848d4898_13 : Norm := ⟨"省人民政府林业草原主管部门", "在重要湿地周边设立保护标志，标明湿地类型、保护级别和保护范围", .require⟩
theorem cases_09d8848d4898_13 : Cases norm_09d8848d4898_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府林业草原主管部门应当建立湿地保护专家库，为湿地保护规划和名录编制、制定相关标准以及实施生态保护修复等提供技术咨询及评估论证等服务。 -/
def norm_09d8848d4898_15 : Norm := ⟨"省人民政府林业草原主管部门", "建立湿地保护专家库，为湿地保护规划和名录编制、制定相关标准以及实施生态保护修复等提供技术咨询及评估论证等服务", .require⟩
theorem cases_09d8848d4898_15 : Cases norm_09d8848d4898_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府林业草原主管部门应当按照监测技术规范开展省级重要湿地动态监测，对省级重要湿地生态状况进行评估，并按照规定发布预警信息。 -/
def norm_09d8848d4898_17 : Norm := ⟨"省人民政府林业草原主管部门", "按照监测技术规范开展省级重要湿地动态监测，对省级重要湿地生态状况进行评估，并按照规定发布预警信息", .require⟩
theorem cases_09d8848d4898_17 : Cases norm_09d8848d4898_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当按照湿地保护规划，因地制宜采取水体治理、土地整治、植被恢复、野生动物栖息地恢复、湿地入侵生物防控等措施，增强湿地生态功能和碳汇功能。 -/
def norm_09d8848d4898_20 : Norm := ⟨"县级以上人民政府", "按照湿地保护规划，因地制宜采取水体治理、土地整治、植被恢复、野生动物栖息地恢复、湿地入侵生物防控等措施，增强湿地生态功能和碳汇功能", .require⟩
theorem cases_09d8848d4898_20 : Cases norm_09d8848d4898_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当按照国家有关规定，加强对八公顷以下小微湿地的保护和管理，组织开展相关研究和技术指导，结合城市更新、乡村振兴，因地制宜采取合理措施，发挥其生态功能。 -/
def norm_09d8848d4898_23 : Norm := ⟨"各级人民政府", "按照国家有关规定，加强对八公顷以下小微湿地的保护和管理，组织开展相关研究和技术指导，结合城市更新、乡村振兴，因地制宜采取合理措施，发挥其生态功能", .require⟩
theorem cases_09d8848d4898_23 : Cases norm_09d8848d4898_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当加强城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能。 -/
def norm_09d8848d4898_24 : Norm := ⟨"各级人民政府", "加强城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能", .require⟩
theorem cases_09d8848d4898_24 : Cases norm_09d8848d4898_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　松嫩平原重要湿地所在地县级以上人民政府应当统筹开展水污染防治、生态保护修复工作，加强丹顶鹤、白鹤、东方白鹳等珍稀水鸟栖息地的保护。 -/
def norm_09d8848d4898_26 : Norm := ⟨"松嫩平原重要湿地所在地县级以上人民政府", "统筹开展水污染防治、生态保护修复工作，加强丹顶鹤、白鹤、东方白鹳等珍稀水鸟栖息地的保护", .require⟩
theorem cases_09d8848d4898_26 : Cases norm_09d8848d4898_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府及水行政主管部门应当加强对河流、湖泊范围内湿地的管理和保护，因地制宜采取水系连通、清淤疏浚、水源涵养与水土保持等治理修复措施，严格控制河流源头和蓄滞洪区、水土流失严重区等区域的湿地开发利用活动，减轻对湿地及其生物多样性的不利影响。 -/
def norm_09d8848d4898_27 : Norm := ⟨"各级人民政府及水行政主管部门", "加强对河流、湖泊范围内湿地的管理和保护，因地制宜采取水系连通、清淤疏浚、水源涵养与水土保持等治理修复措施，严格控制河流源头和蓄滞洪区、水土流失严重区等区域的湿地开发利用活动，减轻对湿地及其生物多样性的不利影响", .require⟩
theorem cases_09d8848d4898_27 : Cases norm_09d8848d4898_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府及有关部门应当加强湿地污染防治，减缓人为因素和自然因素导致的湿地退化，维护湿地生态功能稳定及生物多样性。 -/
def norm_09d8848d4898_29 : Norm := ⟨"各级人民政府及有关部门", "加强湿地污染防治，减缓人为因素和自然因素导致的湿地退化，维护湿地生态功能稳定及生物多样性", .require⟩
theorem cases_09d8848d4898_29 : Cases norm_09d8848d4898_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府应当按照事权划分原则加大对重要湿地保护的财政投入，加大对重要湿地所在地区的财政转移支付力度。 -/
def norm_09d8848d4898_32 : Norm := ⟨"省人民政府", "按照事权划分原则加大对重要湿地保护的财政投入，加大对重要湿地所在地区的财政转移支付力度", .require⟩
theorem cases_09d8848d4898_32 : Cases norm_09d8848d4898_32 .aligned .opposed := obligation _ _

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
-/
/- 原文节选　第七条　县级以上人民政府应当组织燃气管理等有关部门编制本地区燃气发展规划，并纳入城市总体规划。 -/
def norm_9211ee88d043_7 : Norm := ⟨"县级以上人民政府", "组织燃气管理等有关部门编制本地区燃气发展规划，并纳入城市总体规划", .require⟩
theorem cases_9211ee88d043_7 : Cases norm_9211ee88d043_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　燃气经营企业不得强令操作人员和安装维修人员违章操作。 -/
def norm_9211ee88d043_18 : Norm := ⟨"燃气经营企业", "强令操作人员和安装维修人员违章操作", .forbid⟩
theorem cases_9211ee88d043_18 : Cases norm_9211ee88d043_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　燃气经营企业应当在燃气设施安全保护范围内，设置醒目的安全警示标志。 -/
def norm_9211ee88d043_20 : Norm := ⟨"燃气经营企业", "在燃气设施安全保护范围内，设置醒目的安全警示标志", .require⟩
theorem cases_9211ee88d043_20 : Cases norm_9211ee88d043_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　燃气经营企业应当按照有关规定对燃气设施（含用户室内燃气管道、阀门以及计量器具）进行维修，对达到使用年限的燃气设施进行更换，维修、更换的费用由燃气经营企业承担。 -/
def norm_9211ee88d043_25 : Norm := ⟨"燃气经营企业", "按照有关规定对燃气设施（含用户室内燃气管道、阀门以及计量器具）进行维修，对达到使用年限的燃气设施进行更换，维修、更换的费用由燃气经营企业承担", .require⟩
theorem cases_9211ee88d043_25 : Cases norm_9211ee88d043_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　燃气管理部门应当定期向社会公布符合国家标准，适合当地气源的燃气器具产品目录。 -/
def norm_9211ee88d043_27 : Norm := ⟨"燃气管理部门", "定期向社会公布符合国家标准，适合当地气源的燃气器具产品目录", .require⟩
theorem cases_9211ee88d043_27 : Cases norm_9211ee88d043_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　非燃气经营企业不得销售充有燃气的燃气钢瓶。 -/
def norm_9211ee88d043_28 : Norm := ⟨"非燃气经营企业", "销售充有燃气的燃气钢瓶", .forbid⟩
theorem cases_9211ee88d043_28 : Cases norm_9211ee88d043_28 .opposed .aligned := prohibition _ _

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
-/
/- 原文节选　第七条　居（村）民委员会应当协助街道办事处、乡镇人民政府做好物业管理相关具体工作，指导和监督业主大会、业主委员会、物业服务人依法履行职责，调解物业管理纠纷。 -/
def norm_98bb4f2a7df6_7 : Norm := ⟨"居（村）民委员会", "协助街道办事处、乡镇人民政府做好物业管理相关具体工作，指导和监督业主大会、业主委员会、物业服务人依法履行职责，调解物业管理纠纷", .require⟩
theorem cases_98bb4f2a7df6_7 : Cases norm_98bb4f2a7df6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　物业管理行业协会应当加强行业自律，规范行业经营行为，促进物业服务标准化建设，维护市场秩序和公平竞争，促进物业管理行业健康发展。 -/
def norm_98bb4f2a7df6_10 : Norm := ⟨"物业管理行业协会", "加强行业自律，规范行业经营行为，促进物业服务标准化建设，维护市场秩序和公平竞争，促进物业管理行业健康发展", .require⟩
theorem cases_98bb4f2a7df6_10 : Cases norm_98bb4f2a7df6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当在办理商品房预售许可证或者商品房现房销售前，将划定的物业管理区域资料报送物业所在地的街道办事处、乡镇人民政府备案。 -/
def norm_98bb4f2a7df6_15 : Norm := ⟨"建设单位", "在办理商品房预售许可证或者商品房现房销售前，将划定的物业管理区域资料报送物业所在地的街道办事处、乡镇人民政府备案", .require⟩
theorem cases_98bb4f2a7df6_15 : Cases norm_98bb4f2a7df6_15 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　业主委员会应当于会议召开七日前，在物业管理区域内显著位置公示业主委员会会议的内容和议程，听取业主的意见和建议。 -/
def norm_98bb4f2a7df6_49 : Norm := ⟨"业主委员会", "于会议召开七日前，在物业管理区域内显著位置公示业主委员会会议的内容和议程，听取业主的意见和建议", .require⟩
theorem cases_98bb4f2a7df6_49 : Cases norm_98bb4f2a7df6_49 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　建设单位应当将前期物业服务人名称、物业服务内容、物业服务收费、物业服务合同期限、临时管理规约等内容在销售现场公开，并在与物业买受人签订商品房买卖合同时，将前期物业服务合同和临时管理规约作为商品房买卖合同附件。 -/
def norm_98bb4f2a7df6_62 : Norm := ⟨"建设单位", "将前期物业服务人名称、物业服务内容、物业服务收费、物业服务合同期限、临时管理规约等内容在销售现场公开，并在与物业买受人签订商品房买卖合同时，将前期物业服务合同和临时管理规约作为商品房买卖合同附件", .require⟩
theorem cases_98bb4f2a7df6_62 : Cases norm_98bb4f2a7df6_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　住宅物业的建设单位应当通过招投标的方式选聘前期物业服务人。 -/
def norm_98bb4f2a7df6_63 : Norm := ⟨"住宅物业的建设单位", "通过招投标的方式选聘前期物业服务人", .require⟩
theorem cases_98bb4f2a7df6_63 : Cases norm_98bb4f2a7df6_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　建设单位应当在新建物业交付使用十五日前，与选聘的物业服务人按照国家有关规定和前期物业服务合同约定，完成对物业共用部位、共用设施设备的承接查验工作。 -/
def norm_98bb4f2a7df6_66 : Norm := ⟨"建设单位", "在新建物业交付使用十五日前，与选聘的物业服务人按照国家有关规定和前期物业服务合同约定，完成对物业共用部位、共用设施设备的承接查验工作", .require⟩
theorem cases_98bb4f2a7df6_66 : Cases norm_98bb4f2a7df6_66 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　建设单位应当按照国家规定的保修期限和保修范围，承担物业的保修责任。 -/
def norm_98bb4f2a7df6_71 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围，承担物业的保修责任", .require⟩
theorem cases_98bb4f2a7df6_71 : Cases norm_98bb4f2a7df6_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十七条　业主应当根据物业服务合同约定的付费方式和标准，按时足额支付物业费。 -/
def norm_98bb4f2a7df6_77 : Norm := ⟨"业主", "根据物业服务合同约定的付费方式和标准，按时足额支付物业费", .require⟩
theorem cases_98bb4f2a7df6_77 : Cases norm_98bb4f2a7df6_77 .aligned .opposed := obligation _ _

/- 原文节选　第九十二条　电梯维护保养单位应当加强电梯日常运行的检查、维护和保养。 -/
def norm_98bb4f2a7df6_92 : Norm := ⟨"电梯维护保养单位", "加强电梯日常运行的检查、维护和保养", .require⟩
theorem cases_98bb4f2a7df6_92 : Cases norm_98bb4f2a7df6_92 .aligned .opposed := obligation _ _

/- 原文节选　第九十七条　业主应当按时足额交存专项维修资金。 -/
def norm_98bb4f2a7df6_97 : Norm := ⟨"业主", "按时足额交存专项维修资金", .require⟩
theorem cases_98bb4f2a7df6_97 : Cases norm_98bb4f2a7df6_97 .aligned .opposed := obligation _ _

/- 原文节选　第一百条　县级以上人民政府物业主管部门应当建立健全物业服务信用档案，加强物业服务信用信息的采集、记录、使用和公开管理。 -/
def norm_98bb4f2a7df6_100 : Norm := ⟨"县级以上人民政府物业主管部门", "建立健全物业服务信用档案，加强物业服务信用信息的采集、记录、使用和公开管理", .require⟩
theorem cases_98bb4f2a7df6_100 : Cases norm_98bb4f2a7df6_100 .aligned .opposed := obligation _ _

/- 原文节选　第一百零二条　县级以上人民政府物业主管部门应当根据物业服务规范与质量考核的相关规定，定期组织街道办事处、乡镇人民政府对物业服务企业进行考核。 -/
def norm_98bb4f2a7df6_102 : Norm := ⟨"县级以上人民政府物业主管部门", "根据物业服务规范与质量考核的相关规定，定期组织街道办事处、乡镇人民政府对物业服务企业进行考核", .require⟩
theorem cases_98bb4f2a7df6_102 : Cases norm_98bb4f2a7df6_102 .aligned .opposed := obligation _ _

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
-/
/- 原文节选　第四条　县级以上人民政府应当加强对献血工作的领导，建立献血工作协调机制，统一规划和推进献血工作,建立健全献血工作目标责任制，对本级人民政府有关部门和下一级人民政府献血工作情况进行监督。 -/
def norm_470db5baf8b0_4 : Norm := ⟨"县级以上人民政府", "加强对献血工作的领导，建立献血工作协调机制，统一规划和推进献血工作,建立健全献血工作目标责任制，对本级人民政府有关部门和下一级人民政府献血工作情况进行监督", .require⟩
theorem cases_470db5baf8b0_4 : Cases norm_470db5baf8b0_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　设置血站的人民政府应当根据本地实际安排专项经费，对献血者给予关爱和对无过错用血感染人员给予救助。 -/
def norm_470db5baf8b0_17 : Norm := ⟨"设置血站的人民政府", "根据本地实际安排专项经费，对献血者给予关爱和对无过错用血感染人员给予救助", .require⟩
theorem cases_470db5baf8b0_17 : Cases norm_470db5baf8b0_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当建立临床用血应急保障机制，制定临床用血应急预案，统筹血液应急检测、储备、供应、调配等工作，保障临床用血需要。 -/
def norm_470db5baf8b0_19 : Norm := ⟨"县级以上人民政府", "建立临床用血应急保障机制，制定临床用血应急预案，统筹血液应急检测、储备、供应、调配等工作，保障临床用血需要", .require⟩
theorem cases_470db5baf8b0_19 : Cases norm_470db5baf8b0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当建立血液工作信息化系统，实现卫生健康部门、血站、医疗机构、医保管理机构之间献血、采血、供血、用血及相关输血费用核销信息的互联互通。 -/
def norm_470db5baf8b0_20 : Norm := ⟨"各级人民政府", "建立血液工作信息化系统，实现卫生健康部门、血站、医疗机构、医保管理机构之间献血、采血、供血、用血及相关输血费用核销信息的互联互通", .require⟩
theorem cases_470db5baf8b0_20 : Cases norm_470db5baf8b0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府卫生健康部门应当加强对血站和医疗机构执行献血法律、法规等情况的监督检查，建立健全投诉、举报制度，及时查处违法行为，维护献血者及其他当事人的合法权益。 -/
def norm_470db5baf8b0_22 : Norm := ⟨"县级以上人民政府卫生健康部门", "加强对血站和医疗机构执行献血法律、法规等情况的监督检查，建立健全投诉、举报制度，及时查处违法行为，维护献血者及其他当事人的合法权益", .require⟩
theorem cases_470db5baf8b0_22 : Cases norm_470db5baf8b0_22 .aligned .opposed := obligation _ _

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
-/
/- 原文节选　第七条　县级以上人民政府应当落实国家绿色循环低碳发展的要求，建立与经济社会发展水平相适应的生态环境保护财政投入和多元化投融资机制。 -/
def norm_e8d0998cc9fc_7 : Norm := ⟨"县级以上人民政府", "落实国家绿色循环低碳发展的要求，建立与经济社会发展水平相适应的生态环境保护财政投入和多元化投融资机制", .require⟩
theorem cases_e8d0998cc9fc_7 : Cases norm_e8d0998cc9fc_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及其有关部门应当加强生态环境保护宣传教育，普及生态环境保护知识，倡导绿色生产生活方式，组织动员各类社会组织和公民积极参与生态文明建设。 -/
def norm_e8d0998cc9fc_8 : Norm := ⟨"各级人民政府及其有关部门", "加强生态环境保护宣传教育，普及生态环境保护知识，倡导绿色生产生活方式，组织动员各类社会组织和公民积极参与生态文明建设", .require⟩
theorem cases_e8d0998cc9fc_8 : Cases norm_e8d0998cc9fc_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当对生态环境保护工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰奖励。 -/
def norm_e8d0998cc9fc_9 : Norm := ⟨"县级以上人民政府", "对生态环境保护工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰奖励", .require⟩
theorem cases_e8d0998cc9fc_9 : Cases norm_e8d0998cc9fc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当构建以东部森林区、中部黑土区、西部草原湿地区和松花江、辽河、图们江、鸭绿江、绥芬河水系为生态基础，以自然保护地体系为支撑的生态安全屏障。 -/
def norm_e8d0998cc9fc_10 : Norm := ⟨"省人民政府", "构建以东部森林区、中部黑土区、西部草原湿地区和松花江、辽河、图们江、鸭绿江、绥芬河水系为生态基础，以自然保护地体系为支撑的生态安全屏障", .require⟩
theorem cases_e8d0998cc9fc_10 : Cases norm_e8d0998cc9fc_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当组织编制国土空间规划，综合人口分布、经济布局、国土利用、生态环境保护、乡村振兴等因素，优化国土空间结构和布局，提升国土空间开发、保护的质量和效率。 -/
def norm_e8d0998cc9fc_11 : Norm := ⟨"各级人民政府", "组织编制国土空间规划，综合人口分布、经济布局、国土利用、生态环境保护、乡村振兴等因素，优化国土空间结构和布局，提升国土空间开发、保护的质量和效率", .require⟩
theorem cases_e8d0998cc9fc_11 : Cases norm_e8d0998cc9fc_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当严格落实国土空间规划的约束性指标要求，实行统一的国土空间用途管制制度。 -/
def norm_e8d0998cc9fc_12 : Norm := ⟨"各级人民政府", "严格落实国土空间规划的约束性指标要求，实行统一的国土空间用途管制制度", .require⟩
theorem cases_e8d0998cc9fc_12 : Cases norm_e8d0998cc9fc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当科学划定落实生态保护红线、永久基本农田、城镇开发边界，合理布局生态空间、生产空间、生活空间。 -/
def norm_e8d0998cc9fc_13 : Norm := ⟨"县级以上人民政府", "科学划定落实生态保护红线、永久基本农田、城镇开发边界，合理布局生态空间、生产空间、生活空间", .require⟩
theorem cases_e8d0998cc9fc_13 : Cases norm_e8d0998cc9fc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府应当分区域、流域、阶段确定环境质量目标，划定环境质量底线，落实污染物排放总量控制、环境准入和环境质量底线管控要求。 -/
def norm_e8d0998cc9fc_14 : Norm := ⟨"省人民政府", "分区域、流域、阶段确定环境质量目标，划定环境质量底线，落实污染物排放总量控制、环境准入和环境质量底线管控要求", .require⟩
theorem cases_e8d0998cc9fc_14 : Cases norm_e8d0998cc9fc_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府应当分区域、分阶段确定资源开发利用总量、强度、效率等目标，划定资源利用上线，落实管控要求。 -/
def norm_e8d0998cc9fc_15 : Norm := ⟨"省人民政府", "分区域、分阶段确定资源开发利用总量、强度、效率等目标，划定资源利用上线，落实管控要求", .require⟩
theorem cases_e8d0998cc9fc_15 : Cases norm_e8d0998cc9fc_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府应当按照生态保护红线、环境质量底线、资源利用上线要求，制定生态环境准入清单。 -/
def norm_e8d0998cc9fc_16 : Norm := ⟨"省人民政府", "按照生态保护红线、环境质量底线、资源利用上线要求，制定生态环境准入清单", .require⟩
theorem cases_e8d0998cc9fc_16 : Cases norm_e8d0998cc9fc_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当根据国土空间和生态环境功能定位，优化区域、流域产业布局、产业规模和产业结构，科学规划基础设施和基础产业，合理建设工业集聚区，鼓励培育发展生态产业和绿色服务业。 -/
def norm_e8d0998cc9fc_17 : Norm := ⟨"县级以上人民政府", "根据国土空间和生态环境功能定位，优化区域、流域产业布局、产业规模和产业结构，科学规划基础设施和基础产业，合理建设工业集聚区，鼓励培育发展生态产业和绿色服务业", .require⟩
theorem cases_e8d0998cc9fc_17 : Cases norm_e8d0998cc9fc_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当推动传统能源绿色开发和清洁低碳利用，优化煤炭使用方式，发展和推广使用清洁能源、可再生能源，提高非化石能源在能源消费结构中的比重。 -/
def norm_e8d0998cc9fc_19 : Norm := ⟨"县级以上人民政府", "推动传统能源绿色开发和清洁低碳利用，优化煤炭使用方式，发展和推广使用清洁能源、可再生能源，提高非化石能源在能源消费结构中的比重", .require⟩
theorem cases_e8d0998cc9fc_19 : Cases norm_e8d0998cc9fc_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当优先发展公共交通，鼓励生产、销售、使用新能源机动车，完善新能源机动车使用配套设施，提高城市公共汽车、出租汽车等新能源汽车的比例。 -/
def norm_e8d0998cc9fc_20 : Norm := ⟨"县级以上人民政府", "优先发展公共交通，鼓励生产、销售、使用新能源机动车，完善新能源机动车使用配套设施，提高城市公共汽车、出租汽车等新能源汽车的比例", .require⟩
theorem cases_e8d0998cc9fc_20 : Cases norm_e8d0998cc9fc_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当发展绿色节能建筑，从标准、设计、建设等方面推广可再生能源在建筑上的应用。 -/
def norm_e8d0998cc9fc_21 : Norm := ⟨"县级以上人民政府", "发展绿色节能建筑，从标准、设计、建设等方面推广可再生能源在建筑上的应用", .require⟩
theorem cases_e8d0998cc9fc_21 : Cases norm_e8d0998cc9fc_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当加快推进农业发展方式转变，发展节水农业，科学合理施用农药、化肥等农业投入品，开展秸秆综合利用。 -/
def norm_e8d0998cc9fc_22 : Norm := ⟨"县级以上人民政府", "加快推进农业发展方式转变，发展节水农业，科学合理施用农药、化肥等农业投入品，开展秸秆综合利用", .require⟩
theorem cases_e8d0998cc9fc_22 : Cases norm_e8d0998cc9fc_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当鼓励发展绿色节能、资源循环利用、环境服务等节能环保产业。 -/
def norm_e8d0998cc9fc_23 : Norm := ⟨"县级以上人民政府", "鼓励发展绿色节能、资源循环利用、环境服务等节能环保产业", .require⟩
theorem cases_e8d0998cc9fc_23 : Cases norm_e8d0998cc9fc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府及其有关部门应当统筹规划建设城乡污水收集处理、固体废物收集处置等环境基础设施，并监督保障其正常运行。 -/
def norm_e8d0998cc9fc_24 : Norm := ⟨"县级以上人民政府及其有关部门", "统筹规划建设城乡污水收集处理、固体废物收集处置等环境基础设施，并监督保障其正常运行", .require⟩
theorem cases_e8d0998cc9fc_24 : Cases norm_e8d0998cc9fc_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当加强自然保护地体系建设，对重要生态系统和物种资源实施强制性保护,防止人为因素对自然生态和自然文化遗产原真性、完整性的破坏。 -/
def norm_e8d0998cc9fc_25 : Norm := ⟨"县级以上人民政府", "加强自然保护地体系建设，对重要生态系统和物种资源实施强制性保护,防止人为因素对自然生态和自然文化遗产原真性、完整性的破坏", .require⟩
theorem cases_e8d0998cc9fc_25 : Cases norm_e8d0998cc9fc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当坚持自然资源节约优先，改善资源利用结构，推进能源、水资源、矿产资源按质量分级、梯级利用，大幅降低资源消耗强度。 -/
def norm_e8d0998cc9fc_26 : Norm := ⟨"县级以上人民政府", "坚持自然资源节约优先，改善资源利用结构，推进能源、水资源、矿产资源按质量分级、梯级利用，大幅降低资源消耗强度", .require⟩
theorem cases_e8d0998cc9fc_26 : Cases norm_e8d0998cc9fc_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当依法开发利用水资源，落实用水总量控制、用水效率控制、水功能区限制纳污的红线控制指标，严格地下水管理与保护，统筹生活、生产和生态用水，保障生态基流。 -/
def norm_e8d0998cc9fc_27 : Norm := ⟨"县级以上人民政府", "依法开发利用水资源，落实用水总量控制、用水效率控制、水功能区限制纳污的红线控制指标，严格地下水管理与保护，统筹生活、生产和生态用水，保障生态基流", .require⟩
theorem cases_e8d0998cc9fc_27 : Cases norm_e8d0998cc9fc_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当依法加强国土空间的规划管控、市场调节、标准控制和考核监管，节约集约利用土地资源，组织开展土壤修复。 -/
def norm_e8d0998cc9fc_28 : Norm := ⟨"县级以上人民政府", "依法加强国土空间的规划管控、市场调节、标准控制和考核监管，节约集约利用土地资源，组织开展土壤修复", .require⟩
theorem cases_e8d0998cc9fc_28 : Cases norm_e8d0998cc9fc_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当促进矿产资源高效利用，鼓励发展绿色矿业。 -/
def norm_e8d0998cc9fc_29 : Norm := ⟨"县级以上人民政府", "促进矿产资源高效利用，鼓励发展绿色矿业", .require⟩
theorem cases_e8d0998cc9fc_29 : Cases norm_e8d0998cc9fc_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当结合防护林体系建设，推进植树造林、封山育林和森林抚育，严格管理森林采伐和林地征用占用，保护、培育和恢复森林资源。 -/
def norm_e8d0998cc9fc_30 : Norm := ⟨"县级以上人民政府", "结合防护林体系建设，推进植树造林、封山育林和森林抚育，严格管理森林采伐和林地征用占用，保护、培育和恢复森林资源", .require⟩
theorem cases_e8d0998cc9fc_30 : Cases norm_e8d0998cc9fc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当严格落实禁牧休牧和草畜平衡制度，科学利用草原资源，发展生态畜牧业，加强退化草原的综合治理，逐步恢复草原生态服务功能。 -/
def norm_e8d0998cc9fc_31 : Norm := ⟨"县级以上人民政府", "严格落实禁牧休牧和草畜平衡制度，科学利用草原资源，发展生态畜牧业，加强退化草原的综合治理，逐步恢复草原生态服务功能", .require⟩
theorem cases_e8d0998cc9fc_31 : Cases norm_e8d0998cc9fc_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当采取有效措施，加强野生动植物保护，防范外来有害物种入侵，防止对生物多样性的破坏，保障生态安全。 -/
def norm_e8d0998cc9fc_32 : Norm := ⟨"各级人民政府", "采取有效措施，加强野生动植物保护，防范外来有害物种入侵，防止对生物多样性的破坏，保障生态安全", .require⟩
theorem cases_e8d0998cc9fc_32 : Cases norm_e8d0998cc9fc_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　排放污染物的企业事业单位和其他生产经营者应当按照法律法规和有关规定设置排污口和标志牌。 -/
def norm_e8d0998cc9fc_38 : Norm := ⟨"排放污染物的企业事业单位和其他生产经营者", "按照法律法规和有关规定设置排污口和标志牌", .require⟩
theorem cases_e8d0998cc9fc_38 : Cases norm_e8d0998cc9fc_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　企业事业单位和其他生产经营者应当按照国家和省有关规定建立环境管理台账，并对台账的真实性和完整性负责。 -/
def norm_e8d0998cc9fc_40 : Norm := ⟨"企业事业单位和其他生产经营者", "按照国家和省有关规定建立环境管理台账，并对台账的真实性和完整性负责", .require⟩
theorem cases_e8d0998cc9fc_40 : Cases norm_e8d0998cc9fc_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　重点排污单位应当如实向社会公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况，以及防治污染设施的建设和运行情况，并依据有关法律法规规定公开其他信息，接受社会监督。 -/
def norm_e8d0998cc9fc_41 : Norm := ⟨"重点排污单位", "如实向社会公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况，以及防治污染设施的建设和运行情况，并依据有关法律法规规定公开其他信息，接受社会监督", .require⟩
theorem cases_e8d0998cc9fc_41 : Cases norm_e8d0998cc9fc_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　企业事业单位应当按照国家和省有关规定制定突发生态环境事件应急预案，并报生态环境主管部门和有关部门备案。 -/
def norm_e8d0998cc9fc_42 : Norm := ⟨"企业事业单位", "按照国家和省有关规定制定突发生态环境事件应急预案，并报生态环境主管部门和有关部门备案", .require⟩
theorem cases_e8d0998cc9fc_42 : Cases norm_e8d0998cc9fc_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当按照权责一致的原则，明确各部门生态环境保护工作职责，完善信息化监管手段，加强信息共享，建立多方联动的生态环境保护监督管理机制。 -/
def norm_e8d0998cc9fc_45 : Norm := ⟨"各级人民政府", "按照权责一致的原则，明确各部门生态环境保护工作职责，完善信息化监管手段，加强信息共享，建立多方联动的生态环境保护监督管理机制", .require⟩
theorem cases_e8d0998cc9fc_45 : Cases norm_e8d0998cc9fc_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　省人民政府应当严格落实重点污染物总量控制制度，按照国家有关规定，根据改善环境质量需要，科学分解重点污染物总量控制指标。 -/
def norm_e8d0998cc9fc_47 : Norm := ⟨"省人民政府", "严格落实重点污染物总量控制制度，按照国家有关规定，根据改善环境质量需要，科学分解重点污染物总量控制指标", .require⟩
theorem cases_e8d0998cc9fc_47 : Cases norm_e8d0998cc9fc_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　省人民政府应当依法制定地方环境质量标准和地方污染物排放标准，并报国务院生态环境主管部门备案。 -/
def norm_e8d0998cc9fc_48 : Norm := ⟨"省人民政府", "依法制定地方环境质量标准和地方污染物排放标准，并报国务院生态环境主管部门备案", .require⟩
theorem cases_e8d0998cc9fc_48 : Cases norm_e8d0998cc9fc_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　生态环境主管部门应当落实以排污许可制为核心的固定污染源监管制度，加强监督检查，及时纠正排污许可制实施中的违法行为。 -/
def norm_e8d0998cc9fc_51 : Norm := ⟨"生态环境主管部门", "落实以排污许可制为核心的固定污染源监管制度，加强监督检查，及时纠正排污许可制实施中的违法行为", .require⟩
theorem cases_e8d0998cc9fc_51 : Cases norm_e8d0998cc9fc_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府及其有关部门应当建立资源环境承载能力监测预警机制和环境污染公共监测预警机制，利用现代信息技术完善生态环境监测网络及平台建设，提高监测预警能力。 -/
def norm_e8d0998cc9fc_52 : Norm := ⟨"县级以上人民政府及其有关部门", "建立资源环境承载能力监测预警机制和环境污染公共监测预警机制，利用现代信息技术完善生态环境监测网络及平台建设，提高监测预警能力", .require⟩
theorem cases_e8d0998cc9fc_52 : Cases norm_e8d0998cc9fc_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级人民政府及其有关部门应当按照有关法律法规的规定，制定突发生态环境事件应急预案，建立突发生态环境事件应急处置机制，做好突发生态环境事件的监测预警、风险控制、应急准备、应急处置和事后恢复等工作。 -/
def norm_e8d0998cc9fc_53 : Norm := ⟨"各级人民政府及其有关部门", "按照有关法律法规的规定，制定突发生态环境事件应急预案，建立突发生态环境事件应急处置机制，做好突发生态环境事件的监测预警、风险控制、应急准备、应急处置和事后恢复等工作", .require⟩
theorem cases_e8d0998cc9fc_53 : Cases norm_e8d0998cc9fc_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　省人民政府应当建立生态保护补偿制度，落实生态保护补偿资金，鼓励和推动建立多元化生态补偿机制。 -/
def norm_e8d0998cc9fc_54 : Norm := ⟨"省人民政府", "建立生态保护补偿制度，落实生态保护补偿资金，鼓励和推动建立多元化生态补偿机制", .require⟩
theorem cases_e8d0998cc9fc_54 : Cases norm_e8d0998cc9fc_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　省人民政府应当按照国家有关规定落实自然资源产权制度、资源有偿使用制度，推行碳排放权、排污权、水权交易制度。 -/
def norm_e8d0998cc9fc_56 : Norm := ⟨"省人民政府", "按照国家有关规定落实自然资源产权制度、资源有偿使用制度，推行碳排放权、排污权、水权交易制度", .require⟩
theorem cases_e8d0998cc9fc_56 : Cases norm_e8d0998cc9fc_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当建立职责明确、边界清晰、行为规范、保障有力、运转高效、充满活力的生态环境综合执法监管体系，加强执法队伍建设，提高执法公信力。 -/
def norm_e8d0998cc9fc_57 : Norm := ⟨"县级以上人民政府", "建立职责明确、边界清晰、行为规范、保障有力、运转高效、充满活力的生态环境综合执法监管体系，加强执法队伍建设，提高执法公信力", .require⟩
theorem cases_e8d0998cc9fc_57 : Cases norm_e8d0998cc9fc_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　生态环境主管部门及其他负有生态环境保护监督管理职责的部门应当将企业事业单位和其他生产经营者环境违法信息记入社会诚信档案，并按照有关规定向社会公布。 -/
def norm_e8d0998cc9fc_59 : Norm := ⟨"生态环境主管部门及其他负有生态环境保护监督管理职责的部门", "将企业事业单位和其他生产经营者环境违法信息记入社会诚信档案，并按照有关规定向社会公布", .require⟩
theorem cases_e8d0998cc9fc_59 : Cases norm_e8d0998cc9fc_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上人民政府应当落实生态环境保护目标责任制和考核评价制度，将生态环境保护目标完成情况作为对各级人民政府及其负责人考核评价内容。 -/
def norm_e8d0998cc9fc_61 : Norm := ⟨"县级以上人民政府", "落实生态环境保护目标责任制和考核评价制度，将生态环境保护目标完成情况作为对各级人民政府及其负责人考核评价内容", .require⟩
theorem cases_e8d0998cc9fc_61 : Cases norm_e8d0998cc9fc_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　省人民政府及其有关部门应当履行生态环境保护监督管理职责，依法建立约谈制度，并将约谈情况向社会公开。 -/
def norm_e8d0998cc9fc_62 : Norm := ⟨"省人民政府及其有关部门", "履行生态环境保护监督管理职责，依法建立约谈制度，并将约谈情况向社会公开", .require⟩
theorem cases_e8d0998cc9fc_62 : Cases norm_e8d0998cc9fc_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　省人民政府应当建立自然资源资产离任审计制度。 -/
def norm_e8d0998cc9fc_63 : Norm := ⟨"省人民政府", "建立自然资源资产离任审计制度", .require⟩
theorem cases_e8d0998cc9fc_63 : Cases norm_e8d0998cc9fc_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　各级人民政府应当构建全社会共同参与的生态环境保护行动体系，以城乡居民喜闻乐见形式开展生态环境保护教育，加强生态环境保护法律法规和生态环境保护知识宣传和普及，增强全社会的生态文明意识。 -/
def norm_e8d0998cc9fc_67 : Norm := ⟨"各级人民政府", "构建全社会共同参与的生态环境保护行动体系，以城乡居民喜闻乐见形式开展生态环境保护教育，加强生态环境保护法律法规和生态环境保护知识宣传和普及，增强全社会的生态文明意识", .require⟩
theorem cases_e8d0998cc9fc_67 : Cases norm_e8d0998cc9fc_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　各级人民政府应当加强生态文化建设，鼓励和引导生态文化研究、生态文化作品创作，建设生态文化传播教育平台，提高全民生态文化素养。 -/
def norm_e8d0998cc9fc_68 : Norm := ⟨"各级人民政府", "加强生态文化建设，鼓励和引导生态文化研究、生态文化作品创作，建设生态文化传播教育平台，提高全民生态文化素养", .require⟩
theorem cases_e8d0998cc9fc_68 : Cases norm_e8d0998cc9fc_68 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　各级人民政府应当将生态环境保护纳入干部教育培训体系。 -/
def norm_e8d0998cc9fc_69 : Norm := ⟨"各级人民政府", "将生态环境保护纳入干部教育培训体系", .require⟩
theorem cases_e8d0998cc9fc_69 : Cases norm_e8d0998cc9fc_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　各级人民政府应当倡导绿色、健康、文明的生产、生活方式和消费模式，倡导产品全生命周期绿色管理，鼓励消费者购买使用节能环保产品。 -/
def norm_e8d0998cc9fc_70 : Norm := ⟨"各级人民政府", "倡导绿色、健康、文明的生产、生活方式和消费模式，倡导产品全生命周期绿色管理，鼓励消费者购买使用节能环保产品", .require⟩
theorem cases_e8d0998cc9fc_70 : Cases norm_e8d0998cc9fc_70 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　各级人民政府及其有关部门应当支持各类社会组织、志愿者参与生态环境保护公益活动，鼓励符合法律规定的社会组织依法开展环境公益诉讼。 -/
def norm_e8d0998cc9fc_71 : Norm := ⟨"各级人民政府及其有关部门", "支持各类社会组织、志愿者参与生态环境保护公益活动，鼓励符合法律规定的社会组织依法开展环境公益诉讼", .require⟩
theorem cases_e8d0998cc9fc_71 : Cases norm_e8d0998cc9fc_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　县级以上人民政府及其有关部门应当建立生态环境新闻发布机制，及时回应社会关切。 -/
def norm_e8d0998cc9fc_72 : Norm := ⟨"县级以上人民政府及其有关部门", "建立生态环境新闻发布机制，及时回应社会关切", .require⟩
theorem cases_e8d0998cc9fc_72 : Cases norm_e8d0998cc9fc_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　县级以上人民政府应当健全公众投诉举报机制，依法保障公众获取生态环境信息、参与和监督生态环境保护的权利。 -/
def norm_e8d0998cc9fc_73 : Norm := ⟨"县级以上人民政府", "健全公众投诉举报机制，依法保障公众获取生态环境信息、参与和监督生态环境保护的权利", .require⟩
theorem cases_e8d0998cc9fc_73 : Cases norm_e8d0998cc9fc_73 .aligned .opposed := obligation _ _

/- 原文节选　第八十三条　上级人民政府及其生态环境主管部门应当加强对下级人民政府及其有关部门生态环境工作的监督。 -/
def norm_e8d0998cc9fc_83 : Norm := ⟨"上级人民政府及其生态环境主管部门", "加强对下级人民政府及其有关部门生态环境工作的监督", .require⟩
theorem cases_e8d0998cc9fc_83 : Cases norm_e8d0998cc9fc_83 .aligned .opposed := obligation _ _

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
-/
/- 原文节选　第四条　县级以上人民政府应当将饮用水卫生安全保障纳入国民经济和社会发展规划，保证对饮用水卫生监督管理经费的投入。 -/
def norm_b95ea75c776f_4 : Norm := ⟨"县级以上人民政府", "将饮用水卫生安全保障纳入国民经济和社会发展规划，保证对饮用水卫生监督管理经费的投入", .require⟩
theorem cases_b95ea75c776f_4 : Cases norm_b95ea75c776f_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府卫生计生主管部门应当建立健全饮用水水质监测制度，加强对饮用水水质的监测，定期向社会发布饮用水卫生安全监测信息，并与住房和城乡建设、环境保护、水利等部门建立信息资源共享机制。 -/
def norm_b95ea75c776f_7 : Norm := ⟨"县级以上人民政府卫生计生主管部门", "建立健全饮用水水质监测制度，加强对饮用水水质的监测，定期向社会发布饮用水卫生安全监测信息，并与住房和城乡建设、环境保护、水利等部门建立信息资源共享机制", .require⟩
theorem cases_b95ea75c776f_7 : Cases norm_b95ea75c776f_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　集中式供水单位应当向县级以上人民政府卫生计生主管部门申请卫生许可。 -/
def norm_b95ea75c776f_9 : Norm := ⟨"集中式供水单位", "向县级以上人民政府卫生计生主管部门申请卫生许可", .require⟩
theorem cases_b95ea75c776f_9 : Cases norm_b95ea75c776f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　集中式供水单位应当保证消毒设施正常运转，按照国家标准和卫生规范，对饮用水进行消毒。 -/
def norm_b95ea75c776f_13 : Norm := ⟨"集中式供水单位", "保证消毒设施正常运转，按照国家标准和卫生规范，对饮用水进行消毒", .require⟩
theorem cases_b95ea75c776f_13 : Cases norm_b95ea75c776f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　二次供水单位应当建立健全贮水设施清洗、消毒和水质检测制度。 -/
def norm_b95ea75c776f_17 : Norm := ⟨"二次供水单位", "建立健全贮水设施清洗、消毒和水质检测制度", .require⟩
theorem cases_b95ea75c776f_17 : Cases norm_b95ea75c776f_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当加强农村饮用水安全工程建设，建立和完善工程建设、水源保护、水质监测评价“三同时”制度，保障农村饮用水安全。 -/
def norm_b95ea75c776f_23 : Norm := ⟨"各级人民政府", "加强农村饮用水安全工程建设，建立和完善工程建设、水源保护、水质监测评价“三同时”制度，保障农村饮用水安全", .require⟩
theorem cases_b95ea75c776f_23 : Cases norm_b95ea75c776f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　生产涉水产品的企业应当符合涉水产品生产企业卫生规范的要求。 -/
def norm_b95ea75c776f_28 : Norm := ⟨"生产涉水产品的企业", "符合涉水产品生产企业卫生规范的要求", .require⟩
theorem cases_b95ea75c776f_28 : Cases norm_b95ea75c776f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　涉水产品生产企业应当按照规定对涉水产品进行检测，合格后方可出厂销售。 -/
def norm_b95ea75c776f_29 : Norm := ⟨"涉水产品生产企业", "按照规定对涉水产品进行检测，合格后方可出厂销售", .require⟩
theorem cases_b95ea75c776f_29 : Cases norm_b95ea75c776f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当组织有关职能部门建立联合执法机制，依法查处涉及饮用水卫生安全的违法行为，保障饮用水卫生安全。 -/
def norm_b95ea75c776f_30 : Norm := ⟨"县级以上人民政府", "组织有关职能部门建立联合执法机制，依法查处涉及饮用水卫生安全的违法行为，保障饮用水卫生安全", .require⟩
theorem cases_b95ea75c776f_30 : Cases norm_b95ea75c776f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府卫生计生主管部门应当定期组织对饮用水和涉水产品的卫生监督检查。 -/
def norm_b95ea75c776f_31 : Norm := ⟨"县级以上人民政府卫生计生主管部门", "定期组织对饮用水和涉水产品的卫生监督检查", .require⟩
theorem cases_b95ea75c776f_31 : Cases norm_b95ea75c776f_31 .aligned .opposed := obligation _ _

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
-/
/- 原文节选　第四条　县级以上人民政府应当加强对电力设施保护工作的组织领导，健全完善工作协调机制，协调解决本行政区域内电力设施保护工作中的重大问题。 -/
def norm_d70b7ebaa6e2_4 : Norm := ⟨"县级以上人民政府", "加强对电力设施保护工作的组织领导，健全完善工作协调机制，协调解决本行政区域内电力设施保护工作中的重大问题", .require⟩
theorem cases_d70b7ebaa6e2_4 : Cases norm_d70b7ebaa6e2_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人不得从事危害电力设施的行为。 -/
def norm_d70b7ebaa6e2_8 : Norm := ⟨"任何单位和个人", "从事危害电力设施的行为", .forbid⟩
theorem cases_d70b7ebaa6e2_8 : Cases norm_d70b7ebaa6e2_8 .opposed .aligned := prohibition _ _

/- 原文节选　第九条　县级以上人民政府及其有关部门应当组织开展电力设施保护的宣传、教育活动，增强全社会电力设施保护意识。 -/
def norm_d70b7ebaa6e2_9 : Norm := ⟨"县级以上人民政府及其有关部门", "组织开展电力设施保护的宣传、教育活动，增强全社会电力设施保护意识", .require⟩
theorem cases_d70b7ebaa6e2_9 : Cases norm_d70b7ebaa6e2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当将本行政区域内重要输电通道纳入应急管理体系，建立重要输电通道安全管理联合防控及应急响应工作机制。 -/
def norm_d70b7ebaa6e2_13 : Norm := ⟨"县级以上人民政府", "将本行政区域内重要输电通道纳入应急管理体系，建立重要输电通道安全管理联合防控及应急响应工作机制", .require⟩
theorem cases_d70b7ebaa6e2_13 : Cases norm_d70b7ebaa6e2_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自闯入电力调度场所内，扰乱生产和工作秩序，移动、损害相关设备与标志物。 -/
def norm_d70b7ebaa6e2_22 : Norm := ⟨"任何单位和个人", "擅自闯入电力调度场所内，扰乱生产和工作秩序，移动、损害相关设备与标志物", .forbid⟩
theorem cases_d70b7ebaa6e2_22 : Cases norm_d70b7ebaa6e2_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　任何单位和个人不得实施非法侵入、干扰、破坏发电、输变电、电力调度信息通信系统的活动。 -/
def norm_d70b7ebaa6e2_23 : Norm := ⟨"任何单位和个人", "实施非法侵入、干扰、破坏发电、输变电、电力调度信息通信系统的活动", .forbid⟩
theorem cases_d70b7ebaa6e2_23 : Cases norm_d70b7ebaa6e2_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得在电力设施周围500米范围内（指水平距离）进行爆破作业。 -/
def norm_d70b7ebaa6e2_25 : Norm := ⟨"任何单位和个人", "在电力设施周围500米范围内（指水平距离）进行爆破作业", .forbid⟩
theorem cases_d70b7ebaa6e2_25 : Cases norm_d70b7ebaa6e2_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得非法收购电力设施器材设备。 -/
def norm_d70b7ebaa6e2_28 : Norm := ⟨"任何单位和个人", "非法收购电力设施器材设备", .forbid⟩
theorem cases_d70b7ebaa6e2_28 : Cases norm_d70b7ebaa6e2_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　县级以上人民政府有关部门应当优化电力设施建设项目审批程序，提高审批效率。 -/
def norm_d70b7ebaa6e2_32 : Norm := ⟨"县级以上人民政府有关部门", "优化电力设施建设项目审批程序，提高审批效率", .require⟩
theorem cases_d70b7ebaa6e2_32 : Cases norm_d70b7ebaa6e2_32 .aligned .opposed := obligation _ _

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
-/
/- 原文节选　第四条　县级以上人民政府应当加强对畜禽屠宰监督管理工作的领导，及时协调、解决畜禽屠宰监督管理工作中的重大问题，将畜禽屠宰监督管理工作所需经费纳入本级预算。 -/
def norm_4345d502c9a6_4 : Norm := ⟨"县级以上人民政府", "加强对畜禽屠宰监督管理工作的领导，及时协调、解决畜禽屠宰监督管理工作中的重大问题，将畜禽屠宰监督管理工作所需经费纳入本级预算", .require⟩
theorem cases_4345d502c9a6_4 : Cases norm_4345d502c9a6_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府畜禽屠宰主管部门应当会同生态环境部门以及其他有关部门，按照科学布局、集中屠宰、有利流通、方便群众的原则，结合畜禽养殖、动物疫病防控和畜禽产品消费等实际情况，制定畜禽屠宰行业发展规划，报省人民政府批准后实施。 -/
def norm_4345d502c9a6_6 : Norm := ⟨"省人民政府畜禽屠宰主管部门", "会同生态环境部门以及其他有关部门，按照科学布局、集中屠宰、有利流通、方便群众的原则，结合畜禽养殖、动物疫病防控和畜禽产品消费等实际情况，制定畜禽屠宰行业发展规划，报省人民政府批准后实施", .require⟩
theorem cases_4345d502c9a6_6 : Cases norm_4345d502c9a6_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　畜禽屠宰厂以及其他任何单位和个人不得对畜禽、畜禽产品注水或者注入其他物质。 -/
def norm_4345d502c9a6_28 : Norm := ⟨"畜禽屠宰厂以及其他任何单位和个人", "对畜禽、畜禽产品注水或者注入其他物质", .forbid⟩
theorem cases_4345d502c9a6_28 : Cases norm_4345d502c9a6_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　县级以上人民政府畜禽屠宰主管部门应当加强对畜禽屠宰执法人员的专业技术培训。 -/
def norm_4345d502c9a6_37 : Norm := ⟨"县级以上人民政府畜禽屠宰主管部门", "加强对畜禽屠宰执法人员的专业技术培训", .require⟩
theorem cases_4345d502c9a6_37 : Cases norm_4345d502c9a6_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当加强畜禽屠宰质量安全管理，完善畜禽产品质量安全追溯监管体系建设，提高畜禽产品质量安全监管能力。 -/
def norm_4345d502c9a6_39 : Norm := ⟨"县级以上人民政府", "加强畜禽屠宰质量安全管理，完善畜禽产品质量安全追溯监管体系建设，提高畜禽产品质量安全监管能力", .require⟩
theorem cases_4345d502c9a6_39 : Cases norm_4345d502c9a6_39 .aligned .opposed := obligation _ _

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
-/
/- 原文节选　第四条　县级以上人民政府应当加强对知识产权保护和促进工作的领导，建立健全知识产权议事协调机制，将知识产权保护和促进工作纳入国民经济和社会发展规划，并将所需必备经费纳入本级财政预算。 -/
def norm_ac3a896e93af_4 : Norm := ⟨"县级以上人民政府", "加强对知识产权保护和促进工作的领导，建立健全知识产权议事协调机制，将知识产权保护和促进工作纳入国民经济和社会发展规划，并将所需必备经费纳入本级财政预算", .require⟩
theorem cases_ac3a896e93af_4 : Cases norm_ac3a896e93af_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当构建多方参与的知识产权治理体系，增强全社会保护和促进知识产权的意识，营造尊重知识、崇尚创新、诚信守法、公平竞争的社会环境。 -/
def norm_ac3a896e93af_6 : Norm := ⟨"县级以上人民政府", "构建多方参与的知识产权治理体系，增强全社会保护和促进知识产权的意识，营造尊重知识、崇尚创新、诚信守法、公平竞争的社会环境", .require⟩
theorem cases_ac3a896e93af_6 : Cases norm_ac3a896e93af_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当建立健全知识产权表彰奖励制度，对在知识产权保护和促进工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰奖励。 -/
def norm_ac3a896e93af_9 : Norm := ⟨"县级以上人民政府", "建立健全知识产权表彰奖励制度，对在知识产权保护和促进工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰奖励", .require⟩
theorem cases_ac3a896e93af_9 : Cases norm_ac3a896e93af_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当综合运用财政、税收、金融、产业、科技、人才等政策措施，建立市场主导、政府引导、社会参与、产学研用相结合的知识产权创新体系，促进知识产权的创造和运用。 -/
def norm_ac3a896e93af_10 : Norm := ⟨"县级以上人民政府", "综合运用财政、税收、金融、产业、科技、人才等政策措施，建立市场主导、政府引导、社会参与、产学研用相结合的知识产权创新体系，促进知识产权的创造和运用", .require⟩
theorem cases_ac3a896e93af_10 : Cases norm_ac3a896e93af_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府市场监督管理（知识产权）部门应当建立专利开放许可信息发布机制，加强专利开放许可信息内容核查，拓展供需对接渠道，规范交易流程，促进专利开放许可高效、安全实施。 -/
def norm_ac3a896e93af_15 : Norm := ⟨"省人民政府市场监督管理（知识产权）部门", "建立专利开放许可信息发布机制，加强专利开放许可信息内容核查，拓展供需对接渠道，规范交易流程，促进专利开放许可高效、安全实施", .require⟩
theorem cases_ac3a896e93af_15 : Cases norm_ac3a896e93af_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当推进商标品牌建设，培育区域商标品牌，鼓励和支持企业制定符合自身发展特点的商标品牌战略。 -/
def norm_ac3a896e93af_17 : Norm := ⟨"县级以上人民政府", "推进商标品牌建设，培育区域商标品牌，鼓励和支持企业制定符合自身发展特点的商标品牌战略", .require⟩
theorem cases_ac3a896e93af_17 : Cases norm_ac3a896e93af_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当鼓励和支持作品创作和传播，引导权利人依法进行版权登记，重点推进影视、文化创意、软件等领域的版权交易与产业转化。 -/
def norm_ac3a896e93af_18 : Norm := ⟨"县级以上人民政府", "鼓励和支持作品创作和传播，引导权利人依法进行版权登记，重点推进影视、文化创意、软件等领域的版权交易与产业转化", .require⟩
theorem cases_ac3a896e93af_18 : Cases norm_ac3a896e93af_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当加强地理标志保护和运用，建立地理标志培育机制，推动地理标志与特色产业发展、生态文明建设、历史文化传承、乡村振兴有机融合，提升地理标志品牌影响力和产品竞争力。 -/
def norm_ac3a896e93af_19 : Norm := ⟨"县级以上人民政府", "加强地理标志保护和运用，建立地理标志培育机制，推动地理标志与特色产业发展、生态文明建设、历史文化传承、乡村振兴有机融合，提升地理标志品牌影响力和产品竞争力", .require⟩
theorem cases_ac3a896e93af_19 : Cases norm_ac3a896e93af_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当鼓励单位和个人进行以市场需求为导向的集成电路布图设计研发，并申请集成电路布图设计登记。 -/
def norm_ac3a896e93af_20 : Norm := ⟨"县级以上人民政府", "鼓励单位和个人进行以市场需求为导向的集成电路布图设计研发，并申请集成电路布图设计登记", .require⟩
theorem cases_ac3a896e93af_20 : Cases norm_ac3a896e93af_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当鼓励和支持种业科技创新及成果转化，推进智慧农业、设施农业、农产品加工、绿色农业投入品等领域创新，加强农业领域知识产权布局。 -/
def norm_ac3a896e93af_21 : Norm := ⟨"县级以上人民政府", "鼓励和支持种业科技创新及成果转化，推进智慧农业、设施农业、农产品加工、绿色农业投入品等领域创新，加强农业领域知识产权布局", .require⟩
theorem cases_ac3a896e93af_21 : Cases norm_ac3a896e93af_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上知识产权管理部门和有关部门应当加强中医药、老字号、非物质文化遗产、民间文学艺术等领域的知识产权保护和促进，为专利申请、商标注册、版权登记、地理标志申请等提供指导和咨询服务，鼓励和支持相关主体利用知识产权制度实现传承和创新发展。 -/
def norm_ac3a896e93af_22 : Norm := ⟨"县级以上知识产权管理部门和有关部门", "加强中医药、老字号、非物质文化遗产、民间文学艺术等领域的知识产权保护和促进，为专利申请、商标注册、版权登记、地理标志申请等提供指导和咨询服务，鼓励和支持相关主体利用知识产权制度实现传承和创新发展", .require⟩
theorem cases_ac3a896e93af_22 : Cases norm_ac3a896e93af_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上知识产权管理部门应当依法保护数据生产、流通、利用、共享过程中形成的知识产权，引导数据处理者建立健全全流程知识产权内部管理制度。 -/
def norm_ac3a896e93af_23 : Norm := ⟨"县级以上知识产权管理部门", "依法保护数据生产、流通、利用、共享过程中形成的知识产权，引导数据处理者建立健全全流程知识产权内部管理制度", .require⟩
theorem cases_ac3a896e93af_23 : Cases norm_ac3a896e93af_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省知识产权管理部门应当会同省人民政府人力资源和社会保障部门完善知识产权人才考核评价机制，将在知识产权保护和促进工作中的业绩成果作为相关专业技术职称评审和岗位聘用的重要条件。 -/
def norm_ac3a896e93af_26 : Norm := ⟨"省知识产权管理部门", "会同省人民政府人力资源和社会保障部门完善知识产权人才考核评价机制，将在知识产权保护和促进工作中的业绩成果作为相关专业技术职称评审和岗位聘用的重要条件", .require⟩
theorem cases_ac3a896e93af_26 : Cases norm_ac3a896e93af_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省人民政府市场监督管理（知识产权）部门应当会同有关部门对促进经济和社会发展做出突出贡献的优秀专利项目和发明人、设计人给予表彰奖励。 -/
def norm_ac3a896e93af_27 : Norm := ⟨"省人民政府市场监督管理（知识产权）部门", "会同有关部门对促进经济和社会发展做出突出贡献的优秀专利项目和发明人、设计人给予表彰奖励", .require⟩
theorem cases_ac3a896e93af_27 : Cases norm_ac3a896e93af_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上知识产权管理部门应当加强行政执法能力建设，健全执法机制，优化执法资源，推进跨区域、跨部门执法保护协作。 -/
def norm_ac3a896e93af_28 : Norm := ⟨"县级以上知识产权管理部门", "加强行政执法能力建设，健全执法机制，优化执法资源，推进跨区域、跨部门执法保护协作", .require⟩
theorem cases_ac3a896e93af_28 : Cases norm_ac3a896e93af_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上知识产权管理部门和有关部门应当对知识产权侵权集中领域和易发风险区域开展行政保护专项行动，按照各自职责依法查处知识产权违法行为。 -/
def norm_ac3a896e93af_29 : Norm := ⟨"县级以上知识产权管理部门和有关部门", "对知识产权侵权集中领域和易发风险区域开展行政保护专项行动，按照各自职责依法查处知识产权违法行为", .require⟩
theorem cases_ac3a896e93af_29 : Cases norm_ac3a896e93af_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上知识产权管理部门应当按照国家有关规定，开展知识产权侵权纠纷行政裁决。 -/
def norm_ac3a896e93af_30 : Norm := ⟨"县级以上知识产权管理部门", "按照国家有关规定，开展知识产权侵权纠纷行政裁决", .require⟩
theorem cases_ac3a896e93af_30 : Cases norm_ac3a896e93af_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上知识产权管理部门和有关部门应当加强知识产权保护的智能化建设，利用大数据、人工智能、区块链等技术创新保护方式。 -/
def norm_ac3a896e93af_31 : Norm := ⟨"县级以上知识产权管理部门和有关部门", "加强知识产权保护的智能化建设，利用大数据、人工智能、区块链等技术创新保护方式", .require⟩
theorem cases_ac3a896e93af_31 : Cases norm_ac3a896e93af_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　公安机关应当加大对知识产权犯罪行为打击力度，协同知识产权管理部门开展相关行政执法工作。 -/
def norm_ac3a896e93af_36 : Norm := ⟨"公安机关", "加大对知识产权犯罪行为打击力度，协同知识产权管理部门开展相关行政执法工作", .require⟩
theorem cases_ac3a896e93af_36 : Cases norm_ac3a896e93af_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上知识产权管理部门和有关部门应当按照各自职责，建立完善知识产权鉴定技术规范，指导知识产权鉴定机构加强知识产权鉴定专业化、规范化建设，为知识产权行政保护和司法保护提供专业技术支撑。 -/
def norm_ac3a896e93af_38 : Norm := ⟨"县级以上知识产权管理部门和有关部门", "按照各自职责，建立完善知识产权鉴定技术规范，指导知识产权鉴定机构加强知识产权鉴定专业化、规范化建设，为知识产权行政保护和司法保护提供专业技术支撑", .require⟩
theorem cases_ac3a896e93af_38 : Cases norm_ac3a896e93af_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上知识产权管理部门应当建立健全知识产权公共服务体系，组织制定知识产权公共服务事项清单、服务标准和办事指南，并向社会公布。 -/
def norm_ac3a896e93af_49 : Norm := ⟨"县级以上知识产权管理部门", "建立健全知识产权公共服务体系，组织制定知识产权公共服务事项清单、服务标准和办事指南，并向社会公布", .require⟩
theorem cases_ac3a896e93af_49 : Cases norm_ac3a896e93af_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　省人民政府市场监督管理（知识产权）部门应当会同有关部门建立健全专利导航机制，定期发布导航成果，为宏观决策、产业规划、企业经营和创新活动提供指引。 -/
def norm_ac3a896e93af_50 : Norm := ⟨"省人民政府市场监督管理（知识产权）部门", "会同有关部门建立健全专利导航机制，定期发布导航成果，为宏观决策、产业规划、企业经营和创新活动提供指引", .require⟩
theorem cases_ac3a896e93af_50 : Cases norm_ac3a896e93af_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上知识产权管理部门应当会同有关部门推进知识产权领域信用体系建设，建立健全知识产权信用分级分类监管机制，开展知识产权信用信息归集、信用评价和信用修复等工作，并依法实施守信激励和失信惩戒措施。 -/
def norm_ac3a896e93af_52 : Norm := ⟨"县级以上知识产权管理部门", "会同有关部门推进知识产权领域信用体系建设，建立健全知识产权信用分级分类监管机制，开展知识产权信用信息归集、信用评价和信用修复等工作，并依法实施守信激励和失信惩戒措施", .require⟩
theorem cases_ac3a896e93af_52 : Cases norm_ac3a896e93af_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　省知识产权管理部门应当建立健全知识产权预警机制，适时监测和通报重点产业知识产权发展、竞争态势等状况，及时发布风险预警提示信息，防范和化解知识产权风险。 -/
def norm_ac3a896e93af_53 : Norm := ⟨"省知识产权管理部门", "建立健全知识产权预警机制，适时监测和通报重点产业知识产权发展、竞争态势等状况，及时发布风险预警提示信息，防范和化解知识产权风险", .require⟩
theorem cases_ac3a896e93af_53 : Cases norm_ac3a896e93af_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上知识产权管理部门应当采取措施，促进知识产权服务机构发展，培育市场化、专业化、规范化知识产权服务机构。 -/
def norm_ac3a896e93af_55 : Norm := ⟨"县级以上知识产权管理部门", "采取措施，促进知识产权服务机构发展，培育市场化、专业化、规范化知识产权服务机构", .require⟩
theorem cases_ac3a896e93af_55 : Cases norm_ac3a896e93af_55 .aligned .opposed := obligation _ _

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
-/
/- 原文节选　第六条　各级人民政府应当加强对矿产资源的勘查、开采监督管理工作的领导。 -/
def norm_14d6367da2ce_6 : Norm := ⟨"各级人民政府", "加强对矿产资源的勘查、开采监督管理工作的领导", .require⟩
theorem cases_14d6367da2ce_6 : Cases norm_14d6367da2ce_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　探矿权人必须自领取勘查许可证之日起6个月内，根据批准的勘查作业区的范围进行施工。 -/
def norm_14d6367da2ce_15 : Norm := ⟨"探矿权人", "自领取勘查许可证之日起6个月内，根据批准的勘查作业区的范围进行施工", .require⟩
theorem cases_14d6367da2ce_15 : Cases norm_14d6367da2ce_15 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　任何单位和个人不得为非法采矿者提供勘查资料、电力和火工材料。 -/
def norm_14d6367da2ce_40 : Norm := ⟨"任何单位和个人", "为非法采矿者提供勘查资料、电力和火工材料", .forbid⟩
theorem cases_14d6367da2ce_40 : Cases norm_14d6367da2ce_40 .opposed .aligned := prohibition _ _

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
-/
/- 原文节选　第二条　县级以上人民政府应当将禁毒工作纳入当地国民经济和社会发展总体规划，并将禁毒经费列入本级财政预算，保障禁毒工作需要。 -/
def norm_d544f69c1a05_2 : Norm := ⟨"县级以上人民政府", "将禁毒工作纳入当地国民经济和社会发展总体规划，并将禁毒经费列入本级财政预算，保障禁毒工作需要", .require⟩
theorem cases_d544f69c1a05_2 : Cases norm_d544f69c1a05_2 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当加强禁毒宣传教育工作，创新禁毒宣传教育形式，普及毒品预防知识，实现禁毒宣传教育全覆盖，增强公民的禁毒意识，提高公民自觉抵制毒品的能力。 -/
def norm_d544f69c1a05_7 : Norm := ⟨"县级以上人民政府", "加强禁毒宣传教育工作，创新禁毒宣传教育形式，普及毒品预防知识，实现禁毒宣传教育全覆盖，增强公民的禁毒意识，提高公民自觉抵制毒品的能力", .require⟩
theorem cases_d544f69c1a05_7 : Cases norm_d544f69c1a05_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　教育行政部门和学校应当将禁毒知识纳入教育、教学内容，对学生进行禁毒宣传教育。 -/
def norm_d544f69c1a05_9 : Norm := ⟨"教育行政部门和学校", "将禁毒知识纳入教育、教学内容，对学生进行禁毒宣传教育", .require⟩
theorem cases_d544f69c1a05_9 : Cases norm_d544f69c1a05_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得使用网络制作、发布、传播、转载、链接有关吸毒、制毒、贩毒的方法以及技术、工艺、经验、工具等涉毒违法信息。 -/
def norm_d544f69c1a05_18 : Norm := ⟨"任何单位和个人", "使用网络制作、发布、传播、转载、链接有关吸毒、制毒、贩毒的方法以及技术、工艺、经验、工具等涉毒违法信息", .forbid⟩
theorem cases_d544f69c1a05_18 : Cases norm_d544f69c1a05_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　公安机关应当对吸毒人员进行登记，实行动态管控。 -/
def norm_d544f69c1a05_23 : Norm := ⟨"公安机关", "对吸毒人员进行登记，实行动态管控", .require⟩
theorem cases_d544f69c1a05_23 : Cases norm_d544f69c1a05_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上禁毒委员会应当加强禁毒工作信息化建设，建立禁毒信息综合管理平台，开展毒品监测和禁毒信息的收集、分析、使用、交流工作。 -/
def norm_d544f69c1a05_31 : Norm := ⟨"县级以上禁毒委员会", "加强禁毒工作信息化建设，建立禁毒信息综合管理平台，开展毒品监测和禁毒信息的收集、分析、使用、交流工作", .require⟩
theorem cases_d544f69c1a05_31 : Cases norm_d544f69c1a05_31 .aligned .opposed := obligation _ _

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
-/
/- 原文节选　第五条　省人民政府应当聚焦发展需求制定省科学技术发展规划，明确科学技术发展目标，完善促进科学技术进步的制度体系，引导和统筹科技发展布局、资源配置和政策制定。 -/
def norm_513a1b55672b_5 : Norm := ⟨"省人民政府", "聚焦发展需求制定省科学技术发展规划，明确科学技术发展目标，完善促进科学技术进步的制度体系，引导和统筹科技发展布局、资源配置和政策制定", .require⟩
theorem cases_513a1b55672b_5 : Cases norm_513a1b55672b_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当提高科技安全治理能力，健全预防和化解科技安全风险的制度机制，加强科学技术研究、开发与应用活动的安全管理，强化科技伦理治理和科研诚信建设。 -/
def norm_513a1b55672b_7 : Norm := ⟨"县级以上人民政府", "提高科技安全治理能力，健全预防和化解科技安全风险的制度机制，加强科学技术研究、开发与应用活动的安全管理，强化科技伦理治理和科研诚信建设", .require⟩
theorem cases_513a1b55672b_7 : Cases norm_513a1b55672b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府应当建立稳定的财政投入机制，支持基础研究。 -/
def norm_513a1b55672b_14 : Norm := ⟨"省人民政府", "建立稳定的财政投入机制，支持基础研究", .require⟩
theorem cases_513a1b55672b_14 : Cases norm_513a1b55672b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府及其有关部门应当立足本地资源优势或者独特技术优势，结合产业发展以及市场需求，推动应用研究与基础研究有效衔接，鼓励以应用研究带动基础研究，从基础前沿、重大关键共性技术到应用示范进行全链条创新设计、一体化组织实施，促进基础研究与应用研究、成果转化融通发展。 -/
def norm_513a1b55672b_19 : Norm := ⟨"县级以上人民政府及其有关部门", "立足本地资源优势或者独特技术优势，结合产业发展以及市场需求，推动应用研究与基础研究有效衔接，鼓励以应用研究带动基础研究，从基础前沿、重大关键共性技术到应用示范进行全链条创新设计、一体化组织实施，促进基础研究与应用研究、成果转化融通发展", .require⟩
theorem cases_513a1b55672b_19 : Cases norm_513a1b55672b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当支持新技术的应用场景建设。 -/
def norm_513a1b55672b_23 : Norm := ⟨"县级以上人民政府", "支持新技术的应用场景建设", .require⟩
theorem cases_513a1b55672b_23 : Cases norm_513a1b55672b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当培育和发展统一开放、互联互通、竞争有序的技术市场，鼓励创办从事技术评估、技术经纪和创新创业服务等活动的中介服务机构，引导建立社会化、专业化、网络化、信息化和智能化的技术交易服务和创新创业服务体系，推动科技成果的应用和推广。 -/
def norm_513a1b55672b_26 : Norm := ⟨"县级以上人民政府", "培育和发展统一开放、互联互通、竞争有序的技术市场，鼓励创办从事技术评估、技术经纪和创新创业服务等活动的中介服务机构，引导建立社会化、专业化、网络化、信息化和智能化的技术交易服务和创新创业服务体系，推动科技成果的应用和推广", .require⟩
theorem cases_513a1b55672b_26 : Cases norm_513a1b55672b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当创造公平竞争的市场环境，强化企业创新主体地位，促进各类创新要素向企业聚集，形成以企业为主体、市场为导向、产学研深度融合的技术创新体系。 -/
def norm_513a1b55672b_27 : Norm := ⟨"县级以上人民政府", "创造公平竞争的市场环境，强化企业创新主体地位，促进各类创新要素向企业聚集，形成以企业为主体、市场为导向、产学研深度融合的技术创新体系", .require⟩
theorem cases_513a1b55672b_27 : Cases norm_513a1b55672b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当落实税收优惠等激励措施，鼓励企业加强原始创新，增加研究开发和技术创新的投入，提升企业自主创新能力和产品核心竞争力。 -/
def norm_513a1b55672b_29 : Norm := ⟨"县级以上人民政府", "落实税收优惠等激励措施，鼓励企业加强原始创新，增加研究开发和技术创新的投入，提升企业自主创新能力和产品核心竞争力", .require⟩
theorem cases_513a1b55672b_29 : Cases norm_513a1b55672b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府应当建立健全促进科技创新的多元化资金投入机制。 -/
def norm_513a1b55672b_30 : Norm := ⟨"省人民政府", "建立健全促进科技创新的多元化资金投入机制", .require⟩
theorem cases_513a1b55672b_30 : Cases norm_513a1b55672b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　国有企业应当建立健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制。 -/
def norm_513a1b55672b_34 : Norm := ⟨"国有企业", "建立健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制", .require⟩
theorem cases_513a1b55672b_34 : Cases norm_513a1b55672b_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府应当制定产业、财政、金融、能源、环境保护和应对气候变化等政策，引导企业积极研究开发新技术、新产品、新工艺，加快技术改造和设备更新，按照有关规定淘汰技术落后的设备、工艺，停止生产技术落后的产品。 -/
def norm_513a1b55672b_35 : Norm := ⟨"省人民政府", "制定产业、财政、金融、能源、环境保护和应对气候变化等政策，引导企业积极研究开发新技术、新产品、新工艺，加快技术改造和设备更新，按照有关规定淘汰技术落后的设备、工艺，停止生产技术落后的产品", .require⟩
theorem cases_513a1b55672b_35 : Cases norm_513a1b55672b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府及其有关部门应当按照有关规定在资金、税费、职称评定等方面支持发展新型研究开发机构等新型创新主体，引导新型创新主体聚焦科学研究、技术创新和研发服务。 -/
def norm_513a1b55672b_39 : Norm := ⟨"县级以上人民政府及其有关部门", "按照有关规定在资金、税费、职称评定等方面支持发展新型研究开发机构等新型创新主体，引导新型创新主体聚焦科学研究、技术创新和研发服务", .require⟩
theorem cases_513a1b55672b_39 : Cases norm_513a1b55672b_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府及其有关部门应当完善科学技术人才教育培养机制，鼓励围绕本省特色产业，发挥吉林地缘优势、科教优势、人才优势，打造创新型人才培养平台，加强科学技术人才队伍建设，建立和完善人才培养、选拔、激励、保障制度。 -/
def norm_513a1b55672b_44 : Norm := ⟨"县级以上人民政府及其有关部门", "完善科学技术人才教育培养机制，鼓励围绕本省特色产业，发挥吉林地缘优势、科教优势、人才优势，打造创新型人才培养平台，加强科学技术人才队伍建设，建立和完善人才培养、选拔、激励、保障制度", .require⟩
theorem cases_513a1b55672b_44 : Cases norm_513a1b55672b_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当根据产业发展需要，加强高层次科学技术人才引进工作，对高层次紧缺科学技术人才建立绿色通道机制。 -/
def norm_513a1b55672b_45 : Norm := ⟨"县级以上人民政府", "根据产业发展需要，加强高层次科学技术人才引进工作，对高层次紧缺科学技术人才建立绿色通道机制", .require⟩
theorem cases_513a1b55672b_45 : Cases norm_513a1b55672b_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　科学技术人员应当大力弘扬爱国、创新、求实、奉献、协同、育人的科学家精神，坚守工匠精神，在各类科学技术活动中遵守学术和伦理规范，恪守职业道德，诚实守信。 -/
def norm_513a1b55672b_51 : Norm := ⟨"科学技术人员", "大力弘扬爱国、创新、求实、奉献、协同、育人的科学家精神，坚守工匠精神，在各类科学技术活动中遵守学术和伦理规范，恪守职业道德，诚实守信", .require⟩
theorem cases_513a1b55672b_51 : Cases norm_513a1b55672b_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　省人民政府应当完善省内区域科技创新体系，推动省内各区域创新协同联动发展，开展创新型省份建设。 -/
def norm_513a1b55672b_52 : Norm := ⟨"省人民政府", "完善省内区域科技创新体系，推动省内各区域创新协同联动发展，开展创新型省份建设", .require⟩
theorem cases_513a1b55672b_52 : Cases norm_513a1b55672b_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　省人民政府应当完善开放包容、互惠共享的国际科技合作与交流机制。 -/
def norm_513a1b55672b_55 : Norm := ⟨"省人民政府", "完善开放包容、互惠共享的国际科技合作与交流机制", .require⟩
theorem cases_513a1b55672b_55 : Cases norm_513a1b55672b_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当建立健全以财政投入为引导、企业投入为主体、社会资金参与的科学技术经费投入体系，拓宽科学技术经费投入渠道，逐步提高科学技术经费投入的总体水平。 -/
def norm_513a1b55672b_57 : Norm := ⟨"县级以上人民政府", "建立健全以财政投入为引导、企业投入为主体、社会资金参与的科学技术经费投入体系，拓宽科学技术经费投入渠道，逐步提高科学技术经费投入的总体水平", .require⟩
theorem cases_513a1b55672b_57 : Cases norm_513a1b55672b_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　县级以上人民政府应当鼓励金融机构采用知识产权质押、预期收益质押、股权质押等融资方式，加强对科技创新的信贷、投资等方面的支持，加强对重大科技任务和科技型中小企业的金融支持。 -/
def norm_513a1b55672b_59 : Norm := ⟨"县级以上人民政府", "鼓励金融机构采用知识产权质押、预期收益质押、股权质押等融资方式，加强对科技创新的信贷、投资等方面的支持，加强对重大科技任务和科技型中小企业的金融支持", .require⟩
theorem cases_513a1b55672b_59 : Cases norm_513a1b55672b_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　省人民政府科学技术主管部门应当开展对以财政性资金为主购置的大型科学仪器、设备的联合评议工作。 -/
def norm_513a1b55672b_61 : Norm := ⟨"省人民政府科学技术主管部门", "开展对以财政性资金为主购置的大型科学仪器、设备的联合评议工作", .require⟩
theorem cases_513a1b55672b_61 : Cases norm_513a1b55672b_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上人民政府及其有关部门和用人单位应当采取多项措施保障科学技术人员的生活条件，按照有关规定提升科技人才就医服务水平，为科学技术人员潜心科研创造良好条件，保障科学技术人员投入科技创新和研究开发活动，充分发挥科学技术人员的作用。 -/
def norm_513a1b55672b_64 : Norm := ⟨"县级以上人民政府及其有关部门和用人单位", "采取多项措施保障科学技术人员的生活条件，按照有关规定提升科技人才就医服务水平，为科学技术人员潜心科研创造良好条件，保障科学技术人员投入科技创新和研究开发活动，充分发挥科学技术人员的作用", .require⟩
theorem cases_513a1b55672b_64 : Cases norm_513a1b55672b_64 .aligned .opposed := obligation _ _

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
-/
/- 原文节选　第四条　县级以上人民政府应当按照粮食安全党政同责的要求，承担保障本行政区域粮食安全的具体责任，加强对粮食流通工作的领导，研究解决粮食流通重大问题，落实粮食流通管理制度和宏观调控政策，健全现代粮食仓储、物流和应急保障设施体系，促进粮食有序流通，提升粮食流通服务水平，推进粮食产业高质量发展。 -/
def norm_48e77c1b2f4f_4 : Norm := ⟨"县级以上人民政府", "按照粮食安全党政同责的要求，承担保障本行政区域粮食安全的具体责任，加强对粮食流通工作的领导，研究解决粮食流通重大问题，落实粮食流通管理制度和宏观调控政策，健全现代粮食仓储、物流和应急保障设施体系，促进粮食有序流通，提升粮食流通服务水平，推进粮食产业高质量发展", .require⟩
theorem cases_48e77c1b2f4f_4 : Cases norm_48e77c1b2f4f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立粮食流通安全风险评估机制，每年向上一级人民政府报告本行政区域粮食流通、储备、供应等情况以及评估结果。 -/
def norm_48e77c1b2f4f_6 : Norm := ⟨"县级以上人民政府", "建立粮食流通安全风险评估机制，每年向上一级人民政府报告本行政区域粮食流通、储备、供应等情况以及评估结果", .require⟩
theorem cases_48e77c1b2f4f_6 : Cases norm_48e77c1b2f4f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及有关部门应当采取多种形式加强粮食安全宣传教育，提升全社会粮食安全意识，引导形成爱惜粮食、节约粮食的良好风尚。 -/
def norm_48e77c1b2f4f_7 : Norm := ⟨"县级以上人民政府及有关部门", "采取多种形式加强粮食安全宣传教育，提升全社会粮食安全意识，引导形成爱惜粮食、节约粮食的良好风尚", .require⟩
theorem cases_48e77c1b2f4f_7 : Cases norm_48e77c1b2f4f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　粮食收购企业应当向收购地的县级人民政府粮食和储备主管部门定期报告粮食收购数量等有关情况。 -/
def norm_48e77c1b2f4f_10 : Norm := ⟨"粮食收购企业", "向收购地的县级人民政府粮食和储备主管部门定期报告粮食收购数量等有关情况", .require⟩
theorem cases_48e77c1b2f4f_10 : Cases norm_48e77c1b2f4f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府粮食和储备主管部门应当建立粮食经营者信用档案，加强对粮食经营者信用信息采集，记录日常监督检查结果、违法行为查处情况，并依法向社会公示。 -/
def norm_48e77c1b2f4f_17 : Norm := ⟨"县级以上人民政府粮食和储备主管部门", "建立粮食经营者信用档案，加强对粮食经营者信用信息采集，记录日常监督检查结果、违法行为查处情况，并依法向社会公示", .require⟩
theorem cases_48e77c1b2f4f_17 : Cases norm_48e77c1b2f4f_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府粮食和储备主管部门应当加强政策解读和宣传，为粮食经营者提供粮食市场信息、储粮技术指导以及搭建粮食购销平台等服务。 -/
def norm_48e77c1b2f4f_19 : Norm := ⟨"县级以上人民政府粮食和储备主管部门", "加强政策解读和宣传，为粮食经营者提供粮食市场信息、储粮技术指导以及搭建粮食购销平台等服务", .require⟩
theorem cases_48e77c1b2f4f_19 : Cases norm_48e77c1b2f4f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当建立用于调节全省粮食供求、稳定粮食市场，以及应对重大自然灾害或者其他突发事件等情况的省级粮食储备制度，规范省级储备粮的计划、储存、轮换、动用及相关管理和监督等活动。 -/
def norm_48e77c1b2f4f_20 : Norm := ⟨"省人民政府", "建立用于调节全省粮食供求、稳定粮食市场，以及应对重大自然灾害或者其他突发事件等情况的省级粮食储备制度，规范省级储备粮的计划、储存、轮换、动用及相关管理和监督等活动", .require⟩
theorem cases_48e77c1b2f4f_20 : Cases norm_48e77c1b2f4f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当根据本行政区域实际情况，指导规模以上粮食加工企业建立企业社会责任储备，鼓励家庭农场、农民专业合作社、农业产业化龙头企业自主储粮。 -/
def norm_48e77c1b2f4f_24 : Norm := ⟨"县级以上人民政府", "根据本行政区域实际情况，指导规模以上粮食加工企业建立企业社会责任储备，鼓励家庭农场、农民专业合作社、农业产业化龙头企业自主储粮", .require⟩
theorem cases_48e77c1b2f4f_24 : Cases norm_48e77c1b2f4f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府粮食和储备主管部门应当会同有关部门落实应急粮源及其仓储、加工、运输和供应等应急保障措施，加强应急保障能力建设。 -/
def norm_48e77c1b2f4f_29 : Norm := ⟨"县级以上人民政府粮食和储备主管部门", "会同有关部门落实应急粮源及其仓储、加工、运输和供应等应急保障措施，加强应急保障能力建设", .require⟩
theorem cases_48e77c1b2f4f_29 : Cases norm_48e77c1b2f4f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府应当建立粮食收购保障制度，按照国家规定实施政策性收储。 -/
def norm_48e77c1b2f4f_30 : Norm := ⟨"省人民政府", "建立粮食收购保障制度，按照国家规定实施政策性收储", .require⟩
theorem cases_48e77c1b2f4f_30 : Cases norm_48e77c1b2f4f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强对粮食仓储、物流等粮食流通基础设施的建设和保护，组织建设与本行政区域粮食收储规模和保障供应要求相匹配，布局合理、功能齐全的粮食流通基础设施，并引导社会资本投入粮食流通基础设施建设。 -/
def norm_48e77c1b2f4f_32 : Norm := ⟨"县级以上人民政府", "加强对粮食仓储、物流等粮食流通基础设施的建设和保护，组织建设与本行政区域粮食收储规模和保障供应要求相匹配，布局合理、功能齐全的粮食流通基础设施，并引导社会资本投入粮食流通基础设施建设", .require⟩
theorem cases_48e77c1b2f4f_32 : Cases norm_48e77c1b2f4f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当建立粮食产业科技创新和成果转化促进机制，加大机械装备、加工转化等领域的科技投入与推广应用，提高自主创新能力。 -/
def norm_48e77c1b2f4f_33 : Norm := ⟨"县级以上人民政府", "建立粮食产业科技创新和成果转化促进机制，加大机械装备、加工转化等领域的科技投入与推广应用，提高自主创新能力", .require⟩
theorem cases_48e77c1b2f4f_33 : Cases norm_48e77c1b2f4f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当支持粮食经营企业通过基地建设、订单种植、订单收购和营销服务等方式，与农户以及家庭农场、农民专业合作社等新型农业经营主体建立利益联结机制，促进产业增效、农民增收。 -/
def norm_48e77c1b2f4f_34 : Norm := ⟨"县级以上人民政府", "支持粮食经营企业通过基地建设、订单种植、订单收购和营销服务等方式，与农户以及家庭农场、农民专业合作社等新型农业经营主体建立利益联结机制，促进产业增效、农民增收", .require⟩
theorem cases_48e77c1b2f4f_34 : Cases norm_48e77c1b2f4f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当支持特色粮食基地建设，推进粮食区域公用品牌建设，强化粮食产品商标和地理标志商标保护，推进粮食产品质量追溯管理，提升产品市场竞争力。 -/
def norm_48e77c1b2f4f_36 : Norm := ⟨"县级以上人民政府", "支持特色粮食基地建设，推进粮食区域公用品牌建设，强化粮食产品商标和地理标志商标保护，推进粮食产品质量追溯管理，提升产品市场竞争力", .require⟩
theorem cases_48e77c1b2f4f_36 : Cases norm_48e77c1b2f4f_36 .aligned .opposed := obligation _ _

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
-/
/- 原文节选　第十三条　县级以上红色资源管理部门应当定期组织开展红色资源专项调查和征集工作，进行记录、整理、建档，并将调查征集结果报同级红色资源保护传承联席会议办事机构。 -/
def norm_72d025b3457e_13 : Norm := ⟨"县级以上红色资源管理部门", "定期组织开展红色资源专项调查和征集工作，进行记录、整理、建档，并将调查征集结果报同级红色资源保护传承联席会议办事机构", .require⟩
theorem cases_72d025b3457e_13 : Cases norm_72d025b3457e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当根据不可移动红色资源的规模、内容、周边环境的历史和现实情况，依法合理划定保护范围并向社会公布。 -/
def norm_72d025b3457e_19 : Norm := ⟨"县级以上人民政府", "根据不可移动红色资源的规模、内容、周边环境的历史和现实情况，依法合理划定保护范围并向社会公布", .require⟩
theorem cases_72d025b3457e_19 : Cases norm_72d025b3457e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当支持对有重要影响的小说、戏剧、歌曲、影视等文学、艺术作品，重要红色史实、事迹、口述记忆、民间故事、曲艺说唱等非物质红色资源的抢救性收集、保存和版权保护，并确保其真实性、整体性和传承性。 -/
def norm_72d025b3457e_23 : Norm := ⟨"县级以上人民政府", "支持对有重要影响的小说、戏剧、歌曲、影视等文学、艺术作品，重要红色史实、事迹、口述记忆、民间故事、曲艺说唱等非物质红色资源的抢救性收集、保存和版权保护，并确保其真实性、整体性和传承性", .require⟩
theorem cases_72d025b3457e_23 : Cases norm_72d025b3457e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府和红色资源管理部门应当对存在坍塌、损坏、灭失等重大安全隐患的红色资源，及时组织进行抢救性保护和修复。 -/
def norm_72d025b3457e_29 : Norm := ⟨"县级以上人民政府和红色资源管理部门", "对存在坍塌、损坏、灭失等重大安全隐患的红色资源，及时组织进行抢救性保护和修复", .require⟩
theorem cases_72d025b3457e_29 : Cases norm_72d025b3457e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当充分发挥本地红色资源特色优势，大力弘扬以伟大建党精神为源头的中国共产党人精神谱系，推动东北抗联精神、抗美援朝精神等党的宝贵革命精神的传承弘扬，深化红色资源价值挖掘阐释传播，打造具有影响力和本地特色的红色文化品牌。 -/
def norm_72d025b3457e_31 : Norm := ⟨"县级以上人民政府", "充分发挥本地红色资源特色优势，大力弘扬以伟大建党精神为源头的中国共产党人精神谱系，推动东北抗联精神、抗美援朝精神等党的宝贵革命精神的传承弘扬，深化红色资源价值挖掘阐释传播，打造具有影响力和本地特色的红色文化品牌", .require⟩
theorem cases_72d025b3457e_31 : Cases norm_72d025b3457e_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当加强对红色资源的宣传。 -/
def norm_72d025b3457e_37 : Norm := ⟨"各级人民政府", "加强对红色资源的宣传", .require⟩
theorem cases_72d025b3457e_37 : Cases norm_72d025b3457e_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当依托红色资源发展红色旅游，推进红色旅游与相关产业融合发展，培育红色旅游景区，开发红色旅游线路，举办红色旅游节事活动，打造具有地方特色的红色旅游品牌。 -/
def norm_72d025b3457e_40 : Norm := ⟨"县级以上人民政府", "依托红色资源发展红色旅游，推进红色旅游与相关产业融合发展，培育红色旅游景区，开发红色旅游线路，举办红色旅游节事活动，打造具有地方特色的红色旅游品牌", .require⟩
theorem cases_72d025b3457e_40 : Cases norm_72d025b3457e_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府及有关部门应当加强对工业遗产的保护、开发和利用。 -/
def norm_72d025b3457e_41 : Norm := ⟨"县级以上人民政府及有关部门", "加强对工业遗产的保护、开发和利用", .require⟩
theorem cases_72d025b3457e_41 : Cases norm_72d025b3457e_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人民政府应当完善扶持政策，推动红色资源保护利用与特色乡镇建设、传统村落保护相结合，助力乡村振兴。 -/
def norm_72d025b3457e_43 : Norm := ⟨"省人民政府", "完善扶持政策，推动红色资源保护利用与特色乡镇建设、传统村落保护相结合，助力乡村振兴", .require⟩
theorem cases_72d025b3457e_43 : Cases norm_72d025b3457e_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当加强省际、市际、县际交流合作，共同开展红色资源研究、文艺创作、馆际交流、红色旅游等活动，推动红色资源保护传承协同发展。 -/
def norm_72d025b3457e_44 : Norm := ⟨"县级以上人民政府", "加强省际、市际、县际交流合作，共同开展红色资源研究、文艺创作、馆际交流、红色旅游等活动，推动红色资源保护传承协同发展", .require⟩
theorem cases_72d025b3457e_44 : Cases norm_72d025b3457e_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当将红色资源保护传承所需经费列入本级财政预算。 -/
def norm_72d025b3457e_45 : Norm := ⟨"县级以上人民政府", "将红色资源保护传承所需经费列入本级财政预算", .require⟩
theorem cases_72d025b3457e_45 : Cases norm_72d025b3457e_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府及有关部门应当根据红色资源保护传承的需要，加强专业人员培养和队伍建设，通过开展业务培训、举办比赛等多种方式，提高有关人员专业素养和服务能力。 -/
def norm_72d025b3457e_46 : Norm := ⟨"县级以上人民政府及有关部门", "根据红色资源保护传承的需要，加强专业人员培养和队伍建设，通过开展业务培训、举办比赛等多种方式，提高有关人员专业素养和服务能力", .require⟩
theorem cases_72d025b3457e_46 : Cases norm_72d025b3457e_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　省人民政府应当建立统一的红色资源数据库。 -/
def norm_72d025b3457e_47 : Norm := ⟨"省人民政府", "建立统一的红色资源数据库", .require⟩
theorem cases_72d025b3457e_47 : Cases norm_72d025b3457e_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当建立红色资源保护传承监督检查机制，依法对有关部门履行职责情况开展监督检查。 -/
def norm_72d025b3457e_48 : Norm := ⟨"县级以上人民政府", "建立红色资源保护传承监督检查机制，依法对有关部门履行职责情况开展监督检查", .require⟩
theorem cases_72d025b3457e_48 : Cases norm_72d025b3457e_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　检察机关应当依法在红色资源保护传承有关领域开展公益诉讼。 -/
def norm_72d025b3457e_50 : Norm := ⟨"检察机关", "依法在红色资源保护传承有关领域开展公益诉讼", .require⟩
theorem cases_72d025b3457e_50 : Cases norm_72d025b3457e_50 .aligned .opposed := obligation _ _

end LocalLaw.Duty

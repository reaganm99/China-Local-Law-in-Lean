import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
-/
/- 原文节选　第六条　县级以上地方人民政府应当将未成年人保护工作纳入国民经济和社会发展规划，相关经费纳入本级政府预算。 -/
def norm_fc14fff78fca_6 : Norm := ⟨"县级以上地方人民政府", "将未成年人保护工作纳入国民经济和社会发展规划，相关经费纳入本级政府预算", .require⟩
theorem cases_fc14fff78fca_6 : Cases norm_fc14fff78fca_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　地方各级人民政府应当重视和加强未成年人保护工作。 -/
def norm_fc14fff78fca_7 : Norm := ⟨"地方各级人民政府", "重视和加强未成年人保护工作", .require⟩
theorem cases_fc14fff78fca_7 : Cases norm_fc14fff78fca_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上地方人民政府及其民政部门应当根据需要设立未成年人救助保护机构。 -/
def norm_fc14fff78fca_9 : Norm := ⟨"县级以上地方人民政府及其民政部门", "根据需要设立未成年人救助保护机构", .require⟩
theorem cases_fc14fff78fca_9 : Cases norm_fc14fff78fca_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　学校应当全面贯彻国家教育方针，落实立德树人根本任务，遵循教育规律和未成年学生的身心发展规律，提高未成年学生的思想道德、科学文化和健康素质，培养未成年学生认知能力、协作能力、创新能力和实践能力，促进未成年学生全面发展。 -/
def norm_fc14fff78fca_28 : Norm := ⟨"学校", "全面贯彻国家教育方针，落实立德树人根本任务，遵循教育规律和未成年学生的身心发展规律，提高未成年学生的思想道德、科学文化和健康素质，培养未成年学生认知能力、协作能力、创新能力和实践能力，促进未成年学生全面发展", .require⟩
theorem cases_fc14fff78fca_28 : Cases norm_fc14fff78fca_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　学校应当关心、爱护未成年学生，平等保护未成年学生的合法权益。 -/
def norm_fc14fff78fca_30 : Norm := ⟨"学校", "关心、爱护未成年学生，平等保护未成年学生的合法权益", .require⟩
theorem cases_fc14fff78fca_30 : Cases norm_fc14fff78fca_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　学校应当发挥指导作用，建立家庭教育指导制度，健全家访制度，设立家长学校，运用家校沟通联络平台，为未成年学生父母或者其他监护人提供家庭教育指导。 -/
def norm_fc14fff78fca_31 : Norm := ⟨"学校", "发挥指导作用，建立家庭教育指导制度，健全家访制度，设立家长学校，运用家校沟通联络平台，为未成年学生父母或者其他监护人提供家庭教育指导", .require⟩
theorem cases_fc14fff78fca_31 : Cases norm_fc14fff78fca_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　学校应当根据未成年学生身心发展特点，进行社会生活指导、心理健康辅导、安全教育、青春期教育和生命教育，提高抗挫折与抗压能力。 -/
def norm_fc14fff78fca_32 : Norm := ⟨"学校", "根据未成年学生身心发展特点，进行社会生活指导、心理健康辅导、安全教育、青春期教育和生命教育，提高抗挫折与抗压能力", .require⟩
theorem cases_fc14fff78fca_32 : Cases norm_fc14fff78fca_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　学校应当与未成年学生的父母或者其他监护人互相配合，合理安排未成年学生的学习时间，保障其休息、娱乐、体育锻炼、课外活动和社会实践的时间，保障每天不少于一小时的校内体育活动。 -/
def norm_fc14fff78fca_33 : Norm := ⟨"学校", "与未成年学生的父母或者其他监护人互相配合，合理安排未成年学生的学习时间，保障其休息、娱乐、体育锻炼、课外活动和社会实践的时间，保障每天不少于一小时的校内体育活动", .require⟩
theorem cases_fc14fff78fca_33 : Cases norm_fc14fff78fca_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　学校应当建立学生欺凌防控工作制度，对教职员工、学生等开展防治学生欺凌的教育和培训，并公布举报、求助渠道。 -/
def norm_fc14fff78fca_38 : Norm := ⟨"学校", "建立学生欺凌防控工作制度，对教职员工、学生等开展防治学生欺凌的教育和培训，并公布举报、求助渠道", .require⟩
theorem cases_fc14fff78fca_38 : Cases norm_fc14fff78fca_38 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　地方各级人民政府应当引导、鼓励网络建设、运营、服务等相关行业制定关于未成年人网络保护的行业自律规范，鼓励和支持有利于未成年人健康成长的网络内容的创作与传播，鼓励和支持专门以未成年人为服务对象、适合未成年人身心健康特点的网络技术、产品、服务的研发、生产和使用。 -/
def norm_fc14fff78fca_61 : Norm := ⟨"地方各级人民政府", "引导、鼓励网络建设、运营、服务等相关行业制定关于未成年人网络保护的行业自律规范，鼓励和支持有利于未成年人健康成长的网络内容的创作与传播，鼓励和支持专门以未成年人为服务对象、适合未成年人身心健康特点的网络技术、产品、服务的研发、生产和使用", .require⟩
theorem cases_fc14fff78fca_61 : Cases norm_fc14fff78fca_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　学校应当将安全和合理使用网络纳入信息技术课程体系，配备专门教师，对未成年学生进行网络安全、网络文明和防止沉迷网络的教育，预防和干预未成年学生沉迷网络。 -/
def norm_fc14fff78fca_65 : Norm := ⟨"学校", "将安全和合理使用网络纳入信息技术课程体系，配备专门教师，对未成年学生进行网络安全、网络文明和防止沉迷网络的教育，预防和干预未成年学生沉迷网络", .require⟩
theorem cases_fc14fff78fca_65 : Cases norm_fc14fff78fca_65 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　地方各级人民政府应当将家庭教育指导服务纳入城乡公共服务体系，建立家长学校总校及指导服务站（点），并提供相应的工作条件保障，组织开展家庭教育知识宣传和指导服务。 -/
def norm_fc14fff78fca_71 : Norm := ⟨"地方各级人民政府", "将家庭教育指导服务纳入城乡公共服务体系，建立家长学校总校及指导服务站（点），并提供相应的工作条件保障，组织开展家庭教育知识宣传和指导服务", .require⟩
theorem cases_fc14fff78fca_71 : Cases norm_fc14fff78fca_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　地方各级人民政府应当建立和改善适合未成年人的活动场所和设施，支持公益性未成年人活动场所建设和运行，鼓励社会力量兴办适合未成年人的活动场所和设施。 -/
def norm_fc14fff78fca_72 : Norm := ⟨"地方各级人民政府", "建立和改善适合未成年人的活动场所和设施，支持公益性未成年人活动场所建设和运行，鼓励社会力量兴办适合未成年人的活动场所和设施", .require⟩
theorem cases_fc14fff78fca_72 : Cases norm_fc14fff78fca_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　教育行政部门应当加强未成年人的心理健康教育，建立未成年人心理问题的早期发现和及时干预机制。 -/
def norm_fc14fff78fca_74 : Norm := ⟨"教育行政部门", "加强未成年人的心理健康教育，建立未成年人心理问题的早期发现和及时干预机制", .require⟩
theorem cases_fc14fff78fca_74 : Cases norm_fc14fff78fca_74 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　新闻出版主管部门应当加强对图书、报刊、音像制品、电子出版物等文化产品的监督管理，依法严厉查处危害未成年人身心健康的文化产品。 -/
def norm_fc14fff78fca_76 : Norm := ⟨"新闻出版主管部门", "加强对图书、报刊、音像制品、电子出版物等文化产品的监督管理，依法严厉查处危害未成年人身心健康的文化产品", .require⟩
theorem cases_fc14fff78fca_76 : Cases norm_fc14fff78fca_76 .aligned .opposed := obligation _ _

/- 原文节选　第七十九条　公安机关和其他有关部门应当加强学校、幼儿园等未成年人集中聚散场所周边的道路交通安全管理，根据道路交通管理实际，设置禁停、警告、让行、限速等标志标线和其他必要的交通安全设施。 -/
def norm_fc14fff78fca_79 : Norm := ⟨"公安机关和其他有关部门", "加强学校、幼儿园等未成年人集中聚散场所周边的道路交通安全管理，根据道路交通管理实际，设置禁停、警告、让行、限速等标志标线和其他必要的交通安全设施", .require⟩
theorem cases_fc14fff78fca_79 : Cases norm_fc14fff78fca_79 .aligned .opposed := obligation _ _

/- 原文节选　第八十六条　地方各级人民政府及其有关部门应当加强对孤儿、留守未成年人、困境未成年人、残疾未成年人等特殊困难未成年人的关爱保障工作，依法依规保障其基本生活、教育、安全、医疗、康复、住房等方面权利，为其提供良好的学习成长环境。 -/
def norm_fc14fff78fca_86 : Norm := ⟨"地方各级人民政府及其有关部门", "加强对孤儿、留守未成年人、困境未成年人、残疾未成年人等特殊困难未成年人的关爱保障工作，依法依规保障其基本生活、教育、安全、医疗、康复、住房等方面权利，为其提供良好的学习成长环境", .require⟩
theorem cases_fc14fff78fca_86 : Cases norm_fc14fff78fca_86 .aligned .opposed := obligation _ _

/- 原文节选　第九十五条　地方各级人民政府应当保障未成年人受教育的权利，并采取措施保障留守未成年人、困境未成年人、残疾未成年人接受义务教育。 -/
def norm_fc14fff78fca_95 : Norm := ⟨"地方各级人民政府", "保障未成年人受教育的权利，并采取措施保障留守未成年人、困境未成年人、残疾未成年人接受义务教育", .require⟩
theorem cases_fc14fff78fca_95 : Cases norm_fc14fff78fca_95 .aligned .opposed := obligation _ _

/- 原文节选　第九十六条　民政部门应当会同相关部门加强对丧失父母的孤儿的保障，妥善安置孤儿，落实其基本生活保障、医疗和康复保障、教育保障以及成年后就业创业扶持和住房保障等制度，维护孤儿合法权益。 -/
def norm_fc14fff78fca_96 : Norm := ⟨"民政部门", "会同相关部门加强对丧失父母的孤儿的保障，妥善安置孤儿，落实其基本生活保障、医疗和康复保障、教育保障以及成年后就业创业扶持和住房保障等制度，维护孤儿合法权益", .require⟩
theorem cases_fc14fff78fca_96 : Cases norm_fc14fff78fca_96 .aligned .opposed := obligation _ _

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
-/
/- 原文节选　第二条　村民委员会应当依照本条例规定的形式、内容、程序和时间实施村务公开。 -/
def norm_818dbe345820_2 : Norm := ⟨"村民委员会", "依照本条例规定的形式、内容、程序和时间实施村务公开", .require⟩
theorem cases_818dbe345820_2 : Cases norm_818dbe345820_2 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　村务公开监督小组及其成员应当遵守法律、法规，办事公道，热心为村民服务。 -/
def norm_818dbe345820_12 : Norm := ⟨"村务公开监督小组及其成员", "遵守法律、法规，办事公道，热心为村民服务", .require⟩
theorem cases_818dbe345820_12 : Cases norm_818dbe345820_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　村民委员会应当依法建立本村村务公开档案并妥善保管。 -/
def norm_818dbe345820_15 : Norm := ⟨"村民委员会", "依法建立本村村务公开档案并妥善保管", .require⟩
theorem cases_818dbe345820_15 : Cases norm_818dbe345820_15 .aligned .opposed := obligation _ _

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
-/
/- 原文节选　第四十一条　村民委员会及其成员应当接受村民监督。 -/
def norm_68b2532774be_41 : Norm := ⟨"村民委员会及其成员", "接受村民监督", .require⟩
theorem cases_68b2532774be_41 : Cases norm_68b2532774be_41 .aligned .opposed := obligation _ _

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
-/
/- 原文节选　第四条　县级以上地方人民政府应当将村镇供水纳入当地国民经济和社会发展规划，保障村镇供水需求。 -/
def norm_1bf635de57c3_4 : Norm := ⟨"县级以上地方人民政府", "将村镇供水纳入当地国民经济和社会发展规划，保障村镇供水需求", .require⟩
theorem cases_1bf635de57c3_4 : Cases norm_1bf635de57c3_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　地方各级人民政府及有关部门应当加强饮用水安全和环境卫生宣传工作，提高村镇居民的饮用水安全和健康意识。 -/
def norm_1bf635de57c3_7 : Norm := ⟨"地方各级人民政府及有关部门", "加强饮用水安全和环境卫生宣传工作，提高村镇居民的饮用水安全和健康意识", .require⟩
theorem cases_1bf635de57c3_7 : Cases norm_1bf635de57c3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　地方各级人民政府应当按照优先利用地表水、合理开采地下水以及优质水源优先保证饮用的原则配置供水资源。 -/
def norm_1bf635de57c3_15 : Norm := ⟨"地方各级人民政府", "按照优先利用地表水、合理开采地下水以及优质水源优先保证饮用的原则配置供水资源", .require⟩
theorem cases_1bf635de57c3_15 : Cases norm_1bf635de57c3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级人民政府应当在水源保护区边界设立明确的地理界标和明显的警示标志。 -/
def norm_1bf635de57c3_18 : Norm := ⟨"县级人民政府", "在水源保护区边界设立明确的地理界标和明显的警示标志", .require⟩
theorem cases_1bf635de57c3_18 : Cases norm_1bf635de57c3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上地方人民政府水行政主管部门应当建立供水水质监测中心，加强村镇供水水质监测，并定期发布村镇集中供水水质情况。 -/
def norm_1bf635de57c3_21 : Norm := ⟨"县级以上地方人民政府水行政主管部门", "建立供水水质监测中心，加强村镇供水水质监测，并定期发布村镇集中供水水质情况", .require⟩
theorem cases_1bf635de57c3_21 : Cases norm_1bf635de57c3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上地方人民政府水行政主管部门应当会同相关部门划定供水工程安全保护控制范围，经本级人民政府批准后公布。 -/
def norm_1bf635de57c3_24 : Norm := ⟨"县级以上地方人民政府水行政主管部门", "会同相关部门划定供水工程安全保护控制范围，经本级人民政府批准后公布", .require⟩
theorem cases_1bf635de57c3_24 : Cases norm_1bf635de57c3_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供水单位应当在供水工程及保护范围内设置标识，建立巡查制度。 -/
def norm_1bf635de57c3_25 : Norm := ⟨"供水单位", "在供水工程及保护范围内设置标识，建立巡查制度", .require⟩
theorem cases_1bf635de57c3_25 : Cases norm_1bf635de57c3_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　已在营运的供水单位不得擅自停止营运。 -/
def norm_1bf635de57c3_34 : Norm := ⟨"已在营运的供水单位", "擅自停止营运", .forbid⟩
theorem cases_1bf635de57c3_34 : Cases norm_1bf635de57c3_34 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　县级以上地方人民政府水行政主管部门应当制订村镇供水应急预案，并报上级水行政主管部门备案。 -/
def norm_1bf635de57c3_36 : Norm := ⟨"县级以上地方人民政府水行政主管部门", "制订村镇供水应急预案，并报上级水行政主管部门备案", .require⟩
theorem cases_1bf635de57c3_36 : Cases norm_1bf635de57c3_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　供水单位应当对生活特殊困难农村居民在供水价格上给予一定优惠，县级人民政府给予适当补助。 -/
def norm_1bf635de57c3_43 : Norm := ⟨"供水单位", "对生活特殊困难农村居民在供水价格上给予一定优惠，县级人民政府给予适当补助", .require⟩
theorem cases_1bf635de57c3_43 : Cases norm_1bf635de57c3_43 .aligned .opposed := obligation _ _

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
-/
/- 原文节选　第三十七条　乡级人民政府应当加强村镇环境卫生管理。 -/
def norm_2ae89507143a_37 : Norm := ⟨"乡级人民政府", "加强村镇环境卫生管理", .require⟩
theorem cases_2ae89507143a_37 : Cases norm_2ae89507143a_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　乡级人民政府应当在县级人民政府建设行政主管部门的指导下，对村镇建设档案实行归口管理，建设中形成的有保存价值的文件、图纸、资料应及时整理归档。 -/
def norm_2ae89507143a_39 : Norm := ⟨"乡级人民政府", "在县级人民政府建设行政主管部门的指导下，对村镇建设档案实行归口管理，建设中形成的有保存价值的文件、图纸、资料应及时整理归档", .require⟩
theorem cases_2ae89507143a_39 : Cases norm_2ae89507143a_39 .aligned .opposed := obligation _ _

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
-/
/- 原文节选　第三条　各级人民政府应当加强对标准化工作的领导，将标准化工作纳入国民经济和社会发展计划，建立由质量技术监督部门统一管理、有关部门分工负责的标准化工作机制，并将标准化工作经费纳入部门综合预算。 -/
def norm_69bcf05b0150_3 : Norm := ⟨"各级人民政府", "加强对标准化工作的领导，将标准化工作纳入国民经济和社会发展计划，建立由质量技术监督部门统一管理、有关部门分工负责的标准化工作机制，并将标准化工作经费纳入部门综合预算", .require⟩
theorem cases_69bcf05b0150_3 : Cases norm_69bcf05b0150_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　标准化行政主管部门应当组织建立标准化信息查询系统，向社会提供标准化法律、法规和标准化专业信息的服务。 -/
def norm_69bcf05b0150_7 : Norm := ⟨"标准化行政主管部门", "组织建立标准化信息查询系统，向社会提供标准化法律、法规和标准化专业信息的服务", .require⟩
theorem cases_69bcf05b0150_7 : Cases norm_69bcf05b0150_7 .aligned .opposed := obligation _ _

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
-/
/- 原文节选　第六条　森林公园所在地的县级以上地方人民政府应当加强对森林公园建设管理工作的领导、组织和协调，将森林公园建设纳入本地区经济和社会发展计划。 -/
def norm_ff6dbec764d2_6 : Norm := ⟨"森林公园所在地的县级以上地方人民政府", "加强对森林公园建设管理工作的领导、组织和协调，将森林公园建设纳入本地区经济和社会发展计划", .require⟩
theorem cases_ff6dbec764d2_6 : Cases norm_ff6dbec764d2_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　森林公园管理机构和有关部门应当对森林公园范围内的文物古迹、重要景观、古树名木等进行调查、鉴定、登记、挂牌，建立档案并采取相应的保护措施。 -/
def norm_ff6dbec764d2_15 : Norm := ⟨"森林公园管理机构和有关部门", "对森林公园范围内的文物古迹、重要景观、古树名木等进行调查、鉴定、登记、挂牌，建立档案并采取相应的保护措施", .require⟩
theorem cases_ff6dbec764d2_15 : Cases norm_ff6dbec764d2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　森林公园管理机构应当建立护林防火组织，配备必要的防火设施、设备，划定禁火区和防火责任区，设置防火标志牌。 -/
def norm_ff6dbec764d2_16 : Norm := ⟨"森林公园管理机构", "建立护林防火组织，配备必要的防火设施、设备，划定禁火区和防火责任区，设置防火标志牌", .require⟩
theorem cases_ff6dbec764d2_16 : Cases norm_ff6dbec764d2_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　森林公园管理机构应当加强交通工具、游乐设施、危险地段的安全管理，及时清除事故隐患，在危险地段、野兽出没和有害生物生长区域设置安全设施和警示标志，作出防范说明。 -/
def norm_ff6dbec764d2_17 : Norm := ⟨"森林公园管理机构", "加强交通工具、游乐设施、危险地段的安全管理，及时清除事故隐患，在危险地段、野兽出没和有害生物生长区域设置安全设施和警示标志，作出防范说明", .require⟩
theorem cases_ff6dbec764d2_17 : Cases norm_ff6dbec764d2_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自占用森林公园内的林地。 -/
def norm_ff6dbec764d2_20 : Norm := ⟨"任何单位和个人", "擅自占用森林公园内的林地", .forbid⟩
theorem cases_ff6dbec764d2_20 : Cases norm_ff6dbec764d2_20 .opposed .aligned := prohibition _ _

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
-/
/- 原文节选　第十一条　县级以上地方人民政府应当支持森林防火科学研究，推广和应用先进的森林防火技术，普及森林防火知识，提高森林防火科技水平。 -/
def norm_b96fa3783d71_11 : Norm := ⟨"县级以上地方人民政府", "支持森林防火科学研究，推广和应用先进的森林防火技术，普及森林防火知识，提高森林防火科技水平", .require⟩
theorem cases_b96fa3783d71_11 : Cases norm_b96fa3783d71_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府林业行政主管部门应当编制全省森林防火规划，报省人民政府批准后组织实施。 -/
def norm_b96fa3783d71_13 : Norm := ⟨"省人民政府林业行政主管部门", "编制全省森林防火规划，报省人民政府批准后组织实施", .require⟩
theorem cases_b96fa3783d71_13 : Cases norm_b96fa3783d71_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级人民政府林业行政主管部门应当按照省人民政府林业行政主管部门制定的森林火险区划等级标准，结合本地实际，以乡（镇）为单位确定森林火险区划等级，向社会公布，并报上一级人民政府林业行政主管部门备案。 -/
def norm_b96fa3783d71_14 : Norm := ⟨"县级人民政府林业行政主管部门", "按照省人民政府林业行政主管部门制定的森林火险区划等级标准，结合本地实际，以乡（镇）为单位确定森林火险区划等级，向社会公布，并报上一级人民政府林业行政主管部门备案", .require⟩
theorem cases_b96fa3783d71_14 : Cases norm_b96fa3783d71_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府有关部门和县级以上地方人民政府应当加强森林防火隔离带、消防通道等基础设施建设，储备必要的森林防火物资，完善森林防火预警监测和指挥通讯信息系统。 -/
def norm_b96fa3783d71_15 : Norm := ⟨"省人民政府有关部门和县级以上地方人民政府", "加强森林防火隔离带、消防通道等基础设施建设，储备必要的森林防火物资，完善森林防火预警监测和指挥通讯信息系统", .require⟩
theorem cases_b96fa3783d71_15 : Cases norm_b96fa3783d71_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上地方人民政府林业行政主管部门应当按照有关规定，编制森林火灾应急预案，报本级人民政府批准，并报上一级人民政府林业行政主管部门备案。 -/
def norm_b96fa3783d71_17 : Norm := ⟨"县级以上地方人民政府林业行政主管部门", "按照有关规定，编制森林火灾应急预案，报本级人民政府批准，并报上一级人民政府林业行政主管部门备案", .require⟩
theorem cases_b96fa3783d71_17 : Cases norm_b96fa3783d71_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上地方人民政府林业行政主管部门应当组织开展森林防火宣传工作，在森林防火区、社区、学校宣传森林防火的法律法规和森林防火安全常识，增强公众的森林防火意识。 -/
def norm_b96fa3783d71_18 : Norm := ⟨"县级以上地方人民政府林业行政主管部门", "组织开展森林防火宣传工作，在森林防火区、社区、学校宣传森林防火的法律法规和森林防火安全常识，增强公众的森林防火意识", .require⟩
theorem cases_b96fa3783d71_18 : Cases norm_b96fa3783d71_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上地方人民政府应当支持武装警察森林部队建设，提高其扑救森林火灾的能力。 -/
def norm_b96fa3783d71_20 : Norm := ⟨"县级以上地方人民政府", "支持武装警察森林部队建设，提高其扑救森林火灾的能力", .require⟩
theorem cases_b96fa3783d71_20 : Cases norm_b96fa3783d71_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　参加火灾扑救的有关单位和个人应当按照森林防火指挥机构的统一指挥实施扑救，并做好扑救人员的安全防护等工作。 -/
def norm_b96fa3783d71_39 : Norm := ⟨"参加火灾扑救的有关单位和个人", "按照森林防火指挥机构的统一指挥实施扑救，并做好扑救人员的安全防护等工作", .require⟩
theorem cases_b96fa3783d71_39 : Cases norm_b96fa3783d71_39 .aligned .opposed := obligation _ _

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
-/
/- 原文节选　第三条　各级植物检疫机构必须配备专职植物检疫员，并可根据工作需要在科研、教学、生产和其他有关单位聘请兼职植物检疫员，协助开展植物检疫工作。 -/
def norm_e3255757ff90_3 : Norm := ⟨"各级植物检疫机构", "配备专职植物检疫员，并可根据工作需要在科研、教学、生产和其他有关单位聘请兼职植物检疫员，协助开展植物检疫工作", .require⟩
theorem cases_e3255757ff90_3 : Cases norm_e3255757ff90_3 .aligned .opposed := obligation _ _

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
-/
/- 原文节选　第六条　县级以上地方人民政府应当将民族团结进步事业纳入国民经济和社会发展总体规划及年度计划，建立和完善民族团结进步工作长效机制，与经济社会发展各项工作相结合，不断改善民生、增进福祉，培根铸魂、凝聚人心，夯实民族团结进步事业的根基。 -/
def norm_3442ad3a94db_6 : Norm := ⟨"县级以上地方人民政府", "将民族团结进步事业纳入国民经济和社会发展总体规划及年度计划，建立和完善民族团结进步工作长效机制，与经济社会发展各项工作相结合，不断改善民生、增进福祉，培根铸魂、凝聚人心，夯实民族团结进步事业的根基", .require⟩
theorem cases_3442ad3a94db_6 : Cases norm_3442ad3a94db_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各民族公民应当积极维护民族团结，自觉把铸牢中华民族共同体意识融入家庭、家教、家风，自觉抵制民族歧视、民族侮辱、民族分裂和危害国家统一的言行。 -/
def norm_3442ad3a94db_9 : Norm := ⟨"各民族公民", "积极维护民族团结，自觉把铸牢中华民族共同体意识融入家庭、家教、家风，自觉抵制民族歧视、民族侮辱、民族分裂和危害国家统一的言行", .require⟩
theorem cases_3442ad3a94db_9 : Cases norm_3442ad3a94db_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　地方各级人民政府应当加强中华民族共同体意识教育，引导各民族公民牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念。 -/
def norm_3442ad3a94db_15 : Norm := ⟨"地方各级人民政府", "加强中华民族共同体意识教育，引导各民族公民牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念", .require⟩
theorem cases_3442ad3a94db_15 : Cases norm_3442ad3a94db_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　地方各级人民政府应当加强社会主义核心价值观教育，弘扬以爱国主义为核心的民族精神和以改革创新为核心的时代精神，增强各族人民团结一心的精神纽带和自强不息的精神动力。 -/
def norm_3442ad3a94db_16 : Norm := ⟨"地方各级人民政府", "加强社会主义核心价值观教育，弘扬以爱国主义为核心的民族精神和以改革创新为核心的时代精神，增强各族人民团结一心的精神纽带和自强不息的精神动力", .require⟩
theorem cases_3442ad3a94db_16 : Cases norm_3442ad3a94db_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　地方各级人民政府应当加强中华民族历史观、中华民族优秀传统文化的教育。 -/
def norm_3442ad3a94db_17 : Norm := ⟨"地方各级人民政府", "加强中华民族历史观、中华民族优秀传统文化的教育", .require⟩
theorem cases_3442ad3a94db_17 : Cases norm_3442ad3a94db_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　地方各级人民政府应当加强反映国家统一和民族团结的文物、古籍文献、旧址（遗址）、历史文化街区和历史建筑、传统村落等文化遗产的保护和利用，充分发挥文化遗产见证中华文明、连结民族情感、维系国家统一的重要作用。 -/
def norm_3442ad3a94db_18 : Norm := ⟨"地方各级人民政府", "加强反映国家统一和民族团结的文物、古籍文献、旧址（遗址）、历史文化街区和历史建筑、传统村落等文化遗产的保护和利用，充分发挥文化遗产见证中华文明、连结民族情感、维系国家统一的重要作用", .require⟩
theorem cases_3442ad3a94db_18 : Cases norm_3442ad3a94db_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　地方各级人民政府应当教育引导各民族公民积极参与生态环境保护、交通基础设施等领域国家重大项目的建设、运营和维护，广泛宣传国家重大项目对改善民生、凝聚人心、促进民族团结进步的重大意义，使国家重大项目成为铸牢中华民族共同体意识的载体，从中发掘、弘扬中华民族共同体的深刻内涵和时代价值。 -/
def norm_3442ad3a94db_20 : Norm := ⟨"地方各级人民政府", "教育引导各民族公民积极参与生态环境保护、交通基础设施等领域国家重大项目的建设、运营和维护，广泛宣传国家重大项目对改善民生、凝聚人心、促进民族团结进步的重大意义，使国家重大项目成为铸牢中华民族共同体意识的载体，从中发掘、弘扬中华民族共同体的深刻内涵和时代价值", .require⟩
theorem cases_3442ad3a94db_20 : Cases norm_3442ad3a94db_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　地方各级人民政府应当开展和支持中华民族共同体历史研究，挖掘、整理、运用各民族交往交流交融和民族团结进步的有关史实，广泛开展中华民族共同体历史宣传教育。 -/
def norm_3442ad3a94db_21 : Norm := ⟨"地方各级人民政府", "开展和支持中华民族共同体历史研究，挖掘、整理、运用各民族交往交流交融和民族团结进步的有关史实，广泛开展中华民族共同体历史宣传教育", .require⟩
theorem cases_3442ad3a94db_21 : Cases norm_3442ad3a94db_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　地方各级人民政府应当坚持增强中华文化认同，以社会主义先进文化引领各民族优秀传统文化的保护、传承、创新和发展，支持创作以弘扬爱国主义、民族团结进步为主题的文学作品、文艺作品、影视剧目和开发相关文化创意产品。 -/
def norm_3442ad3a94db_22 : Norm := ⟨"地方各级人民政府", "坚持增强中华文化认同，以社会主义先进文化引领各民族优秀传统文化的保护、传承、创新和发展，支持创作以弘扬爱国主义、民族团结进步为主题的文学作品、文艺作品、影视剧目和开发相关文化创意产品", .require⟩
theorem cases_3442ad3a94db_22 : Cases norm_3442ad3a94db_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上地方人民政府应当组织或者通过政府购买服务等方式，开展反映民族团结进步和各民族优秀传统文化的文艺作品、影视剧目公益展演，举办少数民族文艺汇演。 -/
def norm_3442ad3a94db_23 : Norm := ⟨"县级以上地方人民政府", "组织或者通过政府购买服务等方式，开展反映民族团结进步和各民族优秀传统文化的文艺作品、影视剧目公益展演，举办少数民族文艺汇演", .require⟩
theorem cases_3442ad3a94db_23 : Cases norm_3442ad3a94db_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上地方人民政府应当加强非物质文化遗产调查、记录、研究和项目保护，培养、扶持代表性传承人，搭建宣传展示平台，加强保护传承基地、文化生态保护区和特色村镇（街区）建设，推动活化利用和传播普及，保护好、传承好、利用好各民族非物质文化遗产，延续历史文脉，坚定文化自信。 -/
def norm_3442ad3a94db_24 : Norm := ⟨"县级以上地方人民政府", "加强非物质文化遗产调查、记录、研究和项目保护，培养、扶持代表性传承人，搭建宣传展示平台，加强保护传承基地、文化生态保护区和特色村镇（街区）建设，推动活化利用和传播普及，保护好、传承好、利用好各民族非物质文化遗产，延续历史文脉，坚定文化自信", .require⟩
theorem cases_3442ad3a94db_24 : Cases norm_3442ad3a94db_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　地方各级人民政府应当支持发展各民族优秀传统体育项目。 -/
def norm_3442ad3a94db_25 : Norm := ⟨"地方各级人民政府", "支持发展各民族优秀传统体育项目", .require⟩
theorem cases_3442ad3a94db_25 : Cases norm_3442ad3a94db_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　地方各级人民政府应当尊重和保障少数民族语言文字的学习和使用。 -/
def norm_3442ad3a94db_27 : Norm := ⟨"地方各级人民政府", "尊重和保障少数民族语言文字的学习和使用", .require⟩
theorem cases_3442ad3a94db_27 : Cases norm_3442ad3a94db_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　中小学校应当全面使用国家统编的道德与法治（思想政治）、语文、历史等教材。 -/
def norm_3442ad3a94db_28 : Norm := ⟨"中小学校", "全面使用国家统编的道德与法治（思想政治）、语文、历史等教材", .require⟩
theorem cases_3442ad3a94db_28 : Cases norm_3442ad3a94db_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何组织和个人不得利用民族风俗习惯、宗教信仰及其他任何理由干涉各民族公民的婚姻自由。 -/
def norm_3442ad3a94db_30 : Norm := ⟨"任何组织和个人", "利用民族风俗习惯、宗教信仰及其他任何理由干涉各民族公民的婚姻自由", .forbid⟩
theorem cases_3442ad3a94db_30 : Cases norm_3442ad3a94db_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　县级以上地方人民政府应当统筹城乡建设布局规划和公共服务资源配置，建立健全促进各民族交往交流交融的社会公共服务体制机制，积极创造各民族共居共学、共事共乐、共建共享的社会条件，构建相互嵌入式的社会结构，营造各民族手足相亲、守望相助的社会氛围。 -/
def norm_3442ad3a94db_32 : Norm := ⟨"县级以上地方人民政府", "统筹城乡建设布局规划和公共服务资源配置，建立健全促进各民族交往交流交融的社会公共服务体制机制，积极创造各民族共居共学、共事共乐、共建共享的社会条件，构建相互嵌入式的社会结构，营造各民族手足相亲、守望相助的社会氛围", .require⟩
theorem cases_3442ad3a94db_32 : Cases norm_3442ad3a94db_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　地方各级人民政府应当保障各民族流动人口享有均等化的基本公共服务。 -/
def norm_3442ad3a94db_33 : Norm := ⟨"地方各级人民政府", "保障各民族流动人口享有均等化的基本公共服务", .require⟩
theorem cases_3442ad3a94db_33 : Cases norm_3442ad3a94db_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上地方人民政府人力资源社会保障主管部门应当加强劳动监察，保障各民族公民平等就业和获得劳动报酬的权利，依法对就业歧视、恶意欠薪等违法行为予以处罚。 -/
def norm_3442ad3a94db_34 : Norm := ⟨"县级以上地方人民政府人力资源社会保障主管部门", "加强劳动监察，保障各民族公民平等就业和获得劳动报酬的权利，依法对就业歧视、恶意欠薪等违法行为予以处罚", .require⟩
theorem cases_3442ad3a94db_34 : Cases norm_3442ad3a94db_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　地方各级人民政府应当将民族团结进步宣传教育纳入老龄工作体系，发挥老年人在民族团结进步事业中的积极作用，促进养老事业与民族团结进步事业融合发展。 -/
def norm_3442ad3a94db_35 : Norm := ⟨"地方各级人民政府", "将民族团结进步宣传教育纳入老龄工作体系，发挥老年人在民族团结进步事业中的积极作用，促进养老事业与民族团结进步事业融合发展", .require⟩
theorem cases_3442ad3a94db_35 : Cases norm_3442ad3a94db_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上地方人民政府应当健全完善支持民族贸易企业和民族特需商品定点生产企业发展的相关政策。 -/
def norm_3442ad3a94db_45 : Norm := ⟨"县级以上地方人民政府", "健全完善支持民族贸易企业和民族特需商品定点生产企业发展的相关政策", .require⟩
theorem cases_3442ad3a94db_45 : Cases norm_3442ad3a94db_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各金融机构应当通过提供均等化金融信贷服务，支持城乡各民族公民就业创业。 -/
def norm_3442ad3a94db_46 : Norm := ⟨"各金融机构", "通过提供均等化金融信贷服务，支持城乡各民族公民就业创业", .require⟩
theorem cases_3442ad3a94db_46 : Cases norm_3442ad3a94db_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　地方各级人民政府应当发挥教育在民族团结进步事业中的基础性作用，优化学校整体建设布局，加大经费投入和改扩建进度，确保教育资源增容提质，确保各民族学生接受优质均衡的教育。 -/
def norm_3442ad3a94db_48 : Norm := ⟨"地方各级人民政府", "发挥教育在民族团结进步事业中的基础性作用，优化学校整体建设布局，加大经费投入和改扩建进度，确保教育资源增容提质，确保各民族学生接受优质均衡的教育", .require⟩
theorem cases_3442ad3a94db_48 : Cases norm_3442ad3a94db_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　地方各级人民政府应当加强对民族文化资源、旅游资源的保护、开发和利用，促进文化与旅游融合发展，支持民族自治地方发展全域旅游，推动各民族在空间、文化、经济、社会、心理等方面全方位嵌入，增进各族群众民生福祉。 -/
def norm_3442ad3a94db_49 : Norm := ⟨"地方各级人民政府", "加强对民族文化资源、旅游资源的保护、开发和利用，促进文化与旅游融合发展，支持民族自治地方发展全域旅游，推动各民族在空间、文化、经济、社会、心理等方面全方位嵌入，增进各族群众民生福祉", .require⟩
theorem cases_3442ad3a94db_49 : Cases norm_3442ad3a94db_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上地方人民政府应当合理规划和配置医疗资源，充分考虑民族自治地方的医疗需求，采取措施支持民族自治地方发展医疗卫生与健康事业。 -/
def norm_3442ad3a94db_51 : Norm := ⟨"县级以上地方人民政府", "合理规划和配置医疗资源，充分考虑民族自治地方的医疗需求，采取措施支持民族自治地方发展医疗卫生与健康事业", .require⟩
theorem cases_3442ad3a94db_51 : Cases norm_3442ad3a94db_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　地方各级人民政府应当推进民族医药文献发掘整理与系统研究，加强民族医药资源的保护和开发利用，支持民族特色医药传承创新和产业发展，提升民族医药服务水平。 -/
def norm_3442ad3a94db_52 : Norm := ⟨"地方各级人民政府", "推进民族医药文献发掘整理与系统研究，加强民族医药资源的保护和开发利用，支持民族特色医药传承创新和产业发展，提升民族医药服务水平", .require⟩
theorem cases_3442ad3a94db_52 : Cases norm_3442ad3a94db_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　各级各类学校应当建立民族团结进步创建工作长效机制，全面加强民族团结进步教育。 -/
def norm_3442ad3a94db_58 : Norm := ⟨"各级各类学校", "建立民族团结进步创建工作长效机制，全面加强民族团结进步教育", .require⟩
theorem cases_3442ad3a94db_58 : Cases norm_3442ad3a94db_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上地方人民政府应当开展民族团结进步教育基地建设和命名，支持教育基地开展民族团结进步宣传教育。 -/
def norm_3442ad3a94db_60 : Norm := ⟨"县级以上地方人民政府", "开展民族团结进步教育基地建设和命名，支持教育基地开展民族团结进步宣传教育", .require⟩
theorem cases_3442ad3a94db_60 : Cases norm_3442ad3a94db_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上地方人民政府应当在民族团结进步创建工作中开展民族团结进步示范家庭评选工作，弘扬中华民族家庭美德，创建和谐家庭、促进民族团结。 -/
def norm_3442ad3a94db_61 : Norm := ⟨"县级以上地方人民政府", "在民族团结进步创建工作中开展民族团结进步示范家庭评选工作，弘扬中华民族家庭美德，创建和谐家庭、促进民族团结", .require⟩
theorem cases_3442ad3a94db_61 : Cases norm_3442ad3a94db_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上地方人民政府应当定期听取民族工作和民族团结进步事业发展的情况报告，研究解决民族团结进步事业中的重大问题。 -/
def norm_3442ad3a94db_64 : Norm := ⟨"县级以上地方人民政府", "定期听取民族工作和民族团结进步事业发展的情况报告，研究解决民族团结进步事业中的重大问题", .require⟩
theorem cases_3442ad3a94db_64 : Cases norm_3442ad3a94db_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　地方各级人民政府应当将民族团结进步事业和民族团结进步创建工作所需经费纳入本级预算。 -/
def norm_3442ad3a94db_65 : Norm := ⟨"地方各级人民政府", "将民族团结进步事业和民族团结进步创建工作所需经费纳入本级预算", .require⟩
theorem cases_3442ad3a94db_65 : Cases norm_3442ad3a94db_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　地方各级人民政府应当建立促进民族团结进步工作开展的激励机制。 -/
def norm_3442ad3a94db_66 : Norm := ⟨"地方各级人民政府", "建立促进民族团结进步工作开展的激励机制", .require⟩
theorem cases_3442ad3a94db_66 : Cases norm_3442ad3a94db_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　地方各级人民政府应当保障各民族公民平等参与本地各项事务。 -/
def norm_3442ad3a94db_67 : Norm := ⟨"地方各级人民政府", "保障各民族公民平等参与本地各项事务", .require⟩
theorem cases_3442ad3a94db_67 : Cases norm_3442ad3a94db_67 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　地方各级人民政府应当建立健全涉民族团结进步工作的投诉举报机制，加强投诉举报信息化平台建设。 -/
def norm_3442ad3a94db_70 : Norm := ⟨"地方各级人民政府", "建立健全涉民族团结进步工作的投诉举报机制，加强投诉举报信息化平台建设", .require⟩
theorem cases_3442ad3a94db_70 : Cases norm_3442ad3a94db_70 .aligned .opposed := obligation _ _

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
-/
/- 原文节选　第五条　机场管理机构应当根据国务院民用航空主管部门或者民航西南管理局批准的民用机场总平面规划图，按照有关技术标准绘制民用机场净空障碍物限制图，报民航西南管理局，并送县级以上人民政府城市规划行政主管部门备案。 -/
def norm_1547c0c6a78f_5 : Norm := ⟨"机场管理机构", "根据国务院民用航空主管部门或者民航西南管理局批准的民用机场总平面规划图，按照有关技术标准绘制民用机场净空障碍物限制图，报民航西南管理局，并送县级以上人民政府城市规划行政主管部门备案", .require⟩
theorem cases_1547c0c6a78f_5 : Cases norm_1547c0c6a78f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　气象部门应当将施放高空气象探测气球的时间、地点通报当地机场管理机构。 -/
def norm_1547c0c6a78f_15 : Norm := ⟨"气象部门", "将施放高空气象探测气球的时间、地点通报当地机场管理机构", .require⟩
theorem cases_1547c0c6a78f_15 : Cases norm_1547c0c6a78f_15 .aligned .opposed := obligation _ _

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
-/
/- 原文节选　第三十一条　省人民政府应当统筹配置气象灾害防御资源，推进区域气象灾害防御能力均衡发展，对气象灾害易发区等重点区域的气象灾害防御基础设施建设、运行维护与管理给予支持。 -/
def norm_4be96bf117c6_31 : Norm := ⟨"省人民政府", "统筹配置气象灾害防御资源，推进区域气象灾害防御能力均衡发展，对气象灾害易发区等重点区域的气象灾害防御基础设施建设、运行维护与管理给予支持", .require⟩
theorem cases_4be96bf117c6_31 : Cases norm_4be96bf117c6_31 .aligned .opposed := obligation _ _

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
-/
/- 原文节选　第六条　水上交通生产经营单位和个人应当遵守水上交通安全的法律、法规和本条例，依照水上交通安全管理的法律、法规、规章和规范、规程，建立健全水上交通安全管理制度，提高安全技术保障能力和安全管理水平，确保水上交通安全。 -/
def norm_034771c40f9d_6 : Norm := ⟨"水上交通生产经营单位和个人", "遵守水上交通安全的法律、法规和本条例，依照水上交通安全管理的法律、法规、规章和规范、规程，建立健全水上交通安全管理制度，提高安全技术保障能力和安全管理水平，确保水上交通安全", .require⟩
theorem cases_034771c40f9d_6 : Cases norm_034771c40f9d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　航务海事管理机构应当对船员实施安全违法行为累计记分制度。 -/
def norm_034771c40f9d_19 : Norm := ⟨"航务海事管理机构", "对船员实施安全违法行为累计记分制度", .require⟩
theorem cases_034771c40f9d_19 : Cases norm_034771c40f9d_19 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　具有水上交通安全管理职责的乡（镇）人民政府应当根据本条例的规定，对水上交通安全实施监督检查，对违法行为进行纠正，责令停止违法行为。 -/
def norm_034771c40f9d_45 : Norm := ⟨"具有水上交通安全管理职责的乡（镇）人民政府", "根据本条例的规定，对水上交通安全实施监督检查，对违法行为进行纠正，责令停止违法行为", .require⟩
theorem cases_034771c40f9d_45 : Cases norm_034771c40f9d_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　航务海事管理机构应当建立健全水上交通安全监督检查制度和安全情况通报制度，对水上交通安全目标管理制度、安全责任制度和安全责任追究制度的执行情况进行定期考核和评价。 -/
def norm_034771c40f9d_47 : Norm := ⟨"航务海事管理机构", "建立健全水上交通安全监督检查制度和安全情况通报制度，对水上交通安全目标管理制度、安全责任制度和安全责任追究制度的执行情况进行定期考核和评价", .require⟩
theorem cases_034771c40f9d_47 : Cases norm_034771c40f9d_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　水上交通事故发生地的人民政府应当加强对救助工作和事故调查处理工作的组织领导和协调，依照国家和省有关规定做好水上交通事故的救助和善后工作。 -/
def norm_034771c40f9d_48 : Norm := ⟨"水上交通事故发生地的人民政府", "加强对救助工作和事故调查处理工作的组织领导和协调，依照国家和省有关规定做好水上交通事故的救助和善后工作", .require⟩
theorem cases_034771c40f9d_48 : Cases norm_034771c40f9d_48 .aligned .opposed := obligation _ _

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
-/
/- 原文节选　第四条　县级以上地方人民政府应当将水利工程建设、管理、节约用水以及水生态保护纳入本行政区域国民经济和社会发展规划，加强对水利工程管理和保护工作的领导，组织协调有关部门、机构和单位做好水利工程建设、管理、节约用水以及水生态保护等工作，推动水利科技进步，保障水利工程的安全和正常运行。 -/
def norm_1ef748246169_4 : Norm := ⟨"县级以上地方人民政府", "将水利工程建设、管理、节约用水以及水生态保护纳入本行政区域国民经济和社会发展规划，加强对水利工程管理和保护工作的领导，组织协调有关部门、机构和单位做好水利工程建设、管理、节约用水以及水生态保护等工作，推动水利科技进步，保障水利工程的安全和正常运行", .require⟩
theorem cases_1ef748246169_4 : Cases norm_1ef748246169_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上地方人民政府应当鼓励和支持水利工程采用先进技术和措施，实行标准化、数字化、智能化管理。 -/
def norm_1ef748246169_8 : Norm := ⟨"县级以上地方人民政府", "鼓励和支持水利工程采用先进技术和措施，实行标准化、数字化、智能化管理", .require⟩
theorem cases_1ef748246169_8 : Cases norm_1ef748246169_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上地方人民政府应当对本行政区域内水利工程划定管理范围和保护范围并向社会公告。 -/
def norm_1ef748246169_25 : Norm := ⟨"县级以上地方人民政府", "对本行政区域内水利工程划定管理范围和保护范围并向社会公告", .require⟩
theorem cases_1ef748246169_25 : Cases norm_1ef748246169_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自向水利工程渠道内排放弃水。 -/
def norm_1ef748246169_31 : Norm := ⟨"任何单位和个人", "擅自向水利工程渠道内排放弃水", .forbid⟩
theorem cases_1ef748246169_31 : Cases norm_1ef748246169_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　水利工程管理单位应当加强计划用水、节约用水工作。 -/
def norm_1ef748246169_37 : Norm := ⟨"水利工程管理单位", "加强计划用水、节约用水工作", .require⟩
theorem cases_1ef748246169_37 : Cases norm_1ef748246169_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　水利工程管理单位应当根据用水单位所报用水计划以及可供水量编制年度供水计划，报有管辖权的水行政主管部门核定后实施。 -/
def norm_1ef748246169_39 : Norm := ⟨"水利工程管理单位", "根据用水单位所报用水计划以及可供水量编制年度供水计划，报有管辖权的水行政主管部门核定后实施", .require⟩
theorem cases_1ef748246169_39 : Cases norm_1ef748246169_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　水利工程管理单位和用水单位应当按照规定安装设置合格的计量设施。 -/
def norm_1ef748246169_41 : Norm := ⟨"水利工程管理单位和用水单位", "按照规定安装设置合格的计量设施", .require⟩
theorem cases_1ef748246169_41 : Cases norm_1ef748246169_41 .aligned .opposed := obligation _ _

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
-/
/- 原文节选　第五条　省人民政府应当加强水文、水资源信息化、智能化建设。 -/
def norm_4a58e0a5b1a2_5 : Norm := ⟨"省人民政府", "加强水文、水资源信息化、智能化建设", .require⟩
theorem cases_4a58e0a5b1a2_5 : Cases norm_4a58e0a5b1a2_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府及其有关部门应当加强水文基础设施和专业队伍建设，改善水文测站的工作条件，保持水文队伍的稳定。 -/
def norm_4a58e0a5b1a2_6 : Norm := ⟨"省人民政府及其有关部门", "加强水文基础设施和专业队伍建设，改善水文测站的工作条件，保持水文队伍的稳定", .require⟩
theorem cases_4a58e0a5b1a2_6 : Cases norm_4a58e0a5b1a2_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府水行政主管部门应当依据国家水文事业发展规划和流域水文事业发展规划，组织编制省水文事业发展规划，经省人民政府批准后实施，并报国务院水行政主管部门备案。 -/
def norm_4a58e0a5b1a2_7 : Norm := ⟨"省人民政府水行政主管部门", "依据国家水文事业发展规划和流域水文事业发展规划，组织编制省水文事业发展规划，经省人民政府批准后实施，并报国务院水行政主管部门备案", .require⟩
theorem cases_4a58e0a5b1a2_7 : Cases norm_4a58e0a5b1a2_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省水文机构应当遵循流域与区域相结合、区域服从流域等原则，根据省水文事业发展规划编制水文专业规划，报省人民政府水行政主管部门批准后实施。 -/
def norm_4a58e0a5b1a2_8 : Norm := ⟨"省水文机构", "遵循流域与区域相结合、区域服从流域等原则，根据省水文事业发展规划编制水文专业规划，报省人民政府水行政主管部门批准后实施", .require⟩
theorem cases_4a58e0a5b1a2_8 : Cases norm_4a58e0a5b1a2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上地方人民政府水行政主管部门应当加强对水资源的动态监测。 -/
def norm_4a58e0a5b1a2_16 : Norm := ⟨"县级以上地方人民政府水行政主管部门", "加强对水资源的动态监测", .require⟩
theorem cases_4a58e0a5b1a2_16 : Cases norm_4a58e0a5b1a2_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上地方人民政府应当将水文监测纳入政府突发水事件应急体系，加强水文应急监测能力建设，组织水行政、应急、生态环境、自然资源、农业农村等部门建立防汛抗旱和水资源管理应急联动机制。 -/
def norm_4a58e0a5b1a2_17 : Norm := ⟨"县级以上地方人民政府", "将水文监测纳入政府突发水事件应急体系，加强水文应急监测能力建设，组织水行政、应急、生态环境、自然资源、农业农村等部门建立防汛抗旱和水资源管理应急联动机制", .require⟩
theorem cases_4a58e0a5b1a2_17 : Cases norm_4a58e0a5b1a2_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上地方人民政府水行政主管部门应当根据经济社会发展需求，会同同级有关部门组织开展流域或区域水资源调查评价。 -/
def norm_4a58e0a5b1a2_23 : Norm := ⟨"县级以上地方人民政府水行政主管部门", "根据经济社会发展需求，会同同级有关部门组织开展流域或区域水资源调查评价", .require⟩
theorem cases_4a58e0a5b1a2_23 : Cases norm_4a58e0a5b1a2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上地方人民政府应当将水资源调查评价成果作为经济发展、社会治理、公共服务、生态保护、防灾减灾等重大公共决策，以及涉水规划、水资源配置和管理的依据。 -/
def norm_4a58e0a5b1a2_25 : Norm := ⟨"县级以上地方人民政府", "将水资源调查评价成果作为经济发展、社会治理、公共服务、生态保护、防灾减灾等重大公共决策，以及涉水规划、水资源配置和管理的依据", .require⟩
theorem cases_4a58e0a5b1a2_25 : Cases norm_4a58e0a5b1a2_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上地方人民政府应当组织水行政主管部门、水文机构及有关部门建立防汛监测预警体系，健全流域干支流、上下游、左右岸及区域沟通协调机制，完善预警和应急响应联动机制，加强对水资源及重要河段洪水、中小流域突发性山洪的监测与预警，提高水资源联合调度管理能力和防灾减灾救灾能力。 -/
def norm_4a58e0a5b1a2_26 : Norm := ⟨"县级以上地方人民政府", "组织水行政主管部门、水文机构及有关部门建立防汛监测预警体系，健全流域干支流、上下游、左右岸及区域沟通协调机制，完善预警和应急响应联动机制，加强对水资源及重要河段洪水、中小流域突发性山洪的监测与预警，提高水资源联合调度管理能力和防灾减灾救灾能力", .require⟩
theorem cases_4a58e0a5b1a2_26 : Cases norm_4a58e0a5b1a2_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　水文机构应当按照规定及时向县级以上地方人民政府水行政主管部门、防汛抗旱指挥机构提供水文情报预报和水情预警信息。 -/
def norm_4a58e0a5b1a2_28 : Norm := ⟨"水文机构", "按照规定及时向县级以上地方人民政府水行政主管部门、防汛抗旱指挥机构提供水文情报预报和水情预警信息", .require⟩
theorem cases_4a58e0a5b1a2_28 : Cases norm_4a58e0a5b1a2_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级人民政府应当按照国家规定划定水文监测环境保护范围，并在保护范围边界设立地面标志。 -/
def norm_4a58e0a5b1a2_30 : Norm := ⟨"县级人民政府", "按照国家规定划定水文监测环境保护范围，并在保护范围边界设立地面标志", .require⟩
theorem cases_4a58e0a5b1a2_30 : Cases norm_4a58e0a5b1a2_30 .aligned .opposed := obligation _ _

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
-/
/- 原文节选　第五条　省人民政府应当根据全省经济社会总体布局和成都平原经济区、川南经济区、川东北经济区、攀西经济区、川西北生态示范区功能定位，组织制定全省水资源规划，统筹优化水资源配置和重大水工程建设。 -/
def norm_f870708159c4_5 : Norm := ⟨"省人民政府", "根据全省经济社会总体布局和成都平原经济区、川南经济区、川东北经济区、攀西经济区、川西北生态示范区功能定位，组织制定全省水资源规划，统筹优化水资源配置和重大水工程建设", .require⟩
theorem cases_f870708159c4_5 : Cases norm_f870708159c4_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府水行政主管部门应当建立水资源督察机制，对各区域、各行业水资源配置、集约节约利用和保护进行督察。 -/
def norm_f870708159c4_11 : Norm := ⟨"省人民政府水行政主管部门", "建立水资源督察机制，对各区域、各行业水资源配置、集约节约利用和保护进行督察", .require⟩
theorem cases_f870708159c4_11 : Cases norm_f870708159c4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府相关部门应当建立健全水资源配置、集约节约利用和保护的技术标准体系。 -/
def norm_f870708159c4_13 : Norm := ⟨"省人民政府相关部门", "建立健全水资源配置、集约节约利用和保护的技术标准体系", .require⟩
theorem cases_f870708159c4_13 : Cases norm_f870708159c4_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府应当组织相关行业主管部门开展地下水调查评价。 -/
def norm_f870708159c4_21 : Norm := ⟨"省人民政府", "组织相关行业主管部门开展地下水调查评价", .require⟩
theorem cases_f870708159c4_21 : Cases norm_f870708159c4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省人民政府应当统筹考虑水环境、水生态、水资源、水安全等要素，建立健全政府主导、社会参与、市场调节的流域生态保护补偿制度。 -/
def norm_f870708159c4_27 : Norm := ⟨"省人民政府", "统筹考虑水环境、水生态、水资源、水安全等要素，建立健全政府主导、社会参与、市场调节的流域生态保护补偿制度", .require⟩
theorem cases_f870708159c4_27 : Cases norm_f870708159c4_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市（州）级以上地方人民政府水行政主管部门应当定期发布水资源公报，开展水资源承载能力综合评估，建立动态监测预警机制，按照水资源储备与涵养的要求、水资源调配的需求和可行性，实行差别化分区管控。 -/
def norm_f870708159c4_30 : Norm := ⟨"市（州）级以上地方人民政府水行政主管部门", "定期发布水资源公报，开展水资源承载能力综合评估，建立动态监测预警机制，按照水资源储备与涵养的要求、水资源调配的需求和可行性，实行差别化分区管控", .require⟩
theorem cases_f870708159c4_30 : Cases norm_f870708159c4_30 .aligned .opposed := obligation _ _

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
-/
/- 原文节选　第四条　县级以上人民政府应当加强对水路交通事业的领导，将水路交通基础设施建设纳入当地国民经济和社会发展规划，鼓励、支持和引导水路交通事业发展。 -/
def norm_5395ba9b949f_4 : Norm := ⟨"县级以上人民政府", "加强对水路交通事业的领导，将水路交通基础设施建设纳入当地国民经济和社会发展规划，鼓励、支持和引导水路交通事业发展", .require⟩
theorem cases_5395ba9b949f_4 : Cases norm_5395ba9b949f_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府交通行政主管部门及其航务管理机构应当根据社会运力、运量及船舶结构的综合情况和国家产业政策，制定船舶发展规划，引导发展优良船型。 -/
def norm_5395ba9b949f_14 : Norm := ⟨"县级以上人民政府交通行政主管部门及其航务管理机构", "根据社会运力、运量及船舶结构的综合情况和国家产业政策，制定船舶发展规划，引导发展优良船型", .require⟩
theorem cases_5395ba9b949f_14 : Cases norm_5395ba9b949f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　航务管理机构应当加强对航道的管理和维护，保持航道畅通和航道设施完好，适时向船舶及有关单位发布航道、航标、航道水情及航道工程施工作业的通告。 -/
def norm_5395ba9b949f_18 : Norm := ⟨"航务管理机构", "加强对航道的管理和维护，保持航道畅通和航道设施完好，适时向船舶及有关单位发布航道、航标、航道水情及航道工程施工作业的通告", .require⟩
theorem cases_5395ba9b949f_18 : Cases norm_5395ba9b949f_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　船舶所有人和经营人应当加强对所属船舶和人员的管理，根据船舶的技术性能、装载条件、船员条件和水文气象条件，合理使用船舶。 -/
def norm_5395ba9b949f_35 : Norm := ⟨"船舶所有人和经营人", "加强对所属船舶和人员的管理，根据船舶的技术性能、装载条件、船员条件和水文气象条件，合理使用船舶", .require⟩
theorem cases_5395ba9b949f_35 : Cases norm_5395ba9b949f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　航务管理机构应当加强对航员的管理，实行技术船员注册登记制度。 -/
def norm_5395ba9b949f_39 : Norm := ⟨"航务管理机构", "加强对航员的管理，实行技术船员注册登记制度", .require⟩
theorem cases_5395ba9b949f_39 : Cases norm_5395ba9b949f_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府应当加强对本辖区水路交通安全管理工作的领导，建立健全安全工作责任制。 -/
def norm_5395ba9b949f_40 : Norm := ⟨"各级人民政府", "加强对本辖区水路交通安全管理工作的领导，建立健全安全工作责任制", .require⟩
theorem cases_5395ba9b949f_40 : Cases norm_5395ba9b949f_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级航务管理机构应当根据本辖区内水路交通实际，设置安全标志。 -/
def norm_5395ba9b949f_41 : Norm := ⟨"各级航务管理机构", "根据本辖区内水路交通实际，设置安全标志", .require⟩
theorem cases_5395ba9b949f_41 : Cases norm_5395ba9b949f_41 .aligned .opposed := obligation _ _

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
-/
/- 原文节选　第七条　县级以上地方人民政府应当完善沱江流域水生态环境监测网络体系，加强生态环境保护投入与成效监测，健全调查体系和长效监测机制。 -/
def norm_faf4e3e98b56_7 : Norm := ⟨"县级以上地方人民政府", "完善沱江流域水生态环境监测网络体系，加强生态环境保护投入与成效监测，健全调查体系和长效监测机制", .require⟩
theorem cases_faf4e3e98b56_7 : Cases norm_faf4e3e98b56_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　地方各级人民政府及其有关部门应当加强对沱江流域饮用水水源等水生态环境保护的宣传教育，增强公众生态环境保护意识。 -/
def norm_faf4e3e98b56_15 : Norm := ⟨"地方各级人民政府及其有关部门", "加强对沱江流域饮用水水源等水生态环境保护的宣传教育，增强公众生态环境保护意识", .require⟩
theorem cases_faf4e3e98b56_15 : Cases norm_faf4e3e98b56_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上地方人民政府应当组织生态环境等部门根据沱江流域水体的使用功能，确定本行政区域水生态环境质量目标，对国家和省规定的重点水污染物排放实行总量控制。 -/
def norm_faf4e3e98b56_18 : Norm := ⟨"县级以上地方人民政府", "组织生态环境等部门根据沱江流域水体的使用功能，确定本行政区域水生态环境质量目标，对国家和省规定的重点水污染物排放实行总量控制", .require⟩
theorem cases_faf4e3e98b56_18 : Cases norm_faf4e3e98b56_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府应当依法确定沱江流域水资源利用上线，加强水资源实时监控管理系统建设，落实水资源刚性约束制度。 -/
def norm_faf4e3e98b56_19 : Norm := ⟨"省人民政府", "依法确定沱江流域水资源利用上线，加强水资源实时监控管理系统建设，落实水资源刚性约束制度", .require⟩
theorem cases_faf4e3e98b56_19 : Cases norm_faf4e3e98b56_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上地方人民政府及其有关主管部门应当根据城乡规划和水污染防治等规划，按照管理权限和职责分工，组织建设覆盖城乡的生活污水处理和再生利用设施及配套管网、污泥无害化处置设施，加强对城乡生活污水处理设施的维护及运营的监督管理，确保正常运行。 -/
def norm_faf4e3e98b56_31 : Norm := ⟨"县级以上地方人民政府及其有关主管部门", "根据城乡规划和水污染防治等规划，按照管理权限和职责分工，组织建设覆盖城乡的生活污水处理和再生利用设施及配套管网、污泥无害化处置设施，加强对城乡生活污水处理设施的维护及运营的监督管理，确保正常运行", .require⟩
theorem cases_faf4e3e98b56_31 : Cases norm_faf4e3e98b56_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上地方人民政府及其有关主管部门应当建立城乡生活垃圾收集、运输、无害化处理体系，建立长效保洁机制，在农村人口集中居住区建设垃圾分类收集、转运设施，确保城乡生活垃圾统一收集转运集中无害化处理。 -/
def norm_faf4e3e98b56_33 : Norm := ⟨"县级以上地方人民政府及其有关主管部门", "建立城乡生活垃圾收集、运输、无害化处理体系，建立长效保洁机制，在农村人口集中居住区建设垃圾分类收集、转运设施，确保城乡生活垃圾统一收集转运集中无害化处理", .require⟩
theorem cases_faf4e3e98b56_33 : Cases norm_faf4e3e98b56_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上地方人民政府应当制定黑臭水体总体整治计划并向社会公布。 -/
def norm_faf4e3e98b56_34 : Norm := ⟨"县级以上地方人民政府", "制定黑臭水体总体整治计划并向社会公布", .require⟩
theorem cases_faf4e3e98b56_34 : Cases norm_faf4e3e98b56_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上地方人民政府应当组织生态环境、农业农村等主管部门制定农业面源污染综合防治方案，加强对农业生产经营活动排放污染物的控制，降低对流域水生态环境的危害，防止农业面源污染。 -/
def norm_faf4e3e98b56_37 : Norm := ⟨"县级以上地方人民政府", "组织生态环境、农业农村等主管部门制定农业面源污染综合防治方案，加强对农业生产经营活动排放污染物的控制，降低对流域水生态环境的危害，防止农业面源污染", .require⟩
theorem cases_faf4e3e98b56_37 : Cases norm_faf4e3e98b56_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上地方人民政府及其有关部门应当依法制定流域内突发水生态环境污染事件应急预案，并做好突发水生态环境污染事件的应急准备、应急处置和事后恢复等工作。 -/
def norm_faf4e3e98b56_42 : Norm := ⟨"县级以上地方人民政府及其有关部门", "依法制定流域内突发水生态环境污染事件应急预案，并做好突发水生态环境污染事件的应急准备、应急处置和事后恢复等工作", .require⟩
theorem cases_faf4e3e98b56_42 : Cases norm_faf4e3e98b56_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上地方人民政府应当组织有关部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况，至少每季度向社会公开一次饮用水安全状况信息。 -/
def norm_faf4e3e98b56_47 : Norm := ⟨"县级以上地方人民政府", "组织有关部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况，至少每季度向社会公开一次饮用水安全状况信息", .require⟩
theorem cases_faf4e3e98b56_47 : Cases norm_faf4e3e98b56_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上地方人民政府水行政主管部门应当会同生态环境、自然资源、交通运输等主管部门加强沱江流域水域岸线管理保护，合理控制开发利用岸线资源。 -/
def norm_faf4e3e98b56_50 : Norm := ⟨"县级以上地方人民政府水行政主管部门", "会同生态环境、自然资源、交通运输等主管部门加强沱江流域水域岸线管理保护，合理控制开发利用岸线资源", .require⟩
theorem cases_faf4e3e98b56_50 : Cases norm_faf4e3e98b56_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上地方人民政府农业农村等主管部门应当适时组织水生物增殖放流，加强对外来水生物种的监督管理，维护水生生物多样性。 -/
def norm_faf4e3e98b56_53 : Norm := ⟨"县级以上地方人民政府农业农村等主管部门", "适时组织水生物增殖放流，加强对外来水生物种的监督管理，维护水生生物多样性", .require⟩
theorem cases_faf4e3e98b56_53 : Cases norm_faf4e3e98b56_53 .aligned .opposed := obligation _ _

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
-/
/- 原文节选　第八条　县级以上地方人民政府水行政主管部门应当委托具有相应资质的勘测设计单位编制河道采砂规划，征求同级环境保护、交通运输、农业等相关部门意见，经有管辖权的水行政主管部门同意后，报同级人民政府批准实施。 -/
def norm_eed328498255_8 : Norm := ⟨"县级以上地方人民政府水行政主管部门", "委托具有相应资质的勘测设计单位编制河道采砂规划，征求同级环境保护、交通运输、农业等相关部门意见，经有管辖权的水行政主管部门同意后，报同级人民政府批准实施", .require⟩
theorem cases_eed328498255_8 : Cases norm_eed328498255_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上地方人民政府水行政主管部门应当定期公告河道采砂规划确定的禁采区和禁采期。 -/
def norm_eed328498255_14 : Norm := ⟨"县级以上地方人民政府水行政主管部门", "定期公告河道采砂规划确定的禁采区和禁采期", .require⟩
theorem cases_eed328498255_14 : Cases norm_eed328498255_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上地方人民政府水行政主管部门应当委托具有相应资质的勘测设计单位，根据批准的河道采砂规划和当年水情、工情、汛情、航道变迁、砂石资源分布和补给的实际情况，编制河道采砂年度实施方案。 -/
def norm_eed328498255_15 : Norm := ⟨"县级以上地方人民政府水行政主管部门", "委托具有相应资质的勘测设计单位，根据批准的河道采砂规划和当年水情、工情、汛情、航道变迁、砂石资源分布和补给的实际情况，编制河道采砂年度实施方案", .require⟩
theorem cases_eed328498255_15 : Cases norm_eed328498255_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得伪造、倒卖、涂改、出租、出借或者以其他形式非法转让河道采砂许可证。 -/
def norm_eed328498255_23 : Norm := ⟨"任何单位和个人", "伪造、倒卖、涂改、出租、出借或者以其他形式非法转让河道采砂许可证", .forbid⟩
theorem cases_eed328498255_23 : Cases norm_eed328498255_23 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　县级以上地方人民政府水行政主管部门应当建立诚信信息平台，对有违法行为、受到行政处罚的单位和个人相关情况纳入信用记录。 -/
def norm_eed328498255_40 : Norm := ⟨"县级以上地方人民政府水行政主管部门", "建立诚信信息平台，对有违法行为、受到行政处罚的单位和个人相关情况纳入信用记录", .require⟩
theorem cases_eed328498255_40 : Cases norm_eed328498255_40 .aligned .opposed := obligation _ _

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
-/
/- 原文节选　第三条　县级以上地方人民政府应当将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，保障法律援助事业与经济社会协调发展。 -/
def norm_7debec27dd99_3 : Norm := ⟨"县级以上地方人民政府", "将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，保障法律援助事业与经济社会协调发展", .require⟩
theorem cases_7debec27dd99_3 : Cases norm_7debec27dd99_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上地方人民政府司法行政部门应当设立法律援助机构。 -/
def norm_7debec27dd99_5 : Norm := ⟨"县级以上地方人民政府司法行政部门", "设立法律援助机构", .require⟩
theorem cases_7debec27dd99_5 : Cases norm_7debec27dd99_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上地方人民政府司法行政部门应当会同人民法院、人民检察院、公安机关以及政府其他有关部门、群团组织、事业单位、社会组织，建立联席会议制度，研究解决有关法律援助制度建设、特殊困难人员法律援助服务等问题。 -/
def norm_7debec27dd99_8 : Norm := ⟨"县级以上地方人民政府司法行政部门", "会同人民法院、人民检察院、公安机关以及政府其他有关部门、群团组织、事业单位、社会组织，建立联席会议制度，研究解决有关法律援助制度建设、特殊困难人员法律援助服务等问题", .require⟩
theorem cases_7debec27dd99_8 : Cases norm_7debec27dd99_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府司法行政部门应当会同有关单位建立健全法律服务资源依法跨行政区域流动机制，鼓励和支持律师事务所、律师、法律援助志愿者等在法律服务资源相对短缺地区提供法律援助。 -/
def norm_7debec27dd99_16 : Norm := ⟨"省人民政府司法行政部门", "会同有关单位建立健全法律服务资源依法跨行政区域流动机制，鼓励和支持律师事务所、律师、法律援助志愿者等在法律服务资源相对短缺地区提供法律援助", .require⟩
theorem cases_7debec27dd99_16 : Cases norm_7debec27dd99_16 .aligned .opposed := obligation _ _

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
-/
/- 原文节选　第三条　县级以上地方人民政府应当加强对测绘工作的领导，加强基础测绘、应急测绘、国情监测管理和国家版图意识宣传教育，促进地理信息资源共享和应用，推进地理信息产业发展，维护国家主权、安全和利益。 -/
def norm_1e26ca2df728_3 : Norm := ⟨"县级以上地方人民政府", "加强对测绘工作的领导，加强基础测绘、应急测绘、国情监测管理和国家版图意识宣传教育，促进地理信息资源共享和应用，推进地理信息产业发展，维护国家主权、安全和利益", .require⟩
theorem cases_1e26ca2df728_3 : Cases norm_1e26ca2df728_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上地方人民政府应当做好本级卫星导航定位基准站的保护工作，确定单位或者指派专人定期进行检查和维护。 -/
def norm_1e26ca2df728_9 : Norm := ⟨"县级以上地方人民政府", "做好本级卫星导航定位基准站的保护工作，确定单位或者指派专人定期进行检查和维护", .require⟩
theorem cases_1e26ca2df728_9 : Cases norm_1e26ca2df728_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上地方人民政府测绘地理信息主管部门应当通过地理信息公共服务平台发布已建的永久性测量标志、卫星导航定位基准站、测绘仪器计量检定场的分布信息。 -/
def norm_1e26ca2df728_13 : Norm := ⟨"县级以上地方人民政府测绘地理信息主管部门", "通过地理信息公共服务平台发布已建的永久性测量标志、卫星导航定位基准站、测绘仪器计量检定场的分布信息", .require⟩
theorem cases_1e26ca2df728_13 : Cases norm_1e26ca2df728_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得侵占、损毁、拆除或者擅自移动卫星导航定位基准站、测绘仪器计量检定场、地理信息公共服务平台等基础测绘设施，或者从事危害基础测绘设施安全和使用效能的活动。 -/
def norm_1e26ca2df728_14 : Norm := ⟨"任何单位和个人", "侵占、损毁、拆除或者擅自移动卫星导航定位基准站、测绘仪器计量检定场、地理信息公共服务平台等基础测绘设施，或者从事危害基础测绘设施安全和使用效能的活动", .forbid⟩
theorem cases_1e26ca2df728_14 : Cases norm_1e26ca2df728_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　县级以上地方人民政府应当将基础测绘工作所需经费列入本级政府预算。 -/
def norm_1e26ca2df728_16 : Norm := ⟨"县级以上地方人民政府", "将基础测绘工作所需经费列入本级政府预算", .require⟩
theorem cases_1e26ca2df728_16 : Cases norm_1e26ca2df728_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上地方人民政府测绘地理信息主管部门应当统筹协调基础航空摄影和用于测绘的遥感影像的获取和分发工作。 -/
def norm_1e26ca2df728_18 : Norm := ⟨"县级以上地方人民政府测绘地理信息主管部门", "统筹协调基础航空摄影和用于测绘的遥感影像的获取和分发工作", .require⟩
theorem cases_1e26ca2df728_18 : Cases norm_1e26ca2df728_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上地方人民政府测绘地理信息主管部门应当会同其他有关部门，依法组织开展地理国情的常态化监测和专题监测，严格管理、规范使用地理国情监测成果，发挥地理国情监测成果在政府决策、经济社会发展、社会公众服务、生态文明建设和应急救援中的作用。 -/
def norm_1e26ca2df728_20 : Norm := ⟨"县级以上地方人民政府测绘地理信息主管部门", "会同其他有关部门，依法组织开展地理国情的常态化监测和专题监测，严格管理、规范使用地理国情监测成果，发挥地理国情监测成果在政府决策、经济社会发展、社会公众服务、生态文明建设和应急救援中的作用", .require⟩
theorem cases_1e26ca2df728_20 : Cases norm_1e26ca2df728_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上地方人民政府应当将应急测绘纳入政府突发事件应急体系建设。 -/
def norm_1e26ca2df728_21 : Norm := ⟨"县级以上地方人民政府", "将应急测绘纳入政府突发事件应急体系建设", .require⟩
theorem cases_1e26ca2df728_21 : Cases norm_1e26ca2df728_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　测绘单位应当建立健全质量管理体系，对其完成的测绘成果质量负责。 -/
def norm_1e26ca2df728_27 : Norm := ⟨"测绘单位", "建立健全质量管理体系，对其完成的测绘成果质量负责", .require⟩
theorem cases_1e26ca2df728_27 : Cases norm_1e26ca2df728_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上地方人民政府应当建立健全政府部门间地理信息资源共享机制。 -/
def norm_1e26ca2df728_30 : Norm := ⟨"县级以上地方人民政府", "建立健全政府部门间地理信息资源共享机制", .require⟩
theorem cases_1e26ca2df728_30 : Cases norm_1e26ca2df728_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上地方人民政府测绘地理信息主管部门应当会同其他有关部门和单位，推动地理信息资源应用，为各级人民政府履行经济调节、市场监管、社会管理、公共服务、应急救援和生态环境保护等职能提供服务。 -/
def norm_1e26ca2df728_31 : Norm := ⟨"县级以上地方人民政府测绘地理信息主管部门", "会同其他有关部门和单位，推动地理信息资源应用，为各级人民政府履行经济调节、市场监管、社会管理、公共服务、应急救援和生态环境保护等职能提供服务", .require⟩
theorem cases_1e26ca2df728_31 : Cases norm_1e26ca2df728_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上地方人民政府应当鼓励地理信息产业发展，推动地理信息产业结构调整和优化升级，引导地理信息产业与其他产业融合发展，支持企业提供地理信息社会化服务和开发各类地理信息产品，推广使用安全可信的地理信息技术和设备。 -/
def norm_1e26ca2df728_32 : Norm := ⟨"县级以上地方人民政府", "鼓励地理信息产业发展，推动地理信息产业结构调整和优化升级，引导地理信息产业与其他产业融合发展，支持企业提供地理信息社会化服务和开发各类地理信息产品，推广使用安全可信的地理信息技术和设备", .require⟩
theorem cases_1e26ca2df728_32 : Cases norm_1e26ca2df728_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　互联网地图服务单位应当使用经依法审核批准的地图，建立地图数据安全管理制度，采取安全保障措施，定期对互联网地图服务网站进行安全检测。 -/
def norm_1e26ca2df728_36 : Norm := ⟨"互联网地图服务单位", "使用经依法审核批准的地图，建立地图数据安全管理制度，采取安全保障措施，定期对互联网地图服务网站进行安全检测", .require⟩
theorem cases_1e26ca2df728_36 : Cases norm_1e26ca2df728_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　任何测绘单位和个人不得伪造、涂改、转借、转让测绘资质证书和测绘作业证件。 -/
def norm_1e26ca2df728_39 : Norm := ⟨"任何测绘单位和个人", "伪造、涂改、转借、转让测绘资质证书和测绘作业证件", .forbid⟩
theorem cases_1e26ca2df728_39 : Cases norm_1e26ca2df728_39 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　县级以上地方人民政府测绘地理信息主管部门应当会同本级人民政府其他有关部门建立地理信息安全管理制度和技术防控体系，加强对地理信息安全的监督管理。 -/
def norm_1e26ca2df728_41 : Norm := ⟨"县级以上地方人民政府测绘地理信息主管部门", "会同本级人民政府其他有关部门建立地理信息安全管理制度和技术防控体系，加强对地理信息安全的监督管理", .require⟩
theorem cases_1e26ca2df728_41 : Cases norm_1e26ca2df728_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上地方人民政府测绘地理信息主管部门应当建立测绘成果质量监督检查制度，组织开展测绘成果质量监督检查，随机抽检测绘成果质量，并向社会公布监督检查结果。 -/
def norm_1e26ca2df728_42 : Norm := ⟨"县级以上地方人民政府测绘地理信息主管部门", "建立测绘成果质量监督检查制度，组织开展测绘成果质量监督检查，随机抽检测绘成果质量，并向社会公布监督检查结果", .require⟩
theorem cases_1e26ca2df728_42 : Cases norm_1e26ca2df728_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上地方人民政府测绘地理信息主管部门应当对测绘单位实行信用管理，建立与相关部门的信用信息共享机制，加强对测绘单位日常监督管理，依法定期公示其信用信息。 -/
def norm_1e26ca2df728_44 : Norm := ⟨"县级以上地方人民政府测绘地理信息主管部门", "对测绘单位实行信用管理，建立与相关部门的信用信息共享机制，加强对测绘单位日常监督管理，依法定期公示其信用信息", .require⟩
theorem cases_1e26ca2df728_44 : Cases norm_1e26ca2df728_44 .aligned .opposed := obligation _ _

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
-/
/- 原文节选　第三十九条　医疗机构应当按照医疗卫生管理法律、法规和诊疗护理规范提供诊疗护理服务，构成医疗事故的，按照国务院《医疗事故处理条例》处理。 -/
def norm_4ba3cd5029e6_39 : Norm := ⟨"医疗机构", "按照医疗卫生管理法律、法规和诊疗护理规范提供诊疗护理服务，构成医疗事故的，按照国务院《医疗事故处理条例》处理", .require⟩
theorem cases_4ba3cd5029e6_39 : Cases norm_4ba3cd5029e6_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　地方各级人民政府应当加强对消费者权益保护工作的领导、组织、协调、监督工作，依法保护消费者的合法权益。 -/
def norm_4ba3cd5029e6_44 : Norm := ⟨"地方各级人民政府", "加强对消费者权益保护工作的领导、组织、协调、监督工作，依法保护消费者的合法权益", .require⟩
theorem cases_4ba3cd5029e6_44 : Cases norm_4ba3cd5029e6_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当支持保护消费者权益委员会的工作，为其提供必要的工作条件，其经费列入财政预算，保障并监督其正常履行法定职责。 -/
def norm_4ba3cd5029e6_51 : Norm := ⟨"县级以上人民政府", "支持保护消费者权益委员会的工作，为其提供必要的工作条件，其经费列入财政预算，保障并监督其正常履行法定职责", .require⟩
theorem cases_4ba3cd5029e6_51 : Cases norm_4ba3cd5029e6_51 .aligned .opposed := obligation _ _

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
-/
/- 原文节选　第六条　地方各级人民政府应当组织开展经常性的消防宣传教育，提高公民的消防安全意识。 -/
def norm_f0d06874fe7c_6 : Norm := ⟨"地方各级人民政府", "组织开展经常性的消防宣传教育，提高公民的消防安全意识", .require⟩
theorem cases_f0d06874fe7c_6 : Cases norm_f0d06874fe7c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上地方人民政府应当组织消防救援部门及其他有关部门建立完善常态化火灾防范协同机制，积极应用技防、物防措施，开展风险评估、监测预警、督促检查等工作。 -/
def norm_f0d06874fe7c_7 : Norm := ⟨"县级以上地方人民政府", "组织消防救援部门及其他有关部门建立完善常态化火灾防范协同机制，积极应用技防、物防措施，开展风险评估、监测预警、督促检查等工作", .require⟩
theorem cases_f0d06874fe7c_7 : Cases norm_f0d06874fe7c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　消防行业协会应当加强行业自律，组织制定行业管理制度和执业准则，规范行业行为，提高服务质量。 -/
def norm_f0d06874fe7c_18 : Norm := ⟨"消防行业协会", "加强行业自律，组织制定行业管理制度和执业准则，规范行业行为，提高服务质量", .require⟩
theorem cases_f0d06874fe7c_18 : Cases norm_f0d06874fe7c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上地方人民政府应当按照国土空间总体规划组织编制消防专项规划，并将其主要内容纳入详细规划。 -/
def norm_f0d06874fe7c_22 : Norm := ⟨"县级以上地方人民政府", "按照国土空间总体规划组织编制消防专项规划，并将其主要内容纳入详细规划", .require⟩
theorem cases_f0d06874fe7c_22 : Cases norm_f0d06874fe7c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　地方各级人民政府应当加强城乡公共消防设施的建设、维护和管理，保证公共消防设施与其他公共基础设施统一规划、同步建设、同步投入使用。 -/
def norm_f0d06874fe7c_23 : Norm := ⟨"地方各级人民政府", "加强城乡公共消防设施的建设、维护和管理，保证公共消防设施与其他公共基础设施统一规划、同步建设、同步投入使用", .require⟩
theorem cases_f0d06874fe7c_23 : Cases norm_f0d06874fe7c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上地方人民政府应当推进智慧消防建设，运用大数据、物联网等现代信息技术，为消防安全风险评估、火灾预防、火灾扑救和应急救援提供技术支持。 -/
def norm_f0d06874fe7c_24 : Norm := ⟨"县级以上地方人民政府", "推进智慧消防建设，运用大数据、物联网等现代信息技术，为消防安全风险评估、火灾预防、火灾扑救和应急救援提供技术支持", .require⟩
theorem cases_f0d06874fe7c_24 : Cases norm_f0d06874fe7c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府消防救援部门应当建立健全消防安全专家库，为火灾预防、火灾扑救和应急救援等工作提供决策建议。 -/
def norm_f0d06874fe7c_25 : Norm := ⟨"省人民政府消防救援部门", "建立健全消防安全专家库，为火灾预防、火灾扑救和应急救援等工作提供决策建议", .require⟩
theorem cases_f0d06874fe7c_25 : Cases norm_f0d06874fe7c_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　建设工程施工单位应当对施工现场的消防安全负责，明确施工现场消防安全责任，落实消防安全管理制度，设置符合规定的临时消防给水设施，配备必要的灭火器材，设置消防车通道并保持畅通，严格火源、电源以及易燃易爆和可燃物品的管理，消除火灾隐患。 -/
def norm_f0d06874fe7c_40 : Norm := ⟨"建设工程施工单位", "对施工现场的消防安全负责，明确施工现场消防安全责任，落实消防安全管理制度，设置符合规定的临时消防给水设施，配备必要的灭火器材，设置消防车通道并保持畅通，严格火源、电源以及易燃易爆和可燃物品的管理，消除火灾隐患", .require⟩
theorem cases_f0d06874fe7c_40 : Cases norm_f0d06874fe7c_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　地方各级人民政府应当整合文化教育服务资源，通过消防安全主题公园、科普教育基地、防灾减灾馆等方式，打造消防宣传阵地。 -/
def norm_f0d06874fe7c_44 : Norm := ⟨"地方各级人民政府", "整合文化教育服务资源，通过消防安全主题公园、科普教育基地、防灾减灾馆等方式，打造消防宣传阵地", .require⟩
theorem cases_f0d06874fe7c_44 : Cases norm_f0d06874fe7c_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上地方人民政府应当按照国家规定建立国家综合性消防救援队、专职消防队，配备消防装备，加强消防技术人才培养，保障火灾预防、火灾扑救和应急救援工作。 -/
def norm_f0d06874fe7c_47 : Norm := ⟨"县级以上地方人民政府", "按照国家规定建立国家综合性消防救援队、专职消防队，配备消防装备，加强消防技术人才培养，保障火灾预防、火灾扑救和应急救援工作", .require⟩
theorem cases_f0d06874fe7c_47 : Cases norm_f0d06874fe7c_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　地方各级人民政府应当组织制定本地区火灾事故应急预案，建立常态化协作机制和火灾与应急救援联动机制，定期组织开展演练。 -/
def norm_f0d06874fe7c_57 : Norm := ⟨"地方各级人民政府", "组织制定本地区火灾事故应急预案，建立常态化协作机制和火灾与应急救援联动机制，定期组织开展演练", .require⟩
theorem cases_f0d06874fe7c_57 : Cases norm_f0d06874fe7c_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　消防救援部门应当根据本地区火灾发生规律、特点和火灾多发季节、重大节日、重大活动以及产业分布等消防安全需要，制定监督检查计划，组织开展监督检查工作。 -/
def norm_f0d06874fe7c_62 : Norm := ⟨"消防救援部门", "根据本地区火灾发生规律、特点和火灾多发季节、重大节日、重大活动以及产业分布等消防安全需要，制定监督检查计划，组织开展监督检查工作", .require⟩
theorem cases_f0d06874fe7c_62 : Cases norm_f0d06874fe7c_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　消防救援部门应当会同公安、住房城乡建设、市场监督管理等部门建立健全行政执法协作机制。 -/
def norm_f0d06874fe7c_64 : Norm := ⟨"消防救援部门", "会同公安、住房城乡建设、市场监督管理等部门建立健全行政执法协作机制", .require⟩
theorem cases_f0d06874fe7c_64 : Cases norm_f0d06874fe7c_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　县级以上地方人民政府应当建立健全消防工作考核评价体系，明确消防工作目标，将消防工作目标完成情况纳入对本级人民政府负有消防安全监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，将相关部门消防安全履职尽责情况纳入年度部门绩效考核。 -/
def norm_f0d06874fe7c_67 : Norm := ⟨"县级以上地方人民政府", "建立健全消防工作考核评价体系，明确消防工作目标，将消防工作目标完成情况纳入对本级人民政府负有消防安全监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，将相关部门消防安全履职尽责情况纳入年度部门绩效考核", .require⟩
theorem cases_f0d06874fe7c_67 : Cases norm_f0d06874fe7c_67 .aligned .opposed := obligation _ _

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
-/
/- 原文节选　第三条　港口所在地的县级以上人民政府应当将港口的发展纳入国民经济和社会发展规划，统筹港口物流、仓储和临港工业布局，加大对港口公用基础设施的建设、维护和管理的投入，完善港口功能，提高港口的现代化服务水平。 -/
def norm_23adc7135764_3 : Norm := ⟨"港口所在地的县级以上人民政府", "将港口的发展纳入国民经济和社会发展规划，统筹港口物流、仓储和临港工业布局，加大对港口公用基础设施的建设、维护和管理的投入，完善港口功能，提高港口的现代化服务水平", .require⟩
theorem cases_23adc7135764_3 : Cases norm_23adc7135764_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　港口所在地的县级以上人民政府应当根据港口规划勘定港口区域界线。 -/
def norm_23adc7135764_9 : Norm := ⟨"港口所在地的县级以上人民政府", "根据港口规划勘定港口区域界线", .require⟩
theorem cases_23adc7135764_9 : Cases norm_23adc7135764_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　港口所在地的县级以上人民政府应当投入必要的资金用于港口公用的航道、锚地、导流堤、护岸等基础设施的建设和维护，组织建设与港口相配套的航道、铁路、公路、给排水、供电、通信等设施。 -/
def norm_23adc7135764_10 : Norm := ⟨"港口所在地的县级以上人民政府", "投入必要的资金用于港口公用的航道、锚地、导流堤、护岸等基础设施的建设和维护，组织建设与港口相配套的航道、铁路、公路、给排水、供电、通信等设施", .require⟩
theorem cases_23adc7135764_10 : Cases norm_23adc7135764_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　港口项目建设单位应当按照安全防护措施和环境保护措施的要求组织项目建设，并承担安全和环境保护的主体责任。 -/
def norm_23adc7135764_13 : Norm := ⟨"港口项目建设单位", "按照安全防护措施和环境保护措施的要求组织项目建设，并承担安全和环境保护的主体责任", .require⟩
theorem cases_23adc7135764_13 : Cases norm_23adc7135764_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　港口经营人不得为无经营资格的船舶、超越经营范围的船舶或者无船舶证书、无船员证书的船舶提供港口服务。 -/
def norm_23adc7135764_20 : Norm := ⟨"港口经营人", "为无经营资格的船舶、超越经营范围的船舶或者无船舶证书、无船员证书的船舶提供港口服务", .forbid⟩
theorem cases_23adc7135764_20 : Cases norm_23adc7135764_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　港口经营人应当遵守国家有关港口经营性收费的规定，并在其经营场所公布经营服务的收费项目和收费标准，使用国家规定的港口经营票据。 -/
def norm_23adc7135764_21 : Norm := ⟨"港口经营人", "遵守国家有关港口经营性收费的规定，并在其经营场所公布经营服务的收费项目和收费标准，使用国家规定的港口经营票据", .require⟩
theorem cases_23adc7135764_21 : Cases norm_23adc7135764_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　港口经营人应当优先安排抢险救灾和国防建设急需物资的港口作业。 -/
def norm_23adc7135764_22 : Norm := ⟨"港口经营人", "优先安排抢险救灾和国防建设急需物资的港口作业", .require⟩
theorem cases_23adc7135764_22 : Cases norm_23adc7135764_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　港口经营人应当按照国家有关规定，及时向所在地的县级以上港口行政管理部门和有关部门如实提供港口统计资料及相关信息。 -/
def norm_23adc7135764_23 : Norm := ⟨"港口经营人", "按照国家有关规定，及时向所在地的县级以上港口行政管理部门和有关部门如实提供港口统计资料及相关信息", .require⟩
theorem cases_23adc7135764_23 : Cases norm_23adc7135764_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　港口行政管理部门应当依法对港口安全生产工作实施监督管理，制定可能危及社会公共安全的港口危险货物事故应急预案、重大生产安全事故的旅客紧急疏散和救援预案、环境污染事故应急预案以及预防自然灾害预案，建立健全港口重大生产安全事故的应急救援体系，将应急预案报同级人民政府批准后公布。 -/
def norm_23adc7135764_25 : Norm := ⟨"港口行政管理部门", "依法对港口安全生产工作实施监督管理，制定可能危及社会公共安全的港口危险货物事故应急预案、重大生产安全事故的旅客紧急疏散和救援预案、环境污染事故应急预案以及预防自然灾害预案，建立健全港口重大生产安全事故的应急救援体系，将应急预案报同级人民政府批准后公布", .require⟩
theorem cases_23adc7135764_25 : Cases norm_23adc7135764_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　港口经营人应当按照国家规定设置环保处理设施，配备消防、防污染应急器材和监视、监控装置，并保持良好的使用状态，防止对港口水域、码头以及周围环境的污染和危害。 -/
def norm_23adc7135764_31 : Norm := ⟨"港口经营人", "按照国家规定设置环保处理设施，配备消防、防污染应急器材和监视、监控装置，并保持良好的使用状态，防止对港口水域、码头以及周围环境的污染和危害", .require⟩
theorem cases_23adc7135764_31 : Cases norm_23adc7135764_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　港口所在地的港口行政管理部门应当组织制定港口章程，并按照规定报经同级人民政府批准后向社会公布。 -/
def norm_23adc7135764_32 : Norm := ⟨"港口所在地的港口行政管理部门", "组织制定港口章程，并按照规定报经同级人民政府批准后向社会公布", .require⟩
theorem cases_23adc7135764_32 : Cases norm_23adc7135764_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上港口行政管理部门应当依法加强对港口规划的实施、港口建设和岸线使用、港口经营、港口安全生产与保护的监督检查。 -/
def norm_23adc7135764_33 : Norm := ⟨"县级以上港口行政管理部门", "依法加强对港口规划的实施、港口建设和岸线使用、港口经营、港口安全生产与保护的监督检查", .require⟩
theorem cases_23adc7135764_33 : Cases norm_23adc7135764_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上港口行政管理部门应当依法做好港口的统计工作，建立港口统计信息发布制度和统计信息共享机制，及时发布港口公共信息，并为港口经营人、旅客和货主提供信息咨询服务。 -/
def norm_23adc7135764_34 : Norm := ⟨"县级以上港口行政管理部门", "依法做好港口的统计工作，建立港口统计信息发布制度和统计信息共享机制，及时发布港口公共信息，并为港口经营人、旅客和货主提供信息咨询服务", .require⟩
theorem cases_23adc7135764_34 : Cases norm_23adc7135764_34 .aligned .opposed := obligation _ _

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
-/
/- 原文节选　第四条　县级以上地方人民政府应当加强对湿地保护工作的领导，对本行政区域内的各级各类湿地保护负责，将湿地保护纳入国民经济和社会发展规划，建立健全湿地保护协作协调机制，研究解决湿地保护工作中的重大问题，并将开展湿地保护工作所需经费按照事权划分原则列入预算。 -/
def norm_885e8e373a45_4 : Norm := ⟨"县级以上地方人民政府", "加强对湿地保护工作的领导，对本行政区域内的各级各类湿地保护负责，将湿地保护纳入国民经济和社会发展规划，建立健全湿地保护协作协调机制，研究解决湿地保护工作中的重大问题，并将开展湿地保护工作所需经费按照事权划分原则列入预算", .require⟩
theorem cases_885e8e373a45_4 : Cases norm_885e8e373a45_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府及其有关部门应当根据湿地保护规划和湿地保护需要，依法将湿地纳入以国家公园为主体的自然保护地体系，依托按照国家规定设立的各自然保护地管理机构进行管理。 -/
def norm_885e8e373a45_6 : Norm := ⟨"省人民政府及其有关部门", "根据湿地保护规划和湿地保护需要，依法将湿地纳入以国家公园为主体的自然保护地体系，依托按照国家规定设立的各自然保护地管理机构进行管理", .require⟩
theorem cases_885e8e373a45_6 : Cases norm_885e8e373a45_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上地方人民政府应当组织林业草原、自然资源、水行政、住房城乡建设、生态环境、农业农村等有关主管部门建立湿地保护协作和信息通报机制。 -/
def norm_885e8e373a45_7 : Norm := ⟨"县级以上地方人民政府", "组织林业草原、自然资源、水行政、住房城乡建设、生态环境、农业农村等有关主管部门建立湿地保护协作和信息通报机制", .require⟩
theorem cases_885e8e373a45_7 : Cases norm_885e8e373a45_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府自然资源主管部门应当会同林业草原等有关部门，按照国家要求定期开展本行政区域内湿地资源调查评价工作，建立全省湿地资源数据库以及统一的信息发布和共享机制。 -/
def norm_885e8e373a45_10 : Norm := ⟨"省人民政府自然资源主管部门", "会同林业草原等有关部门，按照国家要求定期开展本行政区域内湿地资源调查评价工作，建立全省湿地资源数据库以及统一的信息发布和共享机制", .require⟩
theorem cases_885e8e373a45_10 : Cases norm_885e8e373a45_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上地方人民政府林业草原主管部门应当会同发展改革、财政、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化和旅游等有关主管部门依据本级国土空间规划和上一级湿地保护规划，编制本行政区域内的湿地保护规划，报同级人民政府批准后组织实施。 -/
def norm_885e8e373a45_16 : Norm := ⟨"县级以上地方人民政府林业草原主管部门", "会同发展改革、财政、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化和旅游等有关主管部门依据本级国土空间规划和上一级湿地保护规划，编制本行政区域内的湿地保护规划，报同级人民政府批准后组织实施", .require⟩
theorem cases_885e8e373a45_16 : Cases norm_885e8e373a45_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府林业草原主管部门应当建立湿地保护专家库，为湿地保护规划和名录编制、制定相关标准以及实施生态修复等提供技术咨询及评估论证等服务。 -/
def norm_885e8e373a45_17 : Norm := ⟨"省人民政府林业草原主管部门", "建立湿地保护专家库，为湿地保护规划和名录编制、制定相关标准以及实施生态修复等提供技术咨询及评估论证等服务", .require⟩
theorem cases_885e8e373a45_17 : Cases norm_885e8e373a45_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府林业草原主管部门应当建立全省湿地监测系统，统筹布局湿地监测站（点），并按照有关规定开展省级重要湿地动态监测，及时掌握湿地分布、面积、水量、生物多样性、受威胁状况等变化信息，依据监测数据对省级重要湿地生态状况进行评估，按照规定发布预警信息。 -/
def norm_885e8e373a45_19 : Norm := ⟨"省人民政府林业草原主管部门", "建立全省湿地监测系统，统筹布局湿地监测站（点），并按照有关规定开展省级重要湿地动态监测，及时掌握湿地分布、面积、水量、生物多样性、受威胁状况等变化信息，依据监测数据对省级重要湿地生态状况进行评估，按照规定发布预警信息", .require⟩
theorem cases_885e8e373a45_19 : Cases norm_885e8e373a45_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　地方各级人民政府和县级以上地方人民政府有关部门应当保障湿地所有者、使用者的合法权益，引导当地村（居）民在符合法律法规和湿地保护要求的前提下建设、利用必要的生产生活设施，开展必要的种植、养殖、放牧、采集等生产活动。 -/
def norm_885e8e373a45_22 : Norm := ⟨"地方各级人民政府和县级以上地方人民政府有关部门", "保障湿地所有者、使用者的合法权益，引导当地村（居）民在符合法律法规和湿地保护要求的前提下建设、利用必要的生产生活设施，开展必要的种植、养殖、放牧、采集等生产活动", .require⟩
theorem cases_885e8e373a45_22 : Cases norm_885e8e373a45_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上地方人民政府农业农村主管部门应当加强对本行政区域内湿地及其周边区域的农作物种植、畜禽养殖、水产养殖等活动的监督管理，采取措施预防和控制农业生产活动对湿地及其生物多样性的不利影响。 -/
def norm_885e8e373a45_26 : Norm := ⟨"县级以上地方人民政府农业农村主管部门", "加强对本行政区域内湿地及其周边区域的农作物种植、畜禽养殖、水产养殖等活动的监督管理，采取措施预防和控制农业生产活动对湿地及其生物多样性的不利影响", .require⟩
theorem cases_885e8e373a45_26 : Cases norm_885e8e373a45_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地方各级人民政府和县级以上地方人民政府水行政主管部门应当加强对本行政区域河流、湖泊范围内湿地的管理和保护，因地制宜采取水系连通、清淤疏浚、水源涵养与水土保持等治理修复措施，严格控制河流源头和蓄滞洪区、水土流失严重区等区域的湿地开发利用活动，减轻对湿地及其生物多样性的不利影响。 -/
def norm_885e8e373a45_28 : Norm := ⟨"地方各级人民政府和县级以上地方人民政府水行政主管部门", "加强对本行政区域河流、湖泊范围内湿地的管理和保护，因地制宜采取水系连通、清淤疏浚、水源涵养与水土保持等治理修复措施，严格控制河流源头和蓄滞洪区、水土流失严重区等区域的湿地开发利用活动，减轻对湿地及其生物多样性的不利影响", .require⟩
theorem cases_885e8e373a45_28 : Cases norm_885e8e373a45_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　地方各级人民政府和县级以上地方人民政府住房城乡建设主管部门应当加强对本行政区域内城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能。 -/
def norm_885e8e373a45_29 : Norm := ⟨"地方各级人民政府和县级以上地方人民政府住房城乡建设主管部门", "加强对本行政区域内城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能", .require⟩
theorem cases_885e8e373a45_29 : Cases norm_885e8e373a45_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上地方人民政府应当坚持自然恢复为主、自然恢复和人工修复相结合的原则，加强湿地修复工作，恢复湿地面积，提高湿地生态系统质量。 -/
def norm_885e8e373a45_30 : Norm := ⟨"县级以上地方人民政府", "坚持自然恢复为主、自然恢复和人工修复相结合的原则，加强湿地修复工作，恢复湿地面积，提高湿地生态系统质量", .require⟩
theorem cases_885e8e373a45_30 : Cases norm_885e8e373a45_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上地方人民政府应当依据长江保护法、黄河保护法、青藏高原生态保护法等有关法律法规的规定，统筹开展水源涵养区和水源补给区的水土保持、水污染防治、退化沼泽和岸线修复等湿地生态保护修复工作。 -/
def norm_885e8e373a45_31 : Norm := ⟨"县级以上地方人民政府", "依据长江保护法、黄河保护法、青藏高原生态保护法等有关法律法规的规定，统筹开展水源涵养区和水源补给区的水土保持、水污染防治、退化沼泽和岸线修复等湿地生态保护修复工作", .require⟩
theorem cases_885e8e373a45_31 : Cases norm_885e8e373a45_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府林业草原主管部门应当会同有关部门，根据泥炭沼泽湿地资源调查情况，建立全省泥炭沼泽湿地资源数据库，掌握泥炭沼泽湿地的分布、面积、泥炭厚度、植被、生物量等数据信息，并按照有关规定向社会公布泥炭沼泽湿地的分布、面积和四至范围。 -/
def norm_885e8e373a45_34 : Norm := ⟨"省人民政府林业草原主管部门", "会同有关部门，根据泥炭沼泽湿地资源调查情况，建立全省泥炭沼泽湿地资源数据库，掌握泥炭沼泽湿地的分布、面积、泥炭厚度、植被、生物量等数据信息，并按照有关规定向社会公布泥炭沼泽湿地的分布、面积和四至范围", .require⟩
theorem cases_885e8e373a45_34 : Cases norm_885e8e373a45_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　泥炭沼泽湿地所在地县级以上地方人民政府林业草原主管部门应当加强对泥炭沼泽湿地的动态监测，及时掌握泥炭沼泽湿地的现状、受威胁状况以及保护修复情况等信息，定期对泥炭沼泽湿地进行评估，发布预警信息。 -/
def norm_885e8e373a45_36 : Norm := ⟨"泥炭沼泽湿地所在地县级以上地方人民政府林业草原主管部门", "加强对泥炭沼泽湿地的动态监测，及时掌握泥炭沼泽湿地的现状、受威胁状况以及保护修复情况等信息，定期对泥炭沼泽湿地进行评估，发布预警信息", .require⟩
theorem cases_885e8e373a45_36 : Cases norm_885e8e373a45_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上地方人民政府应当组织林业草原等有关部门对退化或者受损的泥炭沼泽湿地进行修复，并根据泥炭沼泽湿地的类型、发育状况和退化程度等采取相应的修复措施，逐步恢复泥炭沼泽湿地固碳、涵养水源等生态功能，维护泥炭沼泽湿地生态系统的完整性、原真性和稳定性。 -/
def norm_885e8e373a45_38 : Norm := ⟨"县级以上地方人民政府", "组织林业草原等有关部门对退化或者受损的泥炭沼泽湿地进行修复，并根据泥炭沼泽湿地的类型、发育状况和退化程度等采取相应的修复措施，逐步恢复泥炭沼泽湿地固碳、涵养水源等生态功能，维护泥炭沼泽湿地生态系统的完整性、原真性和稳定性", .require⟩
theorem cases_885e8e373a45_38 : Cases norm_885e8e373a45_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上地方人民政府及其有关部门应当定期检查和评估湿地保护规划实施情况，加强对湿地保护情况的监督。 -/
def norm_885e8e373a45_39 : Norm := ⟨"县级以上地方人民政府及其有关部门", "定期检查和评估湿地保护规划实施情况，加强对湿地保护情况的监督", .require⟩
theorem cases_885e8e373a45_39 : Cases norm_885e8e373a45_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上地方人民政府应当将湿地保护纳入本级人民政府有关部门综合绩效评价内容。 -/
def norm_885e8e373a45_40 : Norm := ⟨"县级以上地方人民政府", "将湿地保护纳入本级人民政府有关部门综合绩效评价内容", .require⟩
theorem cases_885e8e373a45_40 : Cases norm_885e8e373a45_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上地方人民政府及其有关部门应当加强湿地保护监督管理能力建设，提高科技化、信息化水平，建立行政执法协调机制，对跨行政区域以及重大违法案件，依法开展联合执法。 -/
def norm_885e8e373a45_42 : Norm := ⟨"县级以上地方人民政府及其有关部门", "加强湿地保护监督管理能力建设，提高科技化、信息化水平，建立行政执法协调机制，对跨行政区域以及重大违法案件，依法开展联合执法", .require⟩
theorem cases_885e8e373a45_42 : Cases norm_885e8e373a45_42 .aligned .opposed := obligation _ _

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
-/
/- 原文节选　第八条　烟草专卖行政主管部门应当加强烟草种质资源管理和烟草种子销售监管。 -/
def norm_faf0861f09f6_8 : Norm := ⟨"烟草专卖行政主管部门", "加强烟草种质资源管理和烟草种子销售监管", .require⟩
theorem cases_faf0861f09f6_8 : Cases norm_faf0861f09f6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　烟草专卖行政主管部门应当会同公安、交通运输、邮政管理、海关等部门建立信息共享、线索移交和执法协作工作机制，利用信息化手段加强对烟草专卖品的监控和溯源管理。 -/
def norm_faf0861f09f6_15 : Norm := ⟨"烟草专卖行政主管部门", "会同公安、交通运输、邮政管理、海关等部门建立信息共享、线索移交和执法协作工作机制，利用信息化手段加强对烟草专卖品的监控和溯源管理", .require⟩
theorem cases_faf0861f09f6_15 : Cases norm_faf0861f09f6_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　烟草专卖行政主管部门应当加强行政执法队伍建设，落实各项行政执法制度，规范执法程序，加强对行政执法的监督检查。 -/
def norm_faf0861f09f6_20 : Norm := ⟨"烟草专卖行政主管部门", "加强行政执法队伍建设，落实各项行政执法制度，规范执法程序，加强对行政执法的监督检查", .require⟩
theorem cases_faf0861f09f6_20 : Cases norm_faf0861f09f6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　烟草专卖行政主管部门应当会同司法机关完善行政执法与刑事司法衔接机制，将涉嫌犯罪的案件及时移送公安机关处理。 -/
def norm_faf0861f09f6_23 : Norm := ⟨"烟草专卖行政主管部门", "会同司法机关完善行政执法与刑事司法衔接机制，将涉嫌犯罪的案件及时移送公安机关处理", .require⟩
theorem cases_faf0861f09f6_23 : Cases norm_faf0861f09f6_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省烟草专卖行政主管部门应当依照国家相关规定明确各类涉烟产品属性和范围。 -/
def norm_faf0861f09f6_24 : Norm := ⟨"省烟草专卖行政主管部门", "依照国家相关规定明确各类涉烟产品属性和范围", .require⟩
theorem cases_faf0861f09f6_24 : Cases norm_faf0861f09f6_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　烟草专卖行政主管部门应当依法将涉烟失信信息纳入国家企业信用信息公示系统、省社会信用信息平台，予以公示，依法实施守信激励和失信惩戒。 -/
def norm_faf0861f09f6_25 : Norm := ⟨"烟草专卖行政主管部门", "依法将涉烟失信信息纳入国家企业信用信息公示系统、省社会信用信息平台，予以公示，依法实施守信激励和失信惩戒", .require⟩
theorem cases_faf0861f09f6_25 : Cases norm_faf0861f09f6_25 .aligned .opposed := obligation _ _

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
-/
/- 原文节选　第七条　燃气企业应当履行安全生产主体责任，建立健全并严格执行安全管理制度，负责燃气经营服务全过程的安全管理，加强对燃气使用安全的服务指导、技术保障和安全知识宣传。 -/
def norm_ce5c5d4d2554_7 : Norm := ⟨"燃气企业", "履行安全生产主体责任，建立健全并严格执行安全管理制度，负责燃气经营服务全过程的安全管理，加强对燃气使用安全的服务指导、技术保障和安全知识宣传", .require⟩
theorem cases_ce5c5d4d2554_7 : Cases norm_ce5c5d4d2554_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　燃气行业协会应当根据法律、法规和国家有关规定，加强行业诚信自律建设，制定行业行为准则和服务规范，提供行业信息和资讯，组织培训和交流，促进燃气企业提高安全、技术和服务水平。 -/
def norm_ce5c5d4d2554_10 : Norm := ⟨"燃气行业协会", "根据法律、法规和国家有关规定，加强行业诚信自律建设，制定行业行为准则和服务规范，提供行业信息和资讯，组织培训和交流，促进燃气企业提高安全、技术和服务水平", .require⟩
theorem cases_ce5c5d4d2554_10 : Cases norm_ce5c5d4d2554_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上地方人民政府及其燃气管理部门和其他负有燃气管理职责的部门应当采取措施，支持和推广安全、节能、高效、环保的燃气新技术、新工艺、新产品、新材料，鼓励和支持燃气科技创新。 -/
def norm_ce5c5d4d2554_12 : Norm := ⟨"县级以上地方人民政府及其燃气管理部门和其他负有燃气管理职责的部门", "采取措施，支持和推广安全、节能、高效、环保的燃气新技术、新工艺、新产品、新材料，鼓励和支持燃气科技创新", .require⟩
theorem cases_ce5c5d4d2554_12 : Cases norm_ce5c5d4d2554_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上地方人民政府燃气管理部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划、能源规划以及上一级相关规划，广泛征求有关部门、专家、社会公众的意见，组织编制本行政区域内的燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案。 -/
def norm_ce5c5d4d2554_13 : Norm := ⟨"县级以上地方人民政府燃气管理部门", "会同有关部门，依据国民经济和社会发展规划、国土空间规划、能源规划以及上一级相关规划，广泛征求有关部门、专家、社会公众的意见，组织编制本行政区域内的燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案", .require⟩
theorem cases_ce5c5d4d2554_13 : Cases norm_ce5c5d4d2554_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上地方人民政府应当根据燃气发展规划的要求，加大对燃气设施建设和智能化改造的投入，鼓励社会资金投资建设燃气设施。 -/
def norm_ce5c5d4d2554_16 : Norm := ⟨"县级以上地方人民政府", "根据燃气发展规划的要求，加大对燃气设施建设和智能化改造的投入，鼓励社会资金投资建设燃气设施", .require⟩
theorem cases_ce5c5d4d2554_16 : Cases norm_ce5c5d4d2554_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供应燃气气源的企业应当确保气源符合国家标准，并向取得相关许可的燃气企业提供燃气质量检测报告。 -/
def norm_ce5c5d4d2554_25 : Norm := ⟨"供应燃气气源的企业", "确保气源符合国家标准，并向取得相关许可的燃气企业提供燃气质量检测报告", .require⟩
theorem cases_ce5c5d4d2554_25 : Cases norm_ce5c5d4d2554_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　燃气经营企业应当和燃气用户签订供用气合同，并按照供用气合同提供服务。 -/
def norm_ce5c5d4d2554_28 : Norm := ⟨"燃气经营企业", "和燃气用户签订供用气合同，并按照供用气合同提供服务", .require⟩
theorem cases_ce5c5d4d2554_28 : Cases norm_ce5c5d4d2554_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　燃气经营企业应当向燃气用户持续、稳定、安全供应符合国家质量标准的燃气。 -/
def norm_ce5c5d4d2554_29 : Norm := ⟨"燃气经营企业", "向燃气用户持续、稳定、安全供应符合国家质量标准的燃气", .require⟩
theorem cases_ce5c5d4d2554_29 : Cases norm_ce5c5d4d2554_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　管道燃气经营企业应当按照法律、法规和国家有关标准，定期免费为燃气用户提供室内燃气设施的安全检查服务和用气设施、用气场所的安全指导服务。 -/
def norm_ce5c5d4d2554_30 : Norm := ⟨"管道燃气经营企业", "按照法律、法规和国家有关标准，定期免费为燃气用户提供室内燃气设施的安全检查服务和用气设施、用气场所的安全指导服务", .require⟩
theorem cases_ce5c5d4d2554_30 : Cases norm_ce5c5d4d2554_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　管道燃气经营企业应当按照燃气计量装置实际显示的数量和符合国家价格政策的气价收取燃气费。 -/
def norm_ce5c5d4d2554_32 : Norm := ⟨"管道燃气经营企业", "按照燃气计量装置实际显示的数量和符合国家价格政策的气价收取燃气费", .require⟩
theorem cases_ce5c5d4d2554_32 : Cases norm_ce5c5d4d2554_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　瓶装燃气企业应当遵守法律、法规和国家规定的储存、充装、装卸、运输等安全标准和相关技术规范。 -/
def norm_ce5c5d4d2554_34 : Norm := ⟨"瓶装燃气企业", "遵守法律、法规和国家规定的储存、充装、装卸、运输等安全标准和相关技术规范", .require⟩
theorem cases_ce5c5d4d2554_34 : Cases norm_ce5c5d4d2554_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　燃气企业应当制定燃气用户服务规程，公布服务标准，提高服务质量。 -/
def norm_ce5c5d4d2554_37 : Norm := ⟨"燃气企业", "制定燃气用户服务规程，公布服务标准，提高服务质量", .require⟩
theorem cases_ce5c5d4d2554_37 : Cases norm_ce5c5d4d2554_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上地方人民政府燃气管理部门应当会同自然资源等有关部门按照国家有关标准和规定，划定燃气设施保护范围，并向社会公布。 -/
def norm_ce5c5d4d2554_46 : Norm := ⟨"县级以上地方人民政府燃气管理部门", "会同自然资源等有关部门按照国家有关标准和规定，划定燃气设施保护范围，并向社会公布", .require⟩
theorem cases_ce5c5d4d2554_46 : Cases norm_ce5c5d4d2554_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上地方人民政府应当加强燃气安全的监督管理和事故预防，推进燃气安全管理信息化建设，提高燃气行业安全管理、事故预防和应急处置综合能力。 -/
def norm_ce5c5d4d2554_54 : Norm := ⟨"县级以上地方人民政府", "加强燃气安全的监督管理和事故预防，推进燃气安全管理信息化建设，提高燃气行业安全管理、事故预防和应急处置综合能力", .require⟩
theorem cases_ce5c5d4d2554_54 : Cases norm_ce5c5d4d2554_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上地方人民政府应当组织编制燃气安全事故应急预案。 -/
def norm_ce5c5d4d2554_57 : Norm := ⟨"县级以上地方人民政府", "组织编制燃气安全事故应急预案", .require⟩
theorem cases_ce5c5d4d2554_57 : Cases norm_ce5c5d4d2554_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上地方人民政府应当建立健全燃气应急储备制度，组织编制燃气供应保障应急预案，保障对燃气应急储备设施建设的投入，采取措施提高燃气应急保障能力。 -/
def norm_ce5c5d4d2554_58 : Norm := ⟨"县级以上地方人民政府", "建立健全燃气应急储备制度，组织编制燃气供应保障应急预案，保障对燃气应急储备设施建设的投入，采取措施提高燃气应急保障能力", .require⟩
theorem cases_ce5c5d4d2554_58 : Cases norm_ce5c5d4d2554_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　燃气企业应当向社会公布二十四小时抢险抢修电话。 -/
def norm_ce5c5d4d2554_61 : Norm := ⟨"燃气企业", "向社会公布二十四小时抢险抢修电话", .require⟩
theorem cases_ce5c5d4d2554_61 : Cases norm_ce5c5d4d2554_61 .aligned .opposed := obligation _ _

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
-/
/- 原文节选　第四条　县级以上地方人民政府应当加强对本行政区域爱国卫生与健康促进工作的领导，将其纳入国民经济和社会发展规划，制定和完善相关政策措施，组织开展爱国卫生与健康促进工作，将公民主要健康指标改善情况纳入政府目标责任考核，所需经费列入本级预算并统筹做好经费保障。 -/
def norm_8e0aa98900ac_4 : Norm := ⟨"县级以上地方人民政府", "加强对本行政区域爱国卫生与健康促进工作的领导，将其纳入国民经济和社会发展规划，制定和完善相关政策措施，组织开展爱国卫生与健康促进工作，将公民主要健康指标改善情况纳入政府目标责任考核，所需经费列入本级预算并统筹做好经费保障", .require⟩
theorem cases_8e0aa98900ac_4 : Cases norm_8e0aa98900ac_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　公民应当树立对自己健康负责的理念，主动学习健康知识，提升健康素养，加强健康管理，践行文明健康、绿色环保的生活方式。 -/
def norm_8e0aa98900ac_6 : Norm := ⟨"公民", "树立对自己健康负责的理念，主动学习健康知识，提升健康素养，加强健康管理，践行文明健康、绿色环保的生活方式", .require⟩
theorem cases_8e0aa98900ac_6 : Cases norm_8e0aa98900ac_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上地方人民政府及其有关部门应当通过多种形式组织开展爱国卫生与健康促进宣传教育，引导公民积极参与相关活动，宣传展示健康生活，提升全民健康素养。 -/
def norm_8e0aa98900ac_11 : Norm := ⟨"县级以上地方人民政府及其有关部门", "通过多种形式组织开展爱国卫生与健康促进宣传教育，引导公民积极参与相关活动，宣传展示健康生活，提升全民健康素养", .require⟩
theorem cases_8e0aa98900ac_11 : Cases norm_8e0aa98900ac_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上地方人民政府卫生健康主管部门应当将健康教育纳入爱国卫生与健康促进相关规划、计划并组织实施。 -/
def norm_8e0aa98900ac_13 : Norm := ⟨"县级以上地方人民政府卫生健康主管部门", "将健康教育纳入爱国卫生与健康促进相关规划、计划并组织实施", .require⟩
theorem cases_8e0aa98900ac_13 : Cases norm_8e0aa98900ac_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上地方人民政府卫生健康主管部门应当会同有关部门建立健康知识和技能核心信息发布制度，完善健康科普专家库和资源库，通过卫生健康公共服务平台、公益热线等多种形式，向社会公众提供科学、准确、权威的健康信息。 -/
def norm_8e0aa98900ac_14 : Norm := ⟨"县级以上地方人民政府卫生健康主管部门", "会同有关部门建立健康知识和技能核心信息发布制度，完善健康科普专家库和资源库，通过卫生健康公共服务平台、公益热线等多种形式，向社会公众提供科学、准确、权威的健康信息", .require⟩
theorem cases_8e0aa98900ac_14 : Cases norm_8e0aa98900ac_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上地方人民政府教育主管部门应当将健康教育纳入国民教育体系，培养健康教育师资，将学生体质健康水平纳入学校考核，建立科学合理的学生综合素质评价制度。 -/
def norm_8e0aa98900ac_18 : Norm := ⟨"县级以上地方人民政府教育主管部门", "将健康教育纳入国民教育体系，培养健康教育师资，将学生体质健康水平纳入学校考核，建立科学合理的学生综合素质评价制度", .require⟩
theorem cases_8e0aa98900ac_18 : Cases norm_8e0aa98900ac_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上地方人民政府卫生健康主管部门应当加强体重管理信息编制和发布，引导个人正确认识健康体重，提高体重管理意识和技能，自觉进行体重监测，通过合理膳食、适量运动等科学动态管理体重。 -/
def norm_8e0aa98900ac_25 : Norm := ⟨"县级以上地方人民政府卫生健康主管部门", "加强体重管理信息编制和发布，引导个人正确认识健康体重，提高体重管理意识和技能，自觉进行体重监测，通过合理膳食、适量运动等科学动态管理体重", .require⟩
theorem cases_8e0aa98900ac_25 : Cases norm_8e0aa98900ac_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上地方人民政府卫生健康主管部门应当会同有关部门完善社会心理服务体系，促进社会心理服务机构发展，建立突发事件心理援助与心理危机干预机制，引导社会组织、社会工作者、志愿者积极参与社会心理服务，提高居民心理素养，培育自尊自信、理性平和、积极向上的社会心态。 -/
def norm_8e0aa98900ac_26 : Norm := ⟨"县级以上地方人民政府卫生健康主管部门", "会同有关部门完善社会心理服务体系，促进社会心理服务机构发展，建立突发事件心理援助与心理危机干预机制，引导社会组织、社会工作者、志愿者积极参与社会心理服务，提高居民心理素养，培育自尊自信、理性平和、积极向上的社会心态", .require⟩
theorem cases_8e0aa98900ac_26 : Cases norm_8e0aa98900ac_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上地方人民政府应当将卫生环境改善纳入城市更新工作，把污水和生活垃圾分类处理、公共厕所、预防控制病媒生物等设施纳入城市基础设施建设规划。 -/
def norm_8e0aa98900ac_31 : Norm := ⟨"县级以上地方人民政府", "将卫生环境改善纳入城市更新工作，把污水和生活垃圾分类处理、公共厕所、预防控制病媒生物等设施纳入城市基础设施建设规划", .require⟩
theorem cases_8e0aa98900ac_31 : Cases norm_8e0aa98900ac_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上地方人民政府及其有关部门应当将提升农村卫生环境纳入乡村振兴工作，保护农村饮用水水源，因地制宜推进农村生活垃圾分类收集、运输和处理，普及不同类型的卫生厕所，加强污水处理和粪污无害化处理，改善村容风貌，建设美丽乡村。 -/
def norm_8e0aa98900ac_32 : Norm := ⟨"县级以上地方人民政府及其有关部门", "将提升农村卫生环境纳入乡村振兴工作，保护农村饮用水水源，因地制宜推进农村生活垃圾分类收集、运输和处理，普及不同类型的卫生厕所，加强污水处理和粪污无害化处理，改善村容风貌，建设美丽乡村", .require⟩
theorem cases_8e0aa98900ac_32 : Cases norm_8e0aa98900ac_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　地方各级爱国卫生运动委员会应当组织动员全社会开展经常性卫生大扫除活动，清理卫生死角和积存垃圾，营造整洁卫生宜居的城乡环境。 -/
def norm_8e0aa98900ac_33 : Norm := ⟨"地方各级爱国卫生运动委员会", "组织动员全社会开展经常性卫生大扫除活动，清理卫生死角和积存垃圾，营造整洁卫生宜居的城乡环境", .require⟩
theorem cases_8e0aa98900ac_33 : Cases norm_8e0aa98900ac_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　地方各级人民政府应当开展以环境治理为主、药物防制为辅的病媒生物预防控制工作，坚持日常防制和集中防制、专业防制和群众防制相结合。 -/
def norm_8e0aa98900ac_35 : Norm := ⟨"地方各级人民政府", "开展以环境治理为主、药物防制为辅的病媒生物预防控制工作，坚持日常防制和集中防制、专业防制和群众防制相结合", .require⟩
theorem cases_8e0aa98900ac_35 : Cases norm_8e0aa98900ac_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　病媒生物预防控制服务机构应当按照国家法律、法规的规定和相关标准、规范开展病媒生物预防控制活动，使用符合国家规定的药物和器械。 -/
def norm_8e0aa98900ac_38 : Norm := ⟨"病媒生物预防控制服务机构", "按照国家法律、法规的规定和相关标准、规范开展病媒生物预防控制活动，使用符合国家规定的药物和器械", .require⟩
theorem cases_8e0aa98900ac_38 : Cases norm_8e0aa98900ac_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　地方各级人民政府应当组织开展健康城市、健康县区、健康乡镇建设，定期进行效果评价。 -/
def norm_8e0aa98900ac_39 : Norm := ⟨"地方各级人民政府", "组织开展健康城市、健康县区、健康乡镇建设，定期进行效果评价", .require⟩
theorem cases_8e0aa98900ac_39 : Cases norm_8e0aa98900ac_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上地方人民政府应当建立健全由基层医疗卫生机构、医院、专业公共卫生机构等组成的覆盖城乡、功能互补、连续协同的医疗卫生服务体系，为居民提供预防、保健、治疗、护理、康复、安宁疗护、健康管理等全方位全生命周期的健康服务。 -/
def norm_8e0aa98900ac_40 : Norm := ⟨"县级以上地方人民政府", "建立健全由基层医疗卫生机构、医院、专业公共卫生机构等组成的覆盖城乡、功能互补、连续协同的医疗卫生服务体系，为居民提供预防、保健、治疗、护理、康复、安宁疗护、健康管理等全方位全生命周期的健康服务", .require⟩
theorem cases_8e0aa98900ac_40 : Cases norm_8e0aa98900ac_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上地方人民政府中医药主管部门应当加强中医药健康养生文化的推广与传播，发展中医养生保健治未病服务和中医特色康复服务，完善中医药健康服务体系，将中医药适宜技术纳入常见病、多发病、慢性病防治，充分发挥中医药防病治病的独特优势和作用。 -/
def norm_8e0aa98900ac_43 : Norm := ⟨"县级以上地方人民政府中医药主管部门", "加强中医药健康养生文化的推广与传播，发展中医养生保健治未病服务和中医特色康复服务，完善中医药健康服务体系，将中医药适宜技术纳入常见病、多发病、慢性病防治，充分发挥中医药防病治病的独特优势和作用", .require⟩
theorem cases_8e0aa98900ac_43 : Cases norm_8e0aa98900ac_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　用人单位应当建立健全并落实本单位职业健康管理制度，改善工作环境和劳动条件，推进职业健康教育，加强职业健康保护，按规定组织职业健康检查。 -/
def norm_8e0aa98900ac_46 : Norm := ⟨"用人单位", "建立健全并落实本单位职业健康管理制度，改善工作环境和劳动条件，推进职业健康教育，加强职业健康保护，按规定组织职业健康检查", .require⟩
theorem cases_8e0aa98900ac_46 : Cases norm_8e0aa98900ac_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　用人单位应当建设有利于健康的工作环境，鼓励在工作场所设置健康工位、健身活动场地和设施，推行工间操等健身制度。 -/
def norm_8e0aa98900ac_47 : Norm := ⟨"用人单位", "建设有利于健康的工作环境，鼓励在工作场所设置健康工位、健身活动场地和设施，推行工间操等健身制度", .require⟩
theorem cases_8e0aa98900ac_47 : Cases norm_8e0aa98900ac_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上地方人民政府应当加强急救体系和能力建设。 -/
def norm_8e0aa98900ac_50 : Norm := ⟨"县级以上地方人民政府", "加强急救体系和能力建设", .require⟩
theorem cases_8e0aa98900ac_50 : Cases norm_8e0aa98900ac_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　地方各级人民政府应当建立爱国卫生与健康促进工作群众监督举报制度，公开举报电话、信箱或者电子邮箱。 -/
def norm_8e0aa98900ac_58 : Norm := ⟨"地方各级人民政府", "建立爱国卫生与健康促进工作群众监督举报制度，公开举报电话、信箱或者电子邮箱", .require⟩
theorem cases_8e0aa98900ac_58 : Cases norm_8e0aa98900ac_58 .aligned .opposed := obligation _ _

end LocalLaw.Duty

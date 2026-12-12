import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
-/
/- 原文节选　第十条　常务委员会办事机构应当于每年年初起草常务委员会年度工作计划，提出常务委员会本年度各次会议的建议议程，提请主任会议通过，印发常务委员会组成人员、有关机关和单位。 -/
def norm_8c9aadab148a_10 : Norm := ⟨"常务委员会办事机构", "于每年年初起草常务委员会年度工作计划，提出常务委员会本年度各次会议的建议议程，提请主任会议通过，印发常务委员会组成人员、有关机关和单位", .require⟩
theorem cases_8c9aadab148a_10 : Cases norm_8c9aadab148a_10 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　出席会议的常务委员会组成人员应当参加表决。 -/
def norm_8c9aadab148a_53 : Norm := ⟨"出席会议的常务委员会组成人员", "参加表决", .require⟩
theorem cases_8c9aadab148a_53 : Cases norm_8c9aadab148a_53 .aligned .opposed := obligation _ _

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
-/
/- 原文节选　第六十二条　调查委员会应当及时向代表大会提出调查报告。 -/
def norm_7984eee300de_62 : Norm := ⟨"调查委员会", "及时向代表大会提出调查报告", .require⟩
theorem cases_7984eee300de_62 : Cases norm_7984eee300de_62 .aligned .opposed := obligation _ _

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
-/
/- 原文节选　第四条　市人民政府应当加强对本行政区域内乡村人居环境治理工作的领导。 -/
def norm_e42f7b6b9aee_4 : Norm := ⟨"市人民政府", "加强对本行政区域内乡村人居环境治理工作的领导", .require⟩
theorem cases_e42f7b6b9aee_4 : Cases norm_e42f7b6b9aee_4 .aligned .opposed := obligation _ _

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
-/
/- 原文节选　第三条　市人民政府应当加强对五台山风景名胜区工作的组织领导，将五台山风景名胜区资源的保护和利用纳入本市国民经济发展规划，建立健全联席会议制度，协调和研究解决五台山风景名胜区管理中的重大问题。 -/
def norm_0862ef7bf1b2_3 : Norm := ⟨"市人民政府", "加强对五台山风景名胜区工作的组织领导，将五台山风景名胜区资源的保护和利用纳入本市国民经济发展规划，建立健全联席会议制度，协调和研究解决五台山风景名胜区管理中的重大问题", .require⟩
theorem cases_0862ef7bf1b2_3 : Cases norm_0862ef7bf1b2_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当对保护五台山风景名胜区内风景名胜资源、自然生态环境和文化景观遗产有重大贡献的单位和个人，给予表彰和奖励。 -/
def norm_0862ef7bf1b2_6 : Norm := ⟨"市人民政府", "对保护五台山风景名胜区内风景名胜资源、自然生态环境和文化景观遗产有重大贡献的单位和个人，给予表彰和奖励", .require⟩
theorem cases_0862ef7bf1b2_6 : Cases norm_0862ef7bf1b2_6 .aligned .opposed := obligation _ _

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
-/
/- 原文节选　第五条　代县人民政府应当设立代县历史文化名城保护专家咨询委员会（以下统称专家咨询委员会），为代县历史文化名城的规划、保护、修复、利用和监督管理提出咨询意见，参与代县历史文化名城保护的论证工作。 -/
def norm_726f3aaf580b_5 : Norm := ⟨"代县人民政府", "设立代县历史文化名城保护专家咨询委员会（以下统称专家咨询委员会），为代县历史文化名城的规划、保护、修复、利用和监督管理提出咨询意见，参与代县历史文化名城保护的论证工作", .require⟩
theorem cases_726f3aaf580b_5 : Cases norm_726f3aaf580b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　代县人民政府应当将代县历史文化名城保护纳入国民经济和社会发展计划，并将所需经费列入财政预算。 -/
def norm_726f3aaf580b_6 : Norm := ⟨"代县人民政府", "将代县历史文化名城保护纳入国民经济和社会发展计划，并将所需经费列入财政预算", .require⟩
theorem cases_726f3aaf580b_6 : Cases norm_726f3aaf580b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　代县人民政府应当依法编制代县历史文化名城保护规划。 -/
def norm_726f3aaf580b_10 : Norm := ⟨"代县人民政府", "依法编制代县历史文化名城保护规划", .require⟩
theorem cases_726f3aaf580b_10 : Cases norm_726f3aaf580b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　代县人民政府应当建立代县历史文化名城保护名录制度。 -/
def norm_726f3aaf580b_14 : Norm := ⟨"代县人民政府", "建立代县历史文化名城保护名录制度", .require⟩
theorem cases_726f3aaf580b_14 : Cases norm_726f3aaf580b_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　代县人民政府应当依照本条例制定实施细则。 -/
def norm_726f3aaf580b_27 : Norm := ⟨"代县人民政府", "依照本条例制定实施细则", .require⟩
theorem cases_726f3aaf580b_27 : Cases norm_726f3aaf580b_27 .aligned .opposed := obligation _ _

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
-/
/- 原文节选　第四条　市人民政府应当加强佛光寺文化景观保护工作，建立佛光寺文化景观保护协调机制，协调解决佛光寺文化景观保护管理的相关重大问题。 -/
def norm_77e73790b1e4_4 : Norm := ⟨"市人民政府", "加强佛光寺文化景观保护工作，建立佛光寺文化景观保护协调机制，协调解决佛光寺文化景观保护管理的相关重大问题", .require⟩
theorem cases_77e73790b1e4_4 : Cases norm_77e73790b1e4_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　五台县人民政府应当设立佛光寺文化景观保护界碑，作出标志说明，在醒目位置设置世界文化遗产和全国重点文物保护单位标识。 -/
def norm_77e73790b1e4_12 : Norm := ⟨"五台县人民政府", "设立佛光寺文化景观保护界碑，作出标志说明，在醒目位置设置世界文化遗产和全国重点文物保护单位标识", .require⟩
theorem cases_77e73790b1e4_12 : Cases norm_77e73790b1e4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　五台县人民政府应当根据文物保护、生态环境保护和安全管理需要，科学确定游客最大承载量。 -/
def norm_77e73790b1e4_14 : Norm := ⟨"五台县人民政府", "根据文物保护、生态环境保护和安全管理需要，科学确定游客最大承载量", .require⟩
theorem cases_77e73790b1e4_14 : Cases norm_77e73790b1e4_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　五台县人民政府应当建立佛光寺文化景观保护监测信息系统，对文化景观进行日常监测。 -/
def norm_77e73790b1e4_15 : Norm := ⟨"五台县人民政府", "建立佛光寺文化景观保护监测信息系统，对文化景观进行日常监测", .require⟩
theorem cases_77e73790b1e4_15 : Cases norm_77e73790b1e4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　五台县人民政府应当依法保护生物多样性，加强佛光寺文化景观保护区内野生动植物及原生环境保护。 -/
def norm_77e73790b1e4_17 : Norm := ⟨"五台县人民政府", "依法保护生物多样性，加强佛光寺文化景观保护区内野生动植物及原生环境保护", .require⟩
theorem cases_77e73790b1e4_17 : Cases norm_77e73790b1e4_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　五台县人民政府应当加强山林等植被的保护、培育，建立山林资源保护修复、防火和病虫害防治等制度，保障山林生态安全。 -/
def norm_77e73790b1e4_18 : Norm := ⟨"五台县人民政府", "加强山林等植被的保护、培育，建立山林资源保护修复、防火和病虫害防治等制度，保障山林生态安全", .require⟩
theorem cases_77e73790b1e4_18 : Cases norm_77e73790b1e4_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　五台县人民政府应当组织开展佛光寺文化景观研究、阐释等活动，挖掘阐释佛光寺文化景观的价值特色，传承和弘扬佛光寺优秀传统文化。 -/
def norm_77e73790b1e4_19 : Norm := ⟨"五台县人民政府", "组织开展佛光寺文化景观研究、阐释等活动，挖掘阐释佛光寺文化景观的价值特色，传承和弘扬佛光寺优秀传统文化", .require⟩
theorem cases_77e73790b1e4_19 : Cases norm_77e73790b1e4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当加强同国内外有关机构或者组织的交流与合作，提高佛光寺文化景观的保护利用水平。 -/
def norm_77e73790b1e4_20 : Norm := ⟨"市人民政府", "加强同国内外有关机构或者组织的交流与合作，提高佛光寺文化景观的保护利用水平", .require⟩
theorem cases_77e73790b1e4_20 : Cases norm_77e73790b1e4_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当加强佛光寺文化景观保护数字化工作，开展重要文物的数字化采集和展示利用。 -/
def norm_77e73790b1e4_21 : Norm := ⟨"市人民政府", "加强佛光寺文化景观保护数字化工作，开展重要文物的数字化采集和展示利用", .require⟩
theorem cases_77e73790b1e4_21 : Cases norm_77e73790b1e4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当整合佛光寺文化景观旅游与五台山旅游资源，促进文化景观保护和旅游业协调发展。 -/
def norm_77e73790b1e4_22 : Norm := ⟨"市人民政府", "整合佛光寺文化景观旅游与五台山旅游资源，促进文化景观保护和旅游业协调发展", .require⟩
theorem cases_77e73790b1e4_22 : Cases norm_77e73790b1e4_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　五台县人民政府应当规范经营和游览秩序，引导游客文明旅游，维护游客合法权益。 -/
def norm_77e73790b1e4_23 : Norm := ⟨"五台县人民政府", "规范经营和游览秩序，引导游客文明旅游，维护游客合法权益", .require⟩
theorem cases_77e73790b1e4_23 : Cases norm_77e73790b1e4_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　佛光寺文化景观保护区内从事经营服务活动的单位和个人应当依法办理相关手续，遵守环境卫生、食品安全以及市场价格管理等有关规定，在指定地点和经营范围内诚信经营。 -/
def norm_77e73790b1e4_24 : Norm := ⟨"佛光寺文化景观保护区内从事经营服务活动的单位和个人", "依法办理相关手续，遵守环境卫生、食品安全以及市场价格管理等有关规定，在指定地点和经营范围内诚信经营", .require⟩
theorem cases_77e73790b1e4_24 : Cases norm_77e73790b1e4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　五台县人民政府应当统筹协调文化景观保护与民生改善的关系，按照有关规定完善基础设施、公共服务设施，改善人居环境，促进文化景观保护共治、共享。 -/
def norm_77e73790b1e4_25 : Norm := ⟨"五台县人民政府", "统筹协调文化景观保护与民生改善的关系，按照有关规定完善基础设施、公共服务设施，改善人居环境，促进文化景观保护共治、共享", .require⟩
theorem cases_77e73790b1e4_25 : Cases norm_77e73790b1e4_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　五台县人民政府应当建立日常巡查管理制度，将佛光寺文化景观保护纳入城乡社区网格化管理，及时发现和消除保护工作中存在的隐患，制止破坏行为。 -/
def norm_77e73790b1e4_26 : Norm := ⟨"五台县人民政府", "建立日常巡查管理制度，将佛光寺文化景观保护纳入城乡社区网格化管理，及时发现和消除保护工作中存在的隐患，制止破坏行为", .require⟩
theorem cases_77e73790b1e4_26 : Cases norm_77e73790b1e4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当建立佛光寺文化景观保护专家咨询制度。 -/
def norm_77e73790b1e4_27 : Norm := ⟨"市人民政府", "建立佛光寺文化景观保护专家咨询制度", .require⟩
theorem cases_77e73790b1e4_27 : Cases norm_77e73790b1e4_27 .aligned .opposed := obligation _ _

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
-/
/- 原文节选　第十一条　市人民政府应当将立法经费列入本级财政预算，并予以保障。 -/
def norm_d7404f1a78c8_11 : Norm := ⟨"市人民政府", "将立法经费列入本级财政预算，并予以保障", .require⟩
theorem cases_d7404f1a78c8_11 : Cases norm_d7404f1a78c8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民代表大会常务委员会应当在换届后的六个月内，编制本届立法规划，在每年的第四季度编制下一年度立法计划。 -/
def norm_d7404f1a78c8_12 : Norm := ⟨"市人民代表大会常务委员会", "在换届后的六个月内，编制本届立法规划，在每年的第四季度编制下一年度立法计划", .require⟩
theorem cases_d7404f1a78c8_12 : Cases norm_d7404f1a78c8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民代表大会常务委员会法制工作委员会应当在征求市人民政府、市人民代表大会专门委员会和常务委员会工作机构意见的基础上，根据本市经济社会发展和民主法治建设的需要，按照综合平衡、统筹安排、突出重点的原则，拟订立法规划和年度立法计划草案。 -/
def norm_d7404f1a78c8_13 : Norm := ⟨"市人民代表大会常务委员会法制工作委员会", "在征求市人民政府、市人民代表大会专门委员会和常务委员会工作机构意见的基础上，根据本市经济社会发展和民主法治建设的需要，按照综合平衡、统筹安排、突出重点的原则，拟订立法规划和年度立法计划草案", .require⟩
theorem cases_d7404f1a78c8_13 : Cases norm_d7404f1a78c8_13 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_d7404f1a78c8_66 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_d7404f1a78c8_66 : Cases norm_d7404f1a78c8_66 .aligned .opposed := obligation _ _

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
-/
/- 原文节选　第九条　市人民政府水行政主管部门应当会同自然资源行政主管部门根据地热水资源的调查情况，编制全市地热水资源保护利用规划，经市人民政府批准后向社会公布实施。 -/
def norm_dd9d1d476297_9 : Norm := ⟨"市人民政府水行政主管部门", "会同自然资源行政主管部门根据地热水资源的调查情况，编制全市地热水资源保护利用规划，经市人民政府批准后向社会公布实施", .require⟩
theorem cases_dd9d1d476297_9 : Cases norm_dd9d1d476297_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得擅自修改、变更或者拒不执行已批准的地热水资源保护利用规划。 -/
def norm_dd9d1d476297_10 : Norm := ⟨"任何单位和个人", "擅自修改、变更或者拒不执行已批准的地热水资源保护利用规划", .forbid⟩
theorem cases_dd9d1d476297_10 : Cases norm_dd9d1d476297_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　探矿权人应当遵守环境保护和水污染防治等法律、法规的相关规定，勘查作业完毕，及时采取有效措施，消除安全隐患。 -/
def norm_dd9d1d476297_16 : Norm := ⟨"探矿权人", "遵守环境保护和水污染防治等法律、法规的相关规定，勘查作业完毕，及时采取有效措施，消除安全隐患", .require⟩
theorem cases_dd9d1d476297_16 : Cases norm_dd9d1d476297_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　探矿权人应当将地热水资源的勘测成果及历史资料，包括藏深、温度、范围等地质状况，报水行政主管部门备案。 -/
def norm_dd9d1d476297_17 : Norm := ⟨"探矿权人", "将地热水资源的勘测成果及历史资料，包括藏深、温度、范围等地质状况，报水行政主管部门备案", .require⟩
theorem cases_dd9d1d476297_17 : Cases norm_dd9d1d476297_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　开发利用地热水资源的单位和个人应当遵守取水总量控制和定额管理要求，使用先进节约用水技术、工艺和设备，采取循环用水、综合利用及废水处理回用等措施，实施技术改造，降低用水消耗。 -/
def norm_dd9d1d476297_21 : Norm := ⟨"开发利用地热水资源的单位和个人", "遵守取水总量控制和定额管理要求，使用先进节约用水技术、工艺和设备，采取循环用水、综合利用及废水处理回用等措施，实施技术改造，降低用水消耗", .require⟩
theorem cases_dd9d1d476297_21 : Cases norm_dd9d1d476297_21 .aligned .opposed := obligation _ _

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
-/
/- 原文节选　第七条　家政服务机构应当在其经营场所、网站等显著位置，公示相关证照、服务项目、收费标准和投诉监督电话等信息。 -/
def norm_bbe16b5affee_7 : Norm := ⟨"家政服务机构", "在其经营场所、网站等显著位置，公示相关证照、服务项目、收费标准和投诉监督电话等信息", .require⟩
theorem cases_bbe16b5affee_7 : Cases norm_bbe16b5affee_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　家政服务消费者应当通过正规途径雇用家政服务人员，鼓励通过员工制家政服务机构和中介制家政服务机构选聘家政服务人员。 -/
def norm_bbe16b5affee_15 : Norm := ⟨"家政服务消费者", "通过正规途径雇用家政服务人员，鼓励通过员工制家政服务机构和中介制家政服务机构选聘家政服务人员", .require⟩
theorem cases_bbe16b5affee_15 : Cases norm_bbe16b5affee_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府商务主管部门应当会同市场监督管理部门制定并推广使用家政服务合同示范文本。 -/
def norm_bbe16b5affee_23 : Norm := ⟨"市人民政府商务主管部门", "会同市场监督管理部门制定并推广使用家政服务合同示范文本", .require⟩
theorem cases_bbe16b5affee_23 : Cases norm_bbe16b5affee_23 .aligned .opposed := obligation _ _

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
-/
/- 原文节选　第六条　市城市管理主管部门应当会同规划和自然资源、行政审批、交通运输等部门编制户外广告设施设置专项规划，报市人民政府批准后公布实施。 -/
def norm_67704c2485db_6 : Norm := ⟨"市城市管理主管部门", "会同规划和自然资源、行政审批、交通运输等部门编制户外广告设施设置专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_67704c2485db_6 : Cases norm_67704c2485db_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城市管理主管部门应当根据专项规划组织编制户外广告设施和招牌设置导则，经市人民政府批准后公布实施。 -/
def norm_67704c2485db_7 : Norm := ⟨"市城市管理主管部门", "根据专项规划组织编制户外广告设施和招牌设置导则，经市人民政府批准后公布实施", .require⟩
theorem cases_67704c2485db_7 : Cases norm_67704c2485db_7 .aligned .opposed := obligation _ _

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
-/
/- 原文节选　第五条　市人民政府应当统筹制定有机旱作农业发展的政策措施，建立健全议事协调机制，研究解决有关重大问题。 -/
def norm_f9ee8a9e03da_5 : Norm := ⟨"市人民政府", "统筹制定有机旱作农业发展的政策措施，建立健全议事协调机制，研究解决有关重大问题", .require⟩
theorem cases_f9ee8a9e03da_5 : Cases norm_f9ee8a9e03da_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当根据国土空间规划和省人民政府相关政策措施，制定有机旱作农业发展专项规划，并组织实施。 -/
def norm_f9ee8a9e03da_7 : Norm := ⟨"市人民政府", "根据国土空间规划和省人民政府相关政策措施，制定有机旱作农业发展专项规划，并组织实施", .require⟩
theorem cases_f9ee8a9e03da_7 : Cases norm_f9ee8a9e03da_7 .aligned .opposed := obligation _ _

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
-/
/- 原文节选　第十一条　公安机关交通管理部门应当在交通客运换乘车站、中小学校、医院及其他客流集中的公共场所设置或施划即停即走专用停车位。 -/
def norm_e15bc0ea569d_11 : Norm := ⟨"公安机关交通管理部门", "在交通客运换乘车站、中小学校、医院及其他客流集中的公共场所设置或施划即停即走专用停车位", .require⟩
theorem cases_e15bc0ea569d_11 : Cases norm_e15bc0ea569d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关交通管理部门应当建立弹性停车、错时开放、潮汐停车、共享停车等管理机制，有效利用停车资源，科学调控出行停车需求。 -/
def norm_e15bc0ea569d_17 : Norm := ⟨"公安机关交通管理部门", "建立弹性停车、错时开放、潮汐停车、共享停车等管理机制，有效利用停车资源，科学调控出行停车需求", .require⟩
theorem cases_e15bc0ea569d_17 : Cases norm_e15bc0ea569d_17 .aligned .opposed := obligation _ _

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
-/
/- 原文节选　第五条　市人民政府应当统筹制定杂粮产业发展的政策措施，建立健全议事协调机制，研究解决有关重大问题。 -/
def norm_b000d7eace51_5 : Norm := ⟨"市人民政府", "统筹制定杂粮产业发展的政策措施，建立健全议事协调机制，研究解决有关重大问题", .require⟩
theorem cases_b000d7eace51_5 : Cases norm_b000d7eace51_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当统筹协调，推进杂粮产品及其制品进入国内和国际市场，推进杂粮市场和出口平台建设。 -/
def norm_b000d7eace51_11 : Norm := ⟨"市人民政府", "统筹协调，推进杂粮产品及其制品进入国内和国际市场，推进杂粮市场和出口平台建设", .require⟩
theorem cases_b000d7eace51_11 : Cases norm_b000d7eace51_11 .aligned .opposed := obligation _ _

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
-/
/- 原文节选　第六条　市人民政府应当将法兰产业发展纳入国民经济和社会发展规划，推动形成各具特色、优势互补的产业协调发展格局。 -/
def norm_30a8bf37de5d_6 : Norm := ⟨"市人民政府", "将法兰产业发展纳入国民经济和社会发展规划，推动形成各具特色、优势互补的产业协调发展格局", .require⟩
theorem cases_30a8bf37de5d_6 : Cases norm_30a8bf37de5d_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　法兰行业组织应当建立健全行业规范，推动行业自律和诚信建设，引导法兰生产经营主体依法生产经营，为法兰生产经营主体提供技术指导、人才培养和品牌推介等服务。 -/
def norm_30a8bf37de5d_32 : Norm := ⟨"法兰行业组织", "建立健全行业规范，推动行业自律和诚信建设，引导法兰生产经营主体依法生产经营，为法兰生产经营主体提供技术指导、人才培养和品牌推介等服务", .require⟩
theorem cases_30a8bf37de5d_32 : Cases norm_30a8bf37de5d_32 .aligned .opposed := obligation _ _

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
-/
/- 原文节选　第七条　市人民政府应当组织编制全市温泉康养产业发展规划。 -/
def norm_f3026c79a05e_7 : Norm := ⟨"市人民政府", "组织编制全市温泉康养产业发展规划", .require⟩
theorem cases_f3026c79a05e_7 : Cases norm_f3026c79a05e_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织有关部门制定温泉康养产业标准。 -/
def norm_f3026c79a05e_9 : Norm := ⟨"市人民政府", "组织有关部门制定温泉康养产业标准", .require⟩
theorem cases_f3026c79a05e_9 : Cases norm_f3026c79a05e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　温泉康养企业应当建立服务质量管理体系，加强对温泉康养产品的自我管理，提供规范化、标准化、个性化的康养服务。 -/
def norm_f3026c79a05e_13 : Norm := ⟨"温泉康养企业", "建立服务质量管理体系，加强对温泉康养产品的自我管理，提供规范化、标准化、个性化的康养服务", .require⟩
theorem cases_f3026c79a05e_13 : Cases norm_f3026c79a05e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市价格主管部门应当会同水行政、自然资源等部门，根据温泉资源稀缺程度、开采成本、生态环境补偿等因素，建立温泉资源有偿使用制度和价格形成机制。 -/
def norm_f3026c79a05e_15 : Norm := ⟨"市价格主管部门", "会同水行政、自然资源等部门，根据温泉资源稀缺程度、开采成本、生态环境补偿等因素，建立温泉资源有偿使用制度和价格形成机制", .require⟩
theorem cases_f3026c79a05e_15 : Cases norm_f3026c79a05e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　温泉康养经营者应当建立温泉水质卫生定期检测制度，并将检测结果及指引内容在服务区域显著位置公示。 -/
def norm_f3026c79a05e_17 : Norm := ⟨"温泉康养经营者", "建立温泉水质卫生定期检测制度，并将检测结果及指引内容在服务区域显著位置公示", .require⟩
theorem cases_f3026c79a05e_17 : Cases norm_f3026c79a05e_17 .aligned .opposed := obligation _ _

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
-/
/- 原文节选　第二十一条　公安机关交通管理部门应当充分利用信息化手段，将电动车登记条件、程序、需提交的材料等向社会公布，并采取增设登记办理点、推广带牌销售、简化办理程序等方式，为公民办理登记、信息查询等提供便利。 -/
def norm_b9a31a5a3abc_21 : Norm := ⟨"公安机关交通管理部门", "充分利用信息化手段，将电动车登记条件、程序、需提交的材料等向社会公布，并采取增设登记办理点、推广带牌销售、简化办理程序等方式，为公民办理登记、信息查询等提供便利", .require⟩
theorem cases_b9a31a5a3abc_21 : Cases norm_b9a31a5a3abc_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公安机关交通管理部门应当建立电动车登记管理信息平台，进行信息采集，实行电子档案管理，将登记信息上传全国交通管理综合应用平台。 -/
def norm_b9a31a5a3abc_22 : Norm := ⟨"公安机关交通管理部门", "建立电动车登记管理信息平台，进行信息采集，实行电子档案管理，将登记信息上传全国交通管理综合应用平台", .require⟩
theorem cases_b9a31a5a3abc_22 : Cases norm_b9a31a5a3abc_22 .aligned .opposed := obligation _ _

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
-/
/- 原文节选　第十条　社区医疗机构应当建立医疗卫生信息统计报告制度，按照规定统计、报告医疗卫生信息，确保信息资料及时、准确、安全。 -/
def norm_84180c84804b_10 : Norm := ⟨"社区医疗机构", "建立医疗卫生信息统计报告制度，按照规定统计、报告医疗卫生信息，确保信息资料及时、准确、安全", .require⟩
theorem cases_84180c84804b_10 : Cases norm_84180c84804b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　社区医疗机构应当按照科目设置配备相应的执业医师、护士及其他医疗技术人员。 -/
def norm_84180c84804b_12 : Norm := ⟨"社区医疗机构", "按照科目设置配备相应的执业医师、护士及其他医疗技术人员", .require⟩
theorem cases_84180c84804b_12 : Cases norm_84180c84804b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　社区医疗机构应当根据中医药的特色和优势，提供与基本医疗相关的中医药服务。 -/
def norm_84180c84804b_13 : Norm := ⟨"社区医疗机构", "根据中医药的特色和优势，提供与基本医疗相关的中医药服务", .require⟩
theorem cases_84180c84804b_13 : Cases norm_84180c84804b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　社区医疗机构应当不断改进诊断、治疗、护理和康复的技术与服务，提高社区医疗服务质量。 -/
def norm_84180c84804b_14 : Norm := ⟨"社区医疗机构", "不断改进诊断、治疗、护理和康复的技术与服务，提高社区医疗服务质量", .require⟩
theorem cases_84180c84804b_14 : Cases norm_84180c84804b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　社区医疗机构应当执行国家规定的医疗服务价格和药品价格，公开服务内容和服务项目，实行明码标价。 -/
def norm_84180c84804b_16 : Norm := ⟨"社区医疗机构", "执行国家规定的医疗服务价格和药品价格，公开服务内容和服务项目，实行明码标价", .require⟩
theorem cases_84180c84804b_16 : Cases norm_84180c84804b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　社区医疗机构医务人员应当弘扬敬佑生命、救死扶伤、甘于奉献、大爱无疆的崇高职业精神，遵守行业规范，恪守医德。 -/
def norm_84180c84804b_17 : Norm := ⟨"社区医疗机构医务人员", "弘扬敬佑生命、救死扶伤、甘于奉献、大爱无疆的崇高职业精神，遵守行业规范，恪守医德", .require⟩
theorem cases_84180c84804b_17 : Cases norm_84180c84804b_17 .aligned .opposed := obligation _ _

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
-/
/- 原文节选　第十二条　计划用水单位和个人应当在本年度12月31日前，按照有关规定向县级以上人民政府水行政主管部门报送下一年度取用水计划建议。 -/
def norm_7661bf7ace8c_12 : Norm := ⟨"计划用水单位和个人", "在本年度12月31日前，按照有关规定向县级以上人民政府水行政主管部门报送下一年度取用水计划建议", .require⟩
theorem cases_7661bf7ace8c_12 : Cases norm_7661bf7ace8c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　用水单位和个人应当安装符合标准的用水计量设施，加强日常维护和定期检查，保障计量设施正常运行。 -/
def norm_7661bf7ace8c_13 : Norm := ⟨"用水单位和个人", "安装符合标准的用水计量设施，加强日常维护和定期检查，保障计量设施正常运行", .require⟩
theorem cases_7661bf7ace8c_13 : Cases norm_7661bf7ace8c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　重点监控用水单位应当按照国家规定的标准和规程定期开展水平衡测试。 -/
def norm_7661bf7ace8c_17 : Norm := ⟨"重点监控用水单位", "按照国家规定的标准和规程定期开展水平衡测试", .require⟩
theorem cases_7661bf7ace8c_17 : Cases norm_7661bf7ace8c_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　工业企业应当加强内部用水管理，建立节约用水管理制度，推广高效冷却、洗涤、循环用水、废污水回用、高耗水生产工艺替代等节水技术和工艺，建设节水型企业。 -/
def norm_7661bf7ace8c_19 : Norm := ⟨"工业企业", "加强内部用水管理，建立节约用水管理制度，推广高效冷却、洗涤、循环用水、废污水回用、高耗水生产工艺替代等节水技术和工艺，建设节水型企业", .require⟩
theorem cases_7661bf7ace8c_19 : Cases norm_7661bf7ace8c_19 .aligned .opposed := obligation _ _

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
-/
/- 原文节选　第五条　市人民政府应当负责全市长城保护工作，加强对长城保护工作的领导，制定长城保护具体政策和措施。 -/
def norm_b2f38f12b7e2_5 : Norm := ⟨"市人民政府", "负责全市长城保护工作，加强对长城保护工作的领导，制定长城保护具体政策和措施", .require⟩
theorem cases_b2f38f12b7e2_5 : Cases norm_b2f38f12b7e2_5 .aligned .opposed := obligation _ _

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
-/
/- 原文节选　第四条　静乐县人民政府应当将湿地公园保护纳入国民经济和社会发展规划，并将湿地公园保护管理资金纳入本级财政预算。 -/
def norm_f2c6e0804ee0_4 : Norm := ⟨"静乐县人民政府", "将湿地公园保护纳入国民经济和社会发展规划，并将湿地公园保护管理资金纳入本级财政预算", .require⟩
theorem cases_f2c6e0804ee0_4 : Cases norm_f2c6e0804ee0_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　静乐县人民政府应当建立湿地公园保护综合协调机制，统筹解决湿地公园保护工作中的重大问题。 -/
def norm_f2c6e0804ee0_5 : Norm := ⟨"静乐县人民政府", "建立湿地公园保护综合协调机制，统筹解决湿地公园保护工作中的重大问题", .require⟩
theorem cases_f2c6e0804ee0_5 : Cases norm_f2c6e0804ee0_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　湿地公园所在地村民委员会应当配合做好湿地公园保护的相关工作。 -/
def norm_f2c6e0804ee0_6 : Norm := ⟨"湿地公园所在地村民委员会", "配合做好湿地公园保护的相关工作", .require⟩
theorem cases_f2c6e0804ee0_6 : Cases norm_f2c6e0804ee0_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　静乐县人民政府应当按照国家湿地公园总体规划编制湿地公园保护规划。 -/
def norm_f2c6e0804ee0_9 : Norm := ⟨"静乐县人民政府", "按照国家湿地公园总体规划编制湿地公园保护规划", .require⟩
theorem cases_f2c6e0804ee0_9 : Cases norm_f2c6e0804ee0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　静乐县人民政府及其有关部门应当采取措施，预防和控制人为活动对湿地及其生物多样性的不利影响，防止人为因素和自然因素导致的湿地退化，维护湿地生态功能稳定。 -/
def norm_f2c6e0804ee0_13 : Norm := ⟨"静乐县人民政府及其有关部门", "采取措施，预防和控制人为活动对湿地及其生物多样性的不利影响，防止人为因素和自然因素导致的湿地退化，维护湿地生态功能稳定", .require⟩
theorem cases_f2c6e0804ee0_13 : Cases norm_f2c6e0804ee0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　静乐县人民政府及其有关部门应当加强湿地水、土壤污染防治。 -/
def norm_f2c6e0804ee0_14 : Norm := ⟨"静乐县人民政府及其有关部门", "加强湿地水、土壤污染防治", .require⟩
theorem cases_f2c6e0804ee0_14 : Cases norm_f2c6e0804ee0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　静乐县人民政府有关湿地管理主管部门应当定期组织开展湿地资源调查和环境动态监测，建立湿地资源档案和环境监测数据库，加强生态风险预警。 -/
def norm_f2c6e0804ee0_16 : Norm := ⟨"静乐县人民政府有关湿地管理主管部门", "定期组织开展湿地资源调查和环境动态监测，建立湿地资源档案和环境监测数据库，加强生态风险预警", .require⟩
theorem cases_f2c6e0804ee0_16 : Cases norm_f2c6e0804ee0_16 .aligned .opposed := obligation _ _

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
-/
/- 原文节选　第五条　市人民政府应当加强对黄酒产业的领导，将黄酒产业发展纳入国民经济和社会发展规划，建立工作协调机制，研究解决重大问题，引导黄酒产业持续健康发展。 -/
def norm_c7661b942355_5 : Norm := ⟨"市人民政府", "加强对黄酒产业的领导，将黄酒产业发展纳入国民经济和社会发展规划，建立工作协调机制，研究解决重大问题，引导黄酒产业持续健康发展", .require⟩
theorem cases_c7661b942355_5 : Cases norm_c7661b942355_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当组织编制黄酒产业发展专项规划，相关县（市、区）人民政府按照市人民政府的专项规划，制定本行政区域黄酒产业发展实施方案。 -/
def norm_c7661b942355_6 : Norm := ⟨"市人民政府", "组织编制黄酒产业发展专项规划，相关县（市、区）人民政府按照市人民政府的专项规划，制定本行政区域黄酒产业发展实施方案", .require⟩
theorem cases_c7661b942355_6 : Cases norm_c7661b942355_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　黄酒生产企业应当建立原料、生产、销售、服务等全过程可追溯体系，如实记录相关信息。 -/
def norm_c7661b942355_20 : Norm := ⟨"黄酒生产企业", "建立原料、生产、销售、服务等全过程可追溯体系，如实记录相关信息", .require⟩
theorem cases_c7661b942355_20 : Cases norm_c7661b942355_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当设立以地理标志产品保护范围为重点的黄酒生产环境保护区，建立地理标志产品黄酒酿制管理制度，落实相应保护措施。 -/
def norm_c7661b942355_22 : Norm := ⟨"市人民政府", "设立以地理标志产品保护范围为重点的黄酒生产环境保护区，建立地理标志产品黄酒酿制管理制度，落实相应保护措施", .require⟩
theorem cases_c7661b942355_22 : Cases norm_c7661b942355_22 .aligned .opposed := obligation _ _

end LocalLaw.Duty

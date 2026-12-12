import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
-/
/- 原文节选　第二十八条　市热线工作机构应当对承办单位反馈的办理情况进行回访，对承办单位应办未办或者服务对象对办理情况不满意且诉求合理的，退回承办单位重新办理。 -/
def norm_7cec47f9997d_28 : Norm := ⟨"市热线工作机构", "对承办单位反馈的办理情况进行回访，对承办单位应办未办或者服务对象对办理情况不满意且诉求合理的，退回承办单位重新办理", .require⟩
theorem cases_7cec47f9997d_28 : Cases norm_7cec47f9997d_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市热线工作机构应当建立健全热线数据分析制度，运用大数据、人工智能等技术手段，对社情民意和事关经济社会发展的信息等进行综合分析，为政务服务和社会治理提供决策参考。 -/
def norm_7cec47f9997d_34 : Norm := ⟨"市热线工作机构", "建立健全热线数据分析制度，运用大数据、人工智能等技术手段，对社情民意和事关经济社会发展的信息等进行综合分析，为政务服务和社会治理提供决策参考", .require⟩
theorem cases_7cec47f9997d_34 : Cases norm_7cec47f9997d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市热线工作机构应当加强热线知识库管理应用并向社会开放，为服务对象提供法律政策、业务事项、办事流程等政务公开与公共服务信息的咨询服务。 -/
def norm_7cec47f9997d_36 : Norm := ⟨"市热线工作机构", "加强热线知识库管理应用并向社会开放，为服务对象提供法律政策、业务事项、办事流程等政务公开与公共服务信息的咨询服务", .require⟩
theorem cases_7cec47f9997d_36 : Cases norm_7cec47f9997d_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市热线工作机构应当加强热线数据资源的标准化管理，推动热线服务平台与部门业务系统的互联互通，实现热线数据与业务数据共享共用。 -/
def norm_7cec47f9997d_37 : Norm := ⟨"市热线工作机构", "加强热线数据资源的标准化管理，推动热线服务平台与部门业务系统的互联互通，实现热线数据与业务数据共享共用", .require⟩
theorem cases_7cec47f9997d_37 : Cases norm_7cec47f9997d_37 .aligned .opposed := obligation _ _

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
-/
/- 原文节选　第八条　旅游行业组织应当在文化和旅游主管部门的指导下，发挥宣传、引导、服务、协调和监督作用，制定行业经营规范和服务标准，加强行业自律，规范行业竞争，调解旅游纠纷，推动行业诚信建设。 -/
def norm_6d8022041311_8 : Norm := ⟨"旅游行业组织", "在文化和旅游主管部门的指导下，发挥宣传、引导、服务、协调和监督作用，制定行业经营规范和服务标准，加强行业自律，规范行业竞争，调解旅游纠纷，推动行业诚信建设", .require⟩
theorem cases_6d8022041311_8 : Cases norm_6d8022041311_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府文化和旅游主管部门应当会同有关部门建立智慧旅游平台，与有关部门信息互联互通，实现数据监测、信息归集、统计分析等功能，为旅游者提供信息查询、线上预约、扫码入园、电子地图、语音导览、气象预警等服务。 -/
def norm_6d8022041311_39 : Norm := ⟨"市人民政府文化和旅游主管部门", "会同有关部门建立智慧旅游平台，与有关部门信息互联互通，实现数据监测、信息归集、统计分析等功能，为旅游者提供信息查询、线上预约、扫码入园、电子地图、语音导览、气象预警等服务", .require⟩
theorem cases_6d8022041311_39 : Cases norm_6d8022041311_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　旅游经营者应当对旅游安全承担主体责任，建立旅游安全管理制度，确定负责安全的责任人员，依照法律、法规规定或者国家标准、行业标准配备安全设备和设施，保障旅游者的人身财产安全。 -/
def norm_6d8022041311_48 : Norm := ⟨"旅游经营者", "对旅游安全承担主体责任，建立旅游安全管理制度，确定负责安全的责任人员，依照法律、法规规定或者国家标准、行业标准配备安全设备和设施，保障旅游者的人身财产安全", .require⟩
theorem cases_6d8022041311_48 : Cases norm_6d8022041311_48 .aligned .opposed := obligation _ _

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
-/
/- 原文节选　第十二条　体育主管部门应当丰富全民健身活动内容，利用本地区海滨、山地、田园等特色资源，引导国家机关、企事业单位、社会团体和公众积极参与篮球、足球、网球、太极拳、马拉松、骑行、体操、水上运动等项目。 -/
def norm_786d8fad970a_12 : Norm := ⟨"体育主管部门", "丰富全民健身活动内容，利用本地区海滨、山地、田园等特色资源，引导国家机关、企事业单位、社会团体和公众积极参与篮球、足球、网球、太极拳、马拉松、骑行、体操、水上运动等项目", .require⟩
theorem cases_786d8fad970a_12 : Cases norm_786d8fad970a_12 .aligned .opposed := obligation _ _

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
-/
/- 原文节选　第二十八条　公园管理单位应当保持公园内湖泊、水池等水体清洁，配合有关部门对具有防洪排涝功能的湖泊进行防汛调度。 -/
def norm_d3134a3c0314_28 : Norm := ⟨"公园管理单位", "保持公园内湖泊、水池等水体清洁，配合有关部门对具有防洪排涝功能的湖泊进行防汛调度", .require⟩
theorem cases_d3134a3c0314_28 : Cases norm_d3134a3c0314_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　公园管理单位应当公布公园游客容量。 -/
def norm_d3134a3c0314_30 : Norm := ⟨"公园管理单位", "公布公园游客容量", .require⟩
theorem cases_d3134a3c0314_30 : Cases norm_d3134a3c0314_30 .aligned .opposed := obligation _ _

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
-/
/- 原文节选　第二十七条　县（区）人民政府应当完善老年人能力综合评估机制，为老年人开展能力综合评估。 -/
def norm_3d1a6aedcaf1_27 : Norm := ⟨"县（区）人民政府", "完善老年人能力综合评估机制，为老年人开展能力综合评估", .require⟩
theorem cases_3d1a6aedcaf1_27 : Cases norm_3d1a6aedcaf1_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　设立养老机构应当依法登记并向民政部门备案。 -/
def norm_3d1a6aedcaf1_28 : Norm := ⟨"设立养老机构", "依法登记并向民政部门备案", .require⟩
theorem cases_3d1a6aedcaf1_28 : Cases norm_3d1a6aedcaf1_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公办养老机构应当在满足特困人员集中供养需求的前提下，重点为经济困难的失能老年人、计划生育特殊家庭老年人提供免费或者低收费托养服务。 -/
def norm_3d1a6aedcaf1_29 : Norm := ⟨"公办养老机构", "在满足特困人员集中供养需求的前提下，重点为经济困难的失能老年人、计划生育特殊家庭老年人提供免费或者低收费托养服务", .require⟩
theorem cases_3d1a6aedcaf1_29 : Cases norm_3d1a6aedcaf1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　养老机构应当配备与服务、运营相适应的管理人员和专业技术人员，与服务类型、照护要求、服务对象数量相适应的护理人员。 -/
def norm_3d1a6aedcaf1_32 : Norm := ⟨"养老机构", "配备与服务、运营相适应的管理人员和专业技术人员，与服务类型、照护要求、服务对象数量相适应的护理人员", .require⟩
theorem cases_3d1a6aedcaf1_32 : Cases norm_3d1a6aedcaf1_32 .aligned .opposed := obligation _ _

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
-/
/- 原文节选　第四条　各级人民政府应当对本行政区域的大气环境质量负责。 -/
def norm_0246cfbb068a_4 : Norm := ⟨"各级人民政府", "对本行政区域的大气环境质量负责", .require⟩
theorem cases_0246cfbb068a_4 : Cases norm_0246cfbb068a_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。 -/
def norm_0246cfbb068a_11 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账", .require⟩
theorem cases_0246cfbb068a_11 : Cases norm_0246cfbb068a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当建立民用散煤管理制度，制定民用散煤治理方案，实施奖励、补贴政策，推广使用清洁煤炭和节能环保炉，建立完善民用清洁煤炭销售网络和配送中心。 -/
def norm_0246cfbb068a_17 : Norm := ⟨"市人民政府", "建立民用散煤管理制度，制定民用散煤治理方案，实施奖励、补贴政策，推广使用清洁煤炭和节能环保炉，建立完善民用清洁煤炭销售网络和配送中心", .require⟩
theorem cases_0246cfbb068a_17 : Cases norm_0246cfbb068a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　钢铁企业应当加快设备升级改造，全面提升技术装备水平，推动炼铁、炼钢主体装备大型化及生产过程连续化、自动化、智能化，推进钢铁行业大气污染物超低排放，提升烧结、球团等工序污染治理能力和无组织排放管控水平。 -/
def norm_0246cfbb068a_21 : Norm := ⟨"钢铁企业", "加快设备升级改造，全面提升技术装备水平，推动炼铁、炼钢主体装备大型化及生产过程连续化、自动化、智能化，推进钢铁行业大气污染物超低排放，提升烧结、球团等工序污染治理能力和无组织排放管控水平", .require⟩
theorem cases_0246cfbb068a_21 : Cases norm_0246cfbb068a_21 .aligned .opposed := obligation _ _

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
-/
/- 原文节选　第二十三条　市人民政府应当加强社会信用体系建设，建立公共信用信息平台，制定统一的信用信息采集和分类管理标准。 -/
def norm_bae0ef3174bd_23 : Norm := ⟨"市人民政府", "加强社会信用体系建设，建立公共信用信息平台，制定统一的信用信息采集和分类管理标准", .require⟩
theorem cases_bae0ef3174bd_23 : Cases norm_bae0ef3174bd_23 .aligned .opposed := obligation _ _

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
-/
/- 原文节选　第三十一条　文物收藏单位应当利用收藏的文物开展科学研究、展示、教育等活动。 -/
def norm_02008b6a3c1d_31 : Norm := ⟨"文物收藏单位", "利用收藏的文物开展科学研究、展示、教育等活动", .require⟩
theorem cases_02008b6a3c1d_31 : Cases norm_02008b6a3c1d_31 .aligned .opposed := obligation _ _

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
-/
/- 原文节选　第六条　市人民政府应当组织编制日照茶产业发展规划。 -/
def norm_c8919a5c769c_6 : Norm := ⟨"市人民政府", "组织编制日照茶产业发展规划", .require⟩
theorem cases_c8919a5c769c_6 : Cases norm_c8919a5c769c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　茶行业社会组织应当规范行业行为，建立健全行业规范，引导茶叶生产经营者依法生产经营，推动行业自律和诚信建设。 -/
def norm_c8919a5c769c_7 : Norm := ⟨"茶行业社会组织", "规范行业行为，建立健全行业规范，引导茶叶生产经营者依法生产经营，推动行业自律和诚信建设", .require⟩
theorem cases_c8919a5c769c_7 : Cases norm_c8919a5c769c_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　茶叶生产经营者应当恪守社会公德，诚信经营，保障消费者的合法权益。 -/
def norm_c8919a5c769c_29 : Norm := ⟨"茶叶生产经营者", "恪守社会公德，诚信经营，保障消费者的合法权益", .require⟩
theorem cases_c8919a5c769c_29 : Cases norm_c8919a5c769c_29 .aligned .opposed := obligation _ _

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
-/
/- 原文节选　第三十一条　公安机关交通管理部门应当会同城市管理主管部门建立道路停车泊位使用状况动态评估制度，定期分析道路停车泊位的设置位置、数量等对交通流的影响，按照一路一策、逐年缩减、合理清退的原则及时作出调整。 -/
def norm_59751a7ced43_31 : Norm := ⟨"公安机关交通管理部门", "会同城市管理主管部门建立道路停车泊位使用状况动态评估制度，定期分析道路停车泊位的设置位置、数量等对交通流的影响，按照一路一策、逐年缩减、合理清退的原则及时作出调整", .require⟩
theorem cases_59751a7ced43_31 : Cases norm_59751a7ced43_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　任何单位和个人不得将废弃的机动车在道路、广场等公共区域或者公共停车场内停放。 -/
def norm_59751a7ced43_42 : Norm := ⟨"任何单位和个人", "将废弃的机动车在道路、广场等公共区域或者公共停车场内停放", .forbid⟩
theorem cases_59751a7ced43_42 : Cases norm_59751a7ced43_42 .opposed .aligned := prohibition _ _

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
-/
/- 原文节选　第十三条　海事管理机构应当会同有关部门，根据海域的自然状况、海上交通状况以及海上交通安全的需要，划定、调整并及时公布船舶沿海航路。 -/
def norm_7d936bc43c44_13 : Norm := ⟨"海事管理机构", "会同有关部门，根据海域的自然状况、海上交通状况以及海上交通安全的需要，划定、调整并及时公布船舶沿海航路", .require⟩
theorem cases_7d936bc43c44_13 : Cases norm_7d936bc43c44_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　海事管理机构应当根据海上交通安全管理的需要，划定、公布船舶报告区，并进行动态调整。 -/
def norm_7d936bc43c44_19 : Norm := ⟨"海事管理机构", "根据海上交通安全管理的需要，划定、公布船舶报告区，并进行动态调整", .require⟩
theorem cases_7d936bc43c44_19 : Cases norm_7d936bc43c44_19 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　海上搜救中心及其成员单位应当建立健全海上突发事件的预警、预防制度，根据不同的海上风险预警等级，做好相应的预防和应急处置工作。 -/
def norm_7d936bc43c44_41 : Norm := ⟨"海上搜救中心及其成员单位", "建立健全海上突发事件的预警、预防制度，根据不同的海上风险预警等级，做好相应的预防和应急处置工作", .require⟩
theorem cases_7d936bc43c44_41 : Cases norm_7d936bc43c44_41 .aligned .opposed := obligation _ _

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
-/
/- 原文节选　第十条　市人民政府海洋发展部门应当会同自然资源和规划、生态环境、发展改革、工业和信息化、住房城乡建设、交通运输、水利、农业农村、文化和旅游、城市管理以及其他有关部门，编制全市海岸带保护与利用规划，报市人民政府批准并公布实施。 -/
def norm_12cac828da32_10 : Norm := ⟨"市人民政府海洋发展部门", "会同自然资源和规划、生态环境、发展改革、工业和信息化、住房城乡建设、交通运输、水利、农业农村、文化和旅游、城市管理以及其他有关部门，编制全市海岸带保护与利用规划，报市人民政府批准并公布实施", .require⟩
theorem cases_12cac828da32_10 : Cases norm_12cac828da32_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府有关部门和区人民政府应当加强海岸带保护与利用规划实施管理，保障规划落实。 -/
def norm_12cac828da32_18 : Norm := ⟨"市人民政府有关部门和区人民政府", "加强海岸带保护与利用规划实施管理，保障规划落实", .require⟩
theorem cases_12cac828da32_18 : Cases norm_12cac828da32_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府生态环境部门应当依据国家有关标准和规范，定期组织对海岸带范围内的海洋环境、海洋生态进行监测、调查与评价，并按照规定发布相关公报或者专项通报。 -/
def norm_12cac828da32_49 : Norm := ⟨"市人民政府生态环境部门", "依据国家有关标准和规范，定期组织对海岸带范围内的海洋环境、海洋生态进行监测、调查与评价，并按照规定发布相关公报或者专项通报", .require⟩
theorem cases_12cac828da32_49 : Cases norm_12cac828da32_49 .aligned .opposed := obligation _ _

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
-/
/- 原文节选　第八条　各级人民政府应当加强海洋生态保护法律、法规的宣传教育，提升全社会水生生物资源养护和水域生态环境保护意识。 -/
def norm_8be92b1744b7_8 : Norm := ⟨"各级人民政府", "加强海洋生态保护法律、法规的宣传教育，提升全社会水生生物资源养护和水域生态环境保护意识", .require⟩
theorem cases_8be92b1744b7_8 : Cases norm_8be92b1744b7_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市渔业行政主管部门应当会同有关部门编制全市海洋牧场规划，报请市人民政府批准后组织实施。 -/
def norm_8be92b1744b7_9 : Norm := ⟨"市渔业行政主管部门", "会同有关部门编制全市海洋牧场规划，报请市人民政府批准后组织实施", .require⟩
theorem cases_8be92b1744b7_9 : Cases norm_8be92b1744b7_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　区人民政府应当落实海洋牧场安全生产属地管理责任，相关行政主管部门按照职责加强对海洋牧场平台运营安全的日常监督管理，定期登临平台实施现场检查。 -/
def norm_8be92b1744b7_31 : Norm := ⟨"区人民政府", "落实海洋牧场安全生产属地管理责任，相关行政主管部门按照职责加强对海洋牧场平台运营安全的日常监督管理，定期登临平台实施现场检查", .require⟩
theorem cases_8be92b1744b7_31 : Cases norm_8be92b1744b7_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　渔业行政主管部门应当建立海洋牧场信息库，实行海洋牧场管理信息公开制度。 -/
def norm_8be92b1744b7_32 : Norm := ⟨"渔业行政主管部门", "建立海洋牧场信息库，实行海洋牧场管理信息公开制度", .require⟩
theorem cases_8be92b1744b7_32 : Cases norm_8be92b1744b7_32 .aligned .opposed := obligation _ _

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
-/
/- 原文节选　第七条　物业服务行业组织应当建立和完善物业服务人以及从业人员自律制度，规范行业行为。 -/
def norm_72c390d7a7aa_7 : Norm := ⟨"物业服务行业组织", "建立和完善物业服务人以及从业人员自律制度，规范行业行为", .require⟩
theorem cases_72c390d7a7aa_7 : Cases norm_72c390d7a7aa_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　住宅物业的建设单位应当依法通过招标的方式选聘前期物业服务人。 -/
def norm_72c390d7a7aa_12 : Norm := ⟨"住宅物业的建设单位", "依法通过招标的方式选聘前期物业服务人", .require⟩
theorem cases_72c390d7a7aa_12 : Cases norm_72c390d7a7aa_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建设单位应当与物业服务人签订物业承接查验协议，对物业承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项作出明确约定。 -/
def norm_72c390d7a7aa_18 : Norm := ⟨"建设单位", "与物业服务人签订物业承接查验协议，对物业承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项作出明确约定", .require⟩
theorem cases_72c390d7a7aa_18 : Cases norm_72c390d7a7aa_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　物业主管部门应当加强对物业服务人的监督管理，开展物业服务人信用评价，促进物业服务行业提高服务水平。 -/
def norm_72c390d7a7aa_43 : Norm := ⟨"物业主管部门", "加强对物业服务人的监督管理，开展物业服务人信用评价，促进物业服务行业提高服务水平", .require⟩
theorem cases_72c390d7a7aa_43 : Cases norm_72c390d7a7aa_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　业主应当按照约定向物业服务人支付物业费。 -/
def norm_72c390d7a7aa_51 : Norm := ⟨"业主", "按照约定向物业服务人支付物业费", .require⟩
theorem cases_72c390d7a7aa_51 : Cases norm_72c390d7a7aa_51 .aligned .opposed := obligation _ _

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
-/
/- 原文节选　第九条　县（区）人民政府城市管理主管部门应当建立生活垃圾定时定点投放制度，确定生活垃圾具体投放时间段。 -/
def norm_39147acbc030_9 : Norm := ⟨"县（区）人民政府城市管理主管部门", "建立生活垃圾定时定点投放制度，确定生活垃圾具体投放时间段", .require⟩
theorem cases_39147acbc030_9 : Cases norm_39147acbc030_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理主管部门应当根据实际情况建立生活垃圾分类宣传教育基地和体验设施，免费向市民开放。 -/
def norm_39147acbc030_30 : Norm := ⟨"城市管理主管部门", "根据实际情况建立生活垃圾分类宣传教育基地和体验设施，免费向市民开放", .require⟩
theorem cases_39147acbc030_30 : Cases norm_39147acbc030_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府城市管理主管部门应当会同大数据、商务、生态环境等部门，建立生活垃圾分类管理信息平台，逐步采用视频监控或者物联网追溯等技术措施，实现全流程监管，并向社会公众提供分类投放、预约回收等查询服务。 -/
def norm_39147acbc030_36 : Norm := ⟨"市人民政府城市管理主管部门", "会同大数据、商务、生态环境等部门，建立生活垃圾分类管理信息平台，逐步采用视频监控或者物联网追溯等技术措施，实现全流程监管，并向社会公众提供分类投放、预约回收等查询服务", .require⟩
theorem cases_39147acbc030_36 : Cases norm_39147acbc030_36 .aligned .opposed := obligation _ _

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
-/
/- 原文节选　第五条　市人民政府应当加强对阳光海岸生态保护工作的组织领导，研究解决阳光海岸生态保护的重大事项。 -/
def norm_1fb9812f3fb9_5 : Norm := ⟨"市人民政府", "加强对阳光海岸生态保护工作的组织领导，研究解决阳光海岸生态保护的重大事项", .require⟩
theorem cases_1fb9812f3fb9_5 : Cases norm_1fb9812f3fb9_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　阳光海岸范围内的管理单位和经营者应当按照“谁利用谁保护、谁受益谁补偿、谁污染谁治理”原则，依法承担生态保护的义务。 -/
def norm_1fb9812f3fb9_8 : Norm := ⟨"阳光海岸范围内的管理单位和经营者", "按照“谁利用谁保护、谁受益谁补偿、谁污染谁治理”原则，依法承担生态保护的义务", .require⟩
theorem cases_1fb9812f3fb9_8 : Cases norm_1fb9812f3fb9_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当完善生态保护补偿机制，组织受益的各级财政，以及通过市场化、多元化方式筹集社会资金，对阳光海岸生态保护进行补偿。 -/
def norm_1fb9812f3fb9_9 : Norm := ⟨"市人民政府", "完善生态保护补偿机制，组织受益的各级财政，以及通过市场化、多元化方式筹集社会资金，对阳光海岸生态保护进行补偿", .require⟩
theorem cases_1fb9812f3fb9_9 : Cases norm_1fb9812f3fb9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　自然资源和规划部门应当开展沿海防护林有害生物监测、调查，采取生物、化学、物理防治相结合的方式，做好林业有害生物防治。 -/
def norm_1fb9812f3fb9_14 : Norm := ⟨"自然资源和规划部门", "开展沿海防护林有害生物监测、调查，采取生物、化学、物理防治相结合的方式，做好林业有害生物防治", .require⟩
theorem cases_1fb9812f3fb9_14 : Cases norm_1fb9812f3fb9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　管理单位应当根据生态承载能力、水域特点和安全条件，严格控制经营沙滩、海上游乐项目的类型、数量。 -/
def norm_1fb9812f3fb9_16 : Norm := ⟨"管理单位", "根据生态承载能力、水域特点和安全条件，严格控制经营沙滩、海上游乐项目的类型、数量", .require⟩
theorem cases_1fb9812f3fb9_16 : Cases norm_1fb9812f3fb9_16 .aligned .opposed := obligation _ _

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
-/
/- 原文节选　第八条　各级人民政府及其有关部门应当普及饮用水水源地保护法律、法规和科学知识，提高公众参与饮用水水源地保护的意识和能力。 -/
def norm_bf14dc861168_8 : Norm := ⟨"各级人民政府及其有关部门", "普及饮用水水源地保护法律、法规和科学知识，提高公众参与饮用水水源地保护的意识和能力", .require⟩
theorem cases_bf14dc861168_8 : Cases norm_bf14dc861168_8 .aligned .opposed := obligation _ _

end LocalLaw.Duty

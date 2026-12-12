import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
-/
/- 原文节选　第十条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在地方立法工作中的主导作用。 -/
def norm_11d725c005da_10 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_11d725c005da_10 : Cases norm_11d725c005da_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。 -/
def norm_11d725c005da_11 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_11d725c005da_11 : Cases norm_11d725c005da_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　常务委员会法制工作机构应当向市人民代表大会各专门委员会、常务委员会工作机构和市人民政府法制工作机构等单位征集立法规划和年度立法计划的建议项目，广泛征集市人民代表大会代表和常务委员会组成人员的意见，并在网站、报刊上公告，向社会公开征集立法建议项目。 -/
def norm_11d725c005da_22 : Norm := ⟨"常务委员会法制工作机构", "向市人民代表大会各专门委员会、常务委员会工作机构和市人民政府法制工作机构等单位征集立法规划和年度立法计划的建议项目，广泛征集市人民代表大会代表和常务委员会组成人员的意见，并在网站、报刊上公告，向社会公开征集立法建议项目", .require⟩
theorem cases_11d725c005da_22 : Cases norm_11d725c005da_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　常务委员会法制工作机构应当召开立项会议，组织专家逐项听取项目提出单位对立法建议项目的说明，对项目的必要性、合理性、可行性、立法时机等进行论证，并根据论证情况，拟定立法规划和年度立法计划项目，形成立法规划草案和年度立法计划草案。 -/
def norm_11d725c005da_25 : Norm := ⟨"常务委员会法制工作机构", "召开立项会议，组织专家逐项听取项目提出单位对立法建议项目的说明，对项目的必要性、合理性、可行性、立法时机等进行论证，并根据论证情况，拟定立法规划和年度立法计划项目，形成立法规划草案和年度立法计划草案", .require⟩
theorem cases_11d725c005da_25 : Cases norm_11d725c005da_25 .aligned .opposed := obligation _ _

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
-/
/- 原文节选　第八条　市人民政府应当会同绥化市人民政府建立安肇新河流域水污染防治联席会议制度，研究和解决安肇新河流域联合监测、联合执法、应急联动、设施共建、信息共享等重大问题，以及应对和处理跨行政区域突发水污染事故。 -/
def norm_f29a83a2fd30_8 : Norm := ⟨"市人民政府", "会同绥化市人民政府建立安肇新河流域水污染防治联席会议制度，研究和解决安肇新河流域联合监测、联合执法、应急联动、设施共建、信息共享等重大问题，以及应对和处理跨行政区域突发水污染事故", .require⟩
theorem cases_f29a83a2fd30_8 : Cases norm_f29a83a2fd30_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府生态环境主管部门应当协同绥化市人民政府生态环境主管部门建设安肇新河流域水环境质量监测平台，实现监测数据共享。 -/
def norm_f29a83a2fd30_11 : Norm := ⟨"市人民政府生态环境主管部门", "协同绥化市人民政府生态环境主管部门建设安肇新河流域水环境质量监测平台，实现监测数据共享", .require⟩
theorem cases_f29a83a2fd30_11 : Cases norm_f29a83a2fd30_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当协同绥化市人民政府加强安肇新河流域内的农业面源污染防治工作。 -/
def norm_f29a83a2fd30_12 : Norm := ⟨"市人民政府", "协同绥化市人民政府加强安肇新河流域内的农业面源污染防治工作", .require⟩
theorem cases_f29a83a2fd30_12 : Cases norm_f29a83a2fd30_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　实行排污许可管理的排污单位应当按照排污许可证的要求和有关标准规范，对其生产经营等活动中水污染物排放情况开展自行监测，保存原始监测记录，并建立环境管理台账记录制度。 -/
def norm_f29a83a2fd30_16 : Norm := ⟨"实行排污许可管理的排污单位", "按照排污许可证的要求和有关标准规范，对其生产经营等活动中水污染物排放情况开展自行监测，保存原始监测记录，并建立环境管理台账记录制度", .require⟩
theorem cases_f29a83a2fd30_16 : Cases norm_f29a83a2fd30_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城镇污水集中处理设施的运营单位应当保证城镇污水集中处理设施的正常运行，对城镇污水集中处理设施的出水水质负责。 -/
def norm_f29a83a2fd30_21 : Norm := ⟨"城镇污水集中处理设施的运营单位", "保证城镇污水集中处理设施的正常运行，对城镇污水集中处理设施的出水水质负责", .require⟩
theorem cases_f29a83a2fd30_21 : Cases norm_f29a83a2fd30_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当加强与省级有关部门的协调，组织有关部门在保障防洪安全的前提下，科学利用雨洪等水资源，推动改善安肇新河流域水环境质量状况。 -/
def norm_f29a83a2fd30_32 : Norm := ⟨"市人民政府", "加强与省级有关部门的协调，组织有关部门在保障防洪安全的前提下，科学利用雨洪等水资源，推动改善安肇新河流域水环境质量状况", .require⟩
theorem cases_f29a83a2fd30_32 : Cases norm_f29a83a2fd30_32 .aligned .opposed := obligation _ _

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
-/
/- 原文节选　第七条　市人民政府应当加强数据领域跨区域合作，促进数据基础设施互联、数据汇聚融通、场景应用协同，支持服务数据产业协同发展。 -/
def norm_b7eb3b047e78_7 : Norm := ⟨"市人民政府", "加强数据领域跨区域合作，促进数据基础设施互联、数据汇聚融通、场景应用协同，支持服务数据产业协同发展", .require⟩
theorem cases_b7eb3b047e78_7 : Cases norm_b7eb3b047e78_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市数据行政主管部门应当按照国家和省有关标准规范统筹建设和管理市公共数据资源平台，实现与省一体化公共数据资源平台互联互通。 -/
def norm_b7eb3b047e78_10 : Norm := ⟨"市数据行政主管部门", "按照国家和省有关标准规范统筹建设和管理市公共数据资源平台，实现与省一体化公共数据资源平台互联互通", .require⟩
theorem cases_b7eb3b047e78_10 : Cases norm_b7eb3b047e78_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公共管理和服务机构应当按照“应汇尽汇”的原则向市公共数据资源平台汇聚公共数据，并确保汇聚数据的准确性、时效性、完整性。 -/
def norm_b7eb3b047e78_14 : Norm := ⟨"公共管理和服务机构", "按照“应汇尽汇”的原则向市公共数据资源平台汇聚公共数据，并确保汇聚数据的准确性、时效性、完整性", .require⟩
theorem cases_b7eb3b047e78_14 : Cases norm_b7eb3b047e78_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市数据行政主管部门应当组织有关部门，按照部门职责建立健全本行政区域内人口、法人、电子证照、社会信用、自然资源和地理空间等基础数据库，根据需要推进医疗健康、社会保障、生态环境、应急管理等主题数据库建设。 -/
def norm_b7eb3b047e78_15 : Norm := ⟨"市数据行政主管部门", "组织有关部门，按照部门职责建立健全本行政区域内人口、法人、电子证照、社会信用、自然资源和地理空间等基础数据库，根据需要推进医疗健康、社会保障、生态环境、应急管理等主题数据库建设", .require⟩
theorem cases_b7eb3b047e78_15 : Cases norm_b7eb3b047e78_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市数据行政主管部门应当建立健全公共数据共享供需对接机制，明确工作流程。 -/
def norm_b7eb3b047e78_25 : Norm := ⟨"市数据行政主管部门", "建立健全公共数据共享供需对接机制，明确工作流程", .require⟩
theorem cases_b7eb3b047e78_25 : Cases norm_b7eb3b047e78_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市数据行政主管部门应当建立健全公共数据共享争议解决处理机制。 -/
def norm_b7eb3b047e78_27 : Norm := ⟨"市数据行政主管部门", "建立健全公共数据共享争议解决处理机制", .require⟩
theorem cases_b7eb3b047e78_27 : Cases norm_b7eb3b047e78_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市数据行政主管部门应当建立健全公共数据属地回流和反馈机制，积极争取和配合国家、省级应用系统的数据属地回流。 -/
def norm_b7eb3b047e78_28 : Norm := ⟨"市数据行政主管部门", "建立健全公共数据属地回流和反馈机制，积极争取和配合国家、省级应用系统的数据属地回流", .require⟩
theorem cases_b7eb3b047e78_28 : Cases norm_b7eb3b047e78_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公共管理和服务机构应当在维护国家数据安全、保护个人信息和商业秘密前提下，依法依规有序开放公共数据。 -/
def norm_b7eb3b047e78_29 : Norm := ⟨"公共管理和服务机构", "在维护国家数据安全、保护个人信息和商业秘密前提下，依法依规有序开放公共数据", .require⟩
theorem cases_b7eb3b047e78_29 : Cases norm_b7eb3b047e78_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当按照国家和省有关规定建立公共数据资源授权运营机制，以多元化方式运营公共数据资源，提高公共数据资源社会化开发利用水平。 -/
def norm_b7eb3b047e78_30 : Norm := ⟨"市人民政府", "按照国家和省有关规定建立公共数据资源授权运营机制，以多元化方式运营公共数据资源，提高公共数据资源社会化开发利用水平", .require⟩
theorem cases_b7eb3b047e78_30 : Cases norm_b7eb3b047e78_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当支持数据标注产业创新发展，打造数据标注产业示范基地，促进数据标注产业示范基地与高等学校合作，加强数据产业集聚区建设，推动项目、人才、载体等一体化配置。 -/
def norm_b7eb3b047e78_37 : Norm := ⟨"市人民政府", "支持数据标注产业创新发展，打造数据标注产业示范基地，促进数据标注产业示范基地与高等学校合作，加强数据产业集聚区建设，推动项目、人才、载体等一体化配置", .require⟩
theorem cases_b7eb3b047e78_37 : Cases norm_b7eb3b047e78_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府及其有关部门应当按照国家和省有关规定，完善落实数据分类分级保护制度和数据安全风险评估、报告、信息共享、监测预警、应急处置等机制，保障数据全生命周期安全。 -/
def norm_b7eb3b047e78_38 : Norm := ⟨"市人民政府及其有关部门", "按照国家和省有关规定，完善落实数据分类分级保护制度和数据安全风险评估、报告、信息共享、监测预警、应急处置等机制，保障数据全生命周期安全", .require⟩
theorem cases_b7eb3b047e78_38 : Cases norm_b7eb3b047e78_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当建立数据专家咨询制度，选聘高等学校、科研机构、企业、行业协会、相关部门的专家组建专家库，为数据工作提供专业意见。 -/
def norm_b7eb3b047e78_45 : Norm := ⟨"市人民政府", "建立数据专家咨询制度，选聘高等学校、科研机构、企业、行业协会、相关部门的专家组建专家库，为数据工作提供专业意见", .require⟩
theorem cases_b7eb3b047e78_45 : Cases norm_b7eb3b047e78_45 .aligned .opposed := obligation _ _

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
-/
/- 原文节选　第八条　公民应当树立国家观念，弘扬爱国主义精神，维护国家统一、安全、荣誉和利益，践行社会主义核心价值观，传承中华民族传统美德，积极参与社会公德、职业道德、家庭美德和个人品德建设，树立文明新风，弘扬社会正气，自觉抵制不文明行为。 -/
def norm_7db97db6278d_8 : Norm := ⟨"公民", "树立国家观念，弘扬爱国主义精神，维护国家统一、安全、荣誉和利益，践行社会主义核心价值观，传承中华民族传统美德，积极参与社会公德、职业道德、家庭美德和个人品德建设，树立文明新风，弘扬社会正气，自觉抵制不文明行为", .require⟩
theorem cases_7db97db6278d_8 : Cases norm_7db97db6278d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当热爱家乡，知晓家乡历史地域文化，热情礼貌待客，主动介绍民情风俗，宣传大庆精神（铁人精神），展示文明城市形象。 -/
def norm_7db97db6278d_9 : Norm := ⟨"公民", "热爱家乡，知晓家乡历史地域文化，热情礼貌待客，主动介绍民情风俗，宣传大庆精神（铁人精神），展示文明城市形象", .require⟩
theorem cases_7db97db6278d_9 : Cases norm_7db97db6278d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当弘扬拥军优属、拥政爱民的优良传统，尊崇英雄烈士，尊重、关爱军人及其家属。 -/
def norm_7db97db6278d_10 : Norm := ⟨"公民", "弘扬拥军优属、拥政爱民的优良传统，尊崇英雄烈士，尊重、关爱军人及其家属", .require⟩
theorem cases_7db97db6278d_10 : Cases norm_7db97db6278d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当尊重少数民族风俗习惯、宗教信仰，维护平等、团结、互助、和谐的社会主义民族关系。 -/
def norm_7db97db6278d_11 : Norm := ⟨"公民", "尊重少数民族风俗习惯、宗教信仰，维护平等、团结、互助、和谐的社会主义民族关系", .require⟩
theorem cases_7db97db6278d_11 : Cases norm_7db97db6278d_11 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　公共场所经营管理单位应当按照有关规定，设置文明引导标识，保持环境整洁卫生，维护良好秩序，开展文明行为宣传，引导、规范文明行为。 -/
def norm_7db97db6278d_42 : Norm := ⟨"公共场所经营管理单位", "按照有关规定，设置文明引导标识，保持环境整洁卫生，维护良好秩序，开展文明行为宣传，引导、规范文明行为", .require⟩
theorem cases_7db97db6278d_42 : Cases norm_7db97db6278d_42 .aligned .opposed := obligation _ _

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
-/
/- 原文节选　第三十三条　发展和改革部门应当加强停车服务市场的价格监测，定期开展停车服务成本监审或者调查，并向社会公布行业社会平均成本。 -/
def norm_ca3aba27e2bb_33 : Norm := ⟨"发展和改革部门", "加强停车服务市场的价格监测，定期开展停车服务成本监审或者调查，并向社会公布行业社会平均成本", .require⟩
theorem cases_ca3aba27e2bb_33 : Cases norm_ca3aba27e2bb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市场监督管理部门应当加强停车服务收费监督管理，依法及时查处违法行为。 -/
def norm_ca3aba27e2bb_34 : Norm := ⟨"市场监督管理部门", "加强停车服务收费监督管理，依法及时查处违法行为", .require⟩
theorem cases_ca3aba27e2bb_34 : Cases norm_ca3aba27e2bb_34 .aligned .opposed := obligation _ _

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
-/
/- 原文节选　第十二条　交通运输主管部门应当建立举报投诉制度，公开举报投诉方式，对举报投诉依法开展调查和处理，并将结果向举报人、投诉人反馈。 -/
def norm_5c099da75f33_12 : Norm := ⟨"交通运输主管部门", "建立举报投诉制度，公开举报投诉方式，对举报投诉依法开展调查和处理，并将结果向举报人、投诉人反馈", .require⟩
theorem cases_5c099da75f33_12 : Cases norm_5c099da75f33_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　交通运输主管部门应当积极宣传道路客运经营管理法律法规，引导社会公众乘坐合法的道路客运经营车辆，配合做好查处道路非法客运工作。 -/
def norm_5c099da75f33_13 : Norm := ⟨"交通运输主管部门", "积极宣传道路客运经营管理法律法规，引导社会公众乘坐合法的道路客运经营车辆，配合做好查处道路非法客运工作", .require⟩
theorem cases_5c099da75f33_13 : Cases norm_5c099da75f33_13 .aligned .opposed := obligation _ _

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
-/
/- 原文节选　第十三条　各级人民政府应当将符合最低生活保障条件的残疾人家庭及时纳入当地最低生活保障范围，并按照规定对最低生活保障家庭中的重度残疾人给予最低生活保障金加发的照顾。 -/
def norm_4df25df5a7c3_13 : Norm := ⟨"各级人民政府", "将符合最低生活保障条件的残疾人家庭及时纳入当地最低生活保障范围，并按照规定对最低生活保障家庭中的重度残疾人给予最低生活保障金加发的照顾", .require⟩
theorem cases_4df25df5a7c3_13 : Cases norm_4df25df5a7c3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当按照有关规定，为在校接受教育的残疾学生和困难残疾人家庭的学生给予教育救助。 -/
def norm_4df25df5a7c3_18 : Norm := ⟨"各级人民政府", "按照有关规定，为在校接受教育的残疾学生和困难残疾人家庭的学生给予教育救助", .require⟩
theorem cases_4df25df5a7c3_18 : Cases norm_4df25df5a7c3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　医疗机构应当设立残疾人优先就医窗口，优先为残疾人就医提供挂号、就诊、检查、取药、住院等服务。 -/
def norm_4df25df5a7c3_23 : Norm := ⟨"医疗机构", "设立残疾人优先就医窗口，优先为残疾人就医提供挂号、就诊、检查、取药、住院等服务", .require⟩
theorem cases_4df25df5a7c3_23 : Cases norm_4df25df5a7c3_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府及其有关部门应当开展残疾人应急科普宣传，引导残疾人增强自救互救能力。 -/
def norm_4df25df5a7c3_26 : Norm := ⟨"各级人民政府及其有关部门", "开展残疾人应急科普宣传，引导残疾人增强自救互救能力", .require⟩
theorem cases_4df25df5a7c3_26 : Cases norm_4df25df5a7c3_26 .aligned .opposed := obligation _ _

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
-/
/- 原文节选　第九条　市人民政府应当建立海绵城市建设管理专家库，为海绵城市建设管理提供相关技术研究、业务指导、评审论证等服务。 -/
def norm_bf5663d9e07e_9 : Norm := ⟨"市人民政府", "建立海绵城市建设管理专家库，为海绵城市建设管理提供相关技术研究、业务指导、评审论证等服务", .require⟩
theorem cases_bf5663d9e07e_9 : Cases norm_bf5663d9e07e_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当加强海绵城市智慧平台建设，建立海绵城市信息管理系统，提升海绵城市建设管理信息化水平。 -/
def norm_bf5663d9e07e_29 : Norm := ⟨"市人民政府", "加强海绵城市智慧平台建设，建立海绵城市信息管理系统，提升海绵城市建设管理信息化水平", .require⟩
theorem cases_bf5663d9e07e_29 : Cases norm_bf5663d9e07e_29 .aligned .opposed := obligation _ _

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
-/
/- 原文节选　第二十六条　业主委员会应当依法履行职责，执行业主大会决定的事项，接受业主大会和业主的监督，向业主大会报告年度履职情况。 -/
def norm_cbae8a51b995_26 : Norm := ⟨"业主委员会", "依法履行职责，执行业主大会决定的事项，接受业主大会和业主的监督，向业主大会报告年度履职情况", .require⟩
theorem cases_cbae8a51b995_26 : Cases norm_cbae8a51b995_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　业主委员会应当按照业主大会议事规则的规定和业主大会的决定，召开业主委员会会议。 -/
def norm_cbae8a51b995_27 : Norm := ⟨"业主委员会", "按照业主大会议事规则的规定和业主大会的决定，召开业主委员会会议", .require⟩
theorem cases_cbae8a51b995_27 : Cases norm_cbae8a51b995_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　业主委员会应当建立印章管理制度，指定专人保管印章。 -/
def norm_cbae8a51b995_30 : Norm := ⟨"业主委员会", "建立印章管理制度，指定专人保管印章", .require⟩
theorem cases_cbae8a51b995_30 : Cases norm_cbae8a51b995_30 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市物业行政主管部门应当会同相关部门制定管理规约、业主大会议事规则、承接查验备案表，以及物业管理招标投标、业主大会筹备组建、物业服务企业选聘和解聘等工作涉及的合同范本或者参考文本和工作流程，供物业服务相关主体参考使用。 -/
def norm_cbae8a51b995_60 : Norm := ⟨"市物业行政主管部门", "会同相关部门制定管理规约、业主大会议事规则、承接查验备案表，以及物业管理招标投标、业主大会筹备组建、物业服务企业选聘和解聘等工作涉及的合同范本或者参考文本和工作流程，供物业服务相关主体参考使用", .require⟩
theorem cases_cbae8a51b995_60 : Cases norm_cbae8a51b995_60 .aligned .opposed := obligation _ _

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
-/
/- 原文节选　第十二条　县（区）人民政府城市管理部门应当通过摇号、抽签等公开方式，为进入露天市场的经营者确定摊位。 -/
def norm_c74c73cc40bd_12 : Norm := ⟨"县（区）人民政府城市管理部门", "通过摇号、抽签等公开方式，为进入露天市场的经营者确定摊位", .require⟩
theorem cases_c74c73cc40bd_12 : Cases norm_c74c73cc40bd_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县（区）人民政府应当建立露天市场商品抽样检验检测制度。 -/
def norm_c74c73cc40bd_15 : Norm := ⟨"县（区）人民政府", "建立露天市场商品抽样检验检测制度", .require⟩
theorem cases_c74c73cc40bd_15 : Cases norm_c74c73cc40bd_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty

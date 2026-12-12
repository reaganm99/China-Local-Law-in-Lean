import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
-/
/- 原文节选　第二十二条　单位和个人应当维护城市环境卫生，对破坏城市环境卫生、损坏环境卫生设施的行为有权劝阻和举报。 -/
def norm_e7fe43f9acce_22 : Norm := ⟨"单位和个人", "维护城市环境卫生，对破坏城市环境卫生、损坏环境卫生设施的行为有权劝阻和举报", .require⟩
theorem cases_e7fe43f9acce_22 : Cases norm_e7fe43f9acce_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　单位和个人不得侵占、损坏、封闭或者擅自拆除环境卫生设施及其附属设施，改变其用途。 -/
def norm_e7fe43f9acce_25 : Norm := ⟨"单位和个人", "侵占、损坏、封闭或者擅自拆除环境卫生设施及其附属设施，改变其用途", .forbid⟩
theorem cases_e7fe43f9acce_25 : Cases norm_e7fe43f9acce_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　任何单位和个人不得妨碍、阻挠环境卫生工作人员作业。 -/
def norm_e7fe43f9acce_26 : Norm := ⟨"任何单位和个人", "妨碍、阻挠环境卫生工作人员作业", .forbid⟩
theorem cases_e7fe43f9acce_26 : Cases norm_e7fe43f9acce_26 .opposed .aligned := prohibition _ _

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
-/
/- 原文节选　第四条　固原市人民政府应当加强对须弥山石窟的保护和管理工作，协调处理规划、建设、保护、利用和管理中的重大事项。 -/
def norm_03a2da79ab3e_4 : Norm := ⟨"固原市人民政府", "加强对须弥山石窟的保护和管理工作，协调处理规划、建设、保护、利用和管理中的重大事项", .require⟩
theorem cases_03a2da79ab3e_4 : Cases norm_03a2da79ab3e_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府文物行政部门应当会同有关部门开展须弥山石窟地质环境勘察，并制定地质环境灾害防治应急预案。 -/
def norm_03a2da79ab3e_9 : Norm := ⟨"市人民政府文物行政部门", "会同有关部门开展须弥山石窟地质环境勘察，并制定地质环境灾害防治应急预案", .require⟩
theorem cases_03a2da79ab3e_9 : Cases norm_03a2da79ab3e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　须弥山文物保护管理机构应当建立健全文物保护管理制度和安全防范措施，配备防火、防盗、防生物危害、防自然损坏等设施设备，确保文物安全。 -/
def norm_03a2da79ab3e_10 : Norm := ⟨"须弥山文物保护管理机构", "建立健全文物保护管理制度和安全防范措施，配备防火、防盗、防生物危害、防自然损坏等设施设备，确保文物安全", .require⟩
theorem cases_03a2da79ab3e_10 : Cases norm_03a2da79ab3e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　须弥山石窟保护管理机构应当建立须弥山石窟文物记录档案。 -/
def norm_03a2da79ab3e_15 : Norm := ⟨"须弥山石窟保护管理机构", "建立须弥山石窟文物记录档案", .require⟩
theorem cases_03a2da79ab3e_15 : Cases norm_03a2da79ab3e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　须弥山石窟保护管理机构应当加强与高等院校、科研机构和其他组织的交流、合作，开展科学研究。 -/
def norm_03a2da79ab3e_17 : Norm := ⟨"须弥山石窟保护管理机构", "加强与高等院校、科研机构和其他组织的交流、合作，开展科学研究", .require⟩
theorem cases_03a2da79ab3e_17 : Cases norm_03a2da79ab3e_17 .aligned .opposed := obligation _ _

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
-/
/- 原文节选　第八条　原州区文物行政主管部门应当建立专家咨询制度，组建地方专家库。 -/
def norm_0f3af937d1a9_8 : Norm := ⟨"原州区文物行政主管部门", "建立专家咨询制度，组建地方专家库", .require⟩
theorem cases_0f3af937d1a9_8 : Cases norm_0f3af937d1a9_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　原州区人民政府应当会同有关部门，根据国土空间总体规划编制固原古城遗址保护规划，按照有关规定报请批准、公布、备案。 -/
def norm_0f3af937d1a9_9 : Norm := ⟨"原州区人民政府", "会同有关部门，根据国土空间总体规划编制固原古城遗址保护规划，按照有关规定报请批准、公布、备案", .require⟩
theorem cases_0f3af937d1a9_9 : Cases norm_0f3af937d1a9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　任何单位和个人不得非法占有、买卖固原古城遗址的砖石构件。 -/
def norm_0f3af937d1a9_12 : Norm := ⟨"任何单位和个人", "非法占有、买卖固原古城遗址的砖石构件", .forbid⟩
theorem cases_0f3af937d1a9_12 : Cases norm_0f3af937d1a9_12 .opposed .aligned := prohibition _ _

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
-/
/- 原文节选　第八条　常务委员会法制工作机构应当综合研究代表议案、建议、有关方面意见和论证情况，根据经济社会发展的需要，负责编制立法规划草案初稿和拟订年度立法计划草案初稿。 -/
def norm_c1a3abfdb4f8_8 : Norm := ⟨"常务委员会法制工作机构", "综合研究代表议案、建议、有关方面意见和论证情况，根据经济社会发展的需要，负责编制立法规划草案初稿和拟订年度立法计划草案初稿", .require⟩
theorem cases_c1a3abfdb4f8_8 : Cases norm_c1a3abfdb4f8_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　常务委员会法制工作机构应当在报送常务委员会主任会议（以下简称主任会议）前，将立法规划草案、年度立法计划草案以及相关材料报送自治区人民代表大会法制委员会和常务委员会法制工作委员会征求意见。 -/
def norm_c1a3abfdb4f8_9 : Norm := ⟨"常务委员会法制工作机构", "在报送常务委员会主任会议（以下简称主任会议）前，将立法规划草案、年度立法计划草案以及相关材料报送自治区人民代表大会法制委员会和常务委员会法制工作委员会征求意见", .require⟩
theorem cases_c1a3abfdb4f8_9 : Cases norm_c1a3abfdb4f8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　常务委员会法制工作机构应当结合自治区人民代表大会法制委员会和常务委员会法制工作委员会的意见修改完善立法规划草案和年度立法计划草案，并报主任会议决定。 -/
def norm_c1a3abfdb4f8_10 : Norm := ⟨"常务委员会法制工作机构", "结合自治区人民代表大会法制委员会和常务委员会法制工作委员会的意见修改完善立法规划草案和年度立法计划草案，并报主任会议决定", .require⟩
theorem cases_c1a3abfdb4f8_10 : Cases norm_c1a3abfdb4f8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　有关部门和单位应当根据年度立法计划的安排，按照起草工作要求，做好有关法规草案的起草工作。 -/
def norm_c1a3abfdb4f8_13 : Norm := ⟨"有关部门和单位", "根据年度立法计划的安排，按照起草工作要求，做好有关法规草案的起草工作", .require⟩
theorem cases_c1a3abfdb4f8_13 : Cases norm_c1a3abfdb4f8_13 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　常务委员会应当在法规公布后，并按有关规定办理备案事宜。 -/
def norm_c1a3abfdb4f8_55 : Norm := ⟨"常务委员会", "在法规公布后，并按有关规定办理备案事宜", .require⟩
theorem cases_c1a3abfdb4f8_55 : Cases norm_c1a3abfdb4f8_55 .aligned .opposed := obligation _ _

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
-/
/- 原文节选　第五条　固原市人民政府应当加强对固原北朝隋唐墓地保护工作的领导，协调处理规划、建设、保护和利用中的重大事项。 -/
def norm_0562b9d3673a_5 : Norm := ⟨"固原市人民政府", "加强对固原北朝隋唐墓地保护工作的领导，协调处理规划、建设、保护和利用中的重大事项", .require⟩
theorem cases_0562b9d3673a_5 : Cases norm_0562b9d3673a_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　原州区文物行政主管部门应当制定固原北朝隋唐墓地保护应急预案。 -/
def norm_0562b9d3673a_20 : Norm := ⟨"原州区文物行政主管部门", "制定固原北朝隋唐墓地保护应急预案", .require⟩
theorem cases_0562b9d3673a_20 : Cases norm_0562b9d3673a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　原州区文物保护管理机构应当加强与高等院校、科研机构和其他组织的交流、合作，开展固原北朝隋唐墓地的科学研究。 -/
def norm_0562b9d3673a_22 : Norm := ⟨"原州区文物保护管理机构", "加强与高等院校、科研机构和其他组织的交流、合作，开展固原北朝隋唐墓地的科学研究", .require⟩
theorem cases_0562b9d3673a_22 : Cases norm_0562b9d3673a_22 .aligned .opposed := obligation _ _

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
-/
/- 原文节选　第八条　单位和个人应当爱护城市公共设施，对损害、破坏城市市容设施的，有权进行劝阻、投诉和举报。 -/
def norm_dca5e18cc380_8 : Norm := ⟨"单位和个人", "爱护城市公共设施，对损害、破坏城市市容设施的，有权进行劝阻、投诉和举报", .require⟩
theorem cases_dca5e18cc380_8 : Cases norm_dca5e18cc380_8 .aligned .opposed := obligation _ _

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
-/
/- 原文节选　第五条　市人民政府和清水河流域县（区）人民政府应当加强对清水河流域保护管理的组织领导，将清水河流域保护纳入国民经济和社会发展规划、国土空间规划，加大流域保护的财政投入，所需工作经费纳入本级财政预算。 -/
def norm_d2570a9d85b9_5 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府", "加强对清水河流域保护管理的组织领导，将清水河流域保护纳入国民经济和社会发展规划、国土空间规划，加大流域保护的财政投入，所需工作经费纳入本级财政预算", .require⟩
theorem cases_d2570a9d85b9_5 : Cases norm_d2570a9d85b9_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　清水河流域各级人民政府应当按照水土保持规划，采取封育保护、自然修复和人工植树种草等措施，扩大林草覆盖面积，涵养水源，预防和减轻水土流失。 -/
def norm_d2570a9d85b9_9 : Norm := ⟨"清水河流域各级人民政府", "按照水土保持规划，采取封育保护、自然修复和人工植树种草等措施，扩大林草覆盖面积，涵养水源，预防和减轻水土流失", .require⟩
theorem cases_d2570a9d85b9_9 : Cases norm_d2570a9d85b9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府和清水河流域县（区）人民政府应当采取防护林建设、禁牧封育、沙化土地封禁保护等措施，加强清水河流域内生态缓冲带、人工湿地、草原保护与修复，科学治理荒漠化、沙化土地，推进小流域综合治理、坡耕地综合整治、适地植被建设等水土保持重点工程，有效减少入黄泥沙。 -/
def norm_d2570a9d85b9_10 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府", "采取防护林建设、禁牧封育、沙化土地封禁保护等措施，加强清水河流域内生态缓冲带、人工湿地、草原保护与修复，科学治理荒漠化、沙化土地，推进小流域综合治理、坡耕地综合整治、适地植被建设等水土保持重点工程，有效减少入黄泥沙", .require⟩
theorem cases_d2570a9d85b9_10 : Cases norm_d2570a9d85b9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府和清水河流域县（区）人民政府应当因地制宜加快开展历史遗留矿山生态环境治理和恢复，加强对在建和生产矿山的监督管理，督促采矿权人履行矿山污染防治和生态修复责任。 -/
def norm_d2570a9d85b9_11 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府", "因地制宜加快开展历史遗留矿山生态环境治理和恢复，加强对在建和生产矿山的监督管理，督促采矿权人履行矿山污染防治和生态修复责任", .require⟩
theorem cases_d2570a9d85b9_11 : Cases norm_d2570a9d85b9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府和清水河流域县（区）人民政府应当加强清水河生态用水保障，建立河流生态流量调度机制，落实河流生态流量管控指标，增强河流生态调节能力。 -/
def norm_d2570a9d85b9_12 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府", "加强清水河生态用水保障，建立河流生态流量调度机制，落实河流生态流量管控指标，增强河流生态调节能力", .require⟩
theorem cases_d2570a9d85b9_12 : Cases norm_d2570a9d85b9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府和清水河流域县（区）人民政府应当建立灾害风险隐患排查机制、水沙调控和防洪调度机制，采取措施加快病险水库、淤地坝除险加固和提升改造，加强水工程联合调度，提高防御水旱等灾害的整体能力。 -/
def norm_d2570a9d85b9_13 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府", "建立灾害风险隐患排查机制、水沙调控和防洪调度机制，采取措施加快病险水库、淤地坝除险加固和提升改造，加强水工程联合调度，提高防御水旱等灾害的整体能力", .require⟩
theorem cases_d2570a9d85b9_13 : Cases norm_d2570a9d85b9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府和清水河流域县（区）人民政府应当对本行政区域的排污口定期组织排查整治，明确责任主体，实施分类管理。 -/
def norm_d2570a9d85b9_14 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府", "对本行政区域的排污口定期组织排查整治，明确责任主体，实施分类管理", .require⟩
theorem cases_d2570a9d85b9_14 : Cases norm_d2570a9d85b9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府和清水河流域县（区）人民政府及其有关部门应当加强农业面源污染防治，指导科学合理减量使用农药、化肥等农业投入品，推进农业废弃物综合利用和无害化处理，实施农田退水污染综合治理，依法防治畜禽、水产养殖等造成的污染。 -/
def norm_d2570a9d85b9_15 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府及其有关部门", "加强农业面源污染防治，指导科学合理减量使用农药、化肥等农业投入品，推进农业废弃物综合利用和无害化处理，实施农田退水污染综合治理，依法防治畜禽、水产养殖等造成的污染", .require⟩
theorem cases_d2570a9d85b9_15 : Cases norm_d2570a9d85b9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府和清水河流域县（区）人民政府应当加强城乡污水集中处理设施、固体废物处置设施的建设和运行维护，因地制宜推进农村厕所改造、生活垃圾处理和污水治理，消除黑臭水体。 -/
def norm_d2570a9d85b9_17 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府", "加强城乡污水集中处理设施、固体废物处置设施的建设和运行维护，因地制宜推进农村厕所改造、生活垃圾处理和污水治理，消除黑臭水体", .require⟩
theorem cases_d2570a9d85b9_17 : Cases norm_d2570a9d85b9_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府和清水河流域县（区）人民政府应当与吴忠市、中卫市同级人民政府探索开展清水河流域横向生态保护补偿，建立健全市场化、多元化、可持续的清水河流域生态保护补偿制度。 -/
def norm_d2570a9d85b9_19 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府", "与吴忠市、中卫市同级人民政府探索开展清水河流域横向生态保护补偿，建立健全市场化、多元化、可持续的清水河流域生态保护补偿制度", .require⟩
theorem cases_d2570a9d85b9_19 : Cases norm_d2570a9d85b9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府和清水河流域县（区）人民政府及其有关部门应当与吴忠市、中卫市同级人民政府及其有关部门建立清水河流域协同执法机制，统一执法程序、裁量基准和处罚标准，协商确定执法计划，组织联合调查、协同执法。 -/
def norm_d2570a9d85b9_21 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府及其有关部门", "与吴忠市、中卫市同级人民政府及其有关部门建立清水河流域协同执法机制，统一执法程序、裁量基准和处罚标准，协商确定执法计划，组织联合调查、协同执法", .require⟩
theorem cases_d2570a9d85b9_21 : Cases norm_d2570a9d85b9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府和清水河流域县（区）人民政府及其有关部门应当与吴忠市、中卫市同级人民政府及其有关部门建立清水河流域水环境、水资源、水文、气象、自然灾害等监测网络体系，实现信息共享。 -/
def norm_d2570a9d85b9_22 : Norm := ⟨"市人民政府和清水河流域县（区）人民政府及其有关部门", "与吴忠市、中卫市同级人民政府及其有关部门建立清水河流域水环境、水资源、水文、气象、自然灾害等监测网络体系，实现信息共享", .require⟩
theorem cases_d2570a9d85b9_22 : Cases norm_d2570a9d85b9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民代表大会常务委员会和清水河流域县（区）人民代表大会常务委员会应当与流域同级人民代表大会常务委员会建立监督协作机制，协同开展执法检查、专题调研等活动，保障有关法律、法规在清水河流域的实施。 -/
def norm_d2570a9d85b9_23 : Norm := ⟨"市人民代表大会常务委员会和清水河流域县（区）人民代表大会常务委员会", "与流域同级人民代表大会常务委员会建立监督协作机制，协同开展执法检查、专题调研等活动，保障有关法律、法规在清水河流域的实施", .require⟩
theorem cases_d2570a9d85b9_23 : Cases norm_d2570a9d85b9_23 .aligned .opposed := obligation _ _

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
-/
/- 原文节选　第八条　各级人民政府及有关部门应当通过各种形式开展移风易俗相关法律、法规和政策的宣传。 -/
def norm_52b903b3ab1c_8 : Norm := ⟨"各级人民政府及有关部门", "通过各种形式开展移风易俗相关法律、法规和政策的宣传", .require⟩
theorem cases_52b903b3ab1c_8 : Cases norm_52b903b3ab1c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公民应当崇尚科学，反对封建迷信，自觉抵制邪教。 -/
def norm_52b903b3ab1c_14 : Norm := ⟨"公民", "崇尚科学，反对封建迷信，自觉抵制邪教", .require⟩
theorem cases_52b903b3ab1c_14 : Cases norm_52b903b3ab1c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公民应当弘扬孝亲敬老、尊老爱幼、男女平等、夫妻和睦等家庭美德，爱清洁、讲文明，维护环境卫生。 -/
def norm_52b903b3ab1c_15 : Norm := ⟨"公民", "弘扬孝亲敬老、尊老爱幼、男女平等、夫妻和睦等家庭美德，爱清洁、讲文明，维护环境卫生", .require⟩
theorem cases_52b903b3ab1c_15 : Cases norm_52b903b3ab1c_15 .aligned .opposed := obligation _ _

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
-/
/- 原文节选　第十条　县（区）人民政府文化行政主管部门应当定期开展红色文化遗址普查和专项调查，建立红色文化遗址档案和信息管理数据库。 -/
def norm_131dc940e8c6_10 : Norm := ⟨"县（区）人民政府文化行政主管部门", "定期开展红色文化遗址普查和专项调查，建立红色文化遗址档案和信息管理数据库", .require⟩
theorem cases_131dc940e8c6_10 : Cases norm_131dc940e8c6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　文化行政主管部门应当会同有关部门编制红色文化遗址保护专项规划，报本级人民政府批准后实施。 -/
def norm_131dc940e8c6_14 : Norm := ⟨"文化行政主管部门", "会同有关部门编制红色文化遗址保护专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_131dc940e8c6_14 : Cases norm_131dc940e8c6_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县（区）人民政府文化行政主管部门应当与红色文化遗址保护责任人签订保护管理协议，约定保护内容、措施及保护责任人的权利和责任。 -/
def norm_131dc940e8c6_20 : Norm := ⟨"县（区）人民政府文化行政主管部门", "与红色文化遗址保护责任人签订保护管理协议，约定保护内容、措施及保护责任人的权利和责任", .require⟩
theorem cases_131dc940e8c6_20 : Cases norm_131dc940e8c6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县（区）人民政府文化行政主管部门应当建立健全红色文化遗址保护登记、定期巡查、安全管理等工作制度。 -/
def norm_131dc940e8c6_22 : Norm := ⟨"县（区）人民政府文化行政主管部门", "建立健全红色文化遗址保护登记、定期巡查、安全管理等工作制度", .require⟩
theorem cases_131dc940e8c6_22 : Cases norm_131dc940e8c6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　文化行政主管部门应当会同有关部门对红色文化遗址保护状况进行定期检查，公布举报电话和信箱，依法受理举报，及时查处违法行为。 -/
def norm_131dc940e8c6_29 : Norm := ⟨"文化行政主管部门", "会同有关部门对红色文化遗址保护状况进行定期检查，公布举报电话和信箱，依法受理举报，及时查处违法行为", .require⟩
theorem cases_131dc940e8c6_29 : Cases norm_131dc940e8c6_29 .aligned .opposed := obligation _ _

end LocalLaw.Duty

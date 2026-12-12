import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
-/
/- 原文节选　第五条　市人民代表大会代表应当依法行使代表职权，履行代表义务，发挥代表作用。 -/
def norm_b6a7b4277352_5 : Norm := ⟨"市人民代表大会代表", "依法行使代表职权，履行代表义务，发挥代表作用", .require⟩
theorem cases_b6a7b4277352_5 : Cases norm_b6a7b4277352_5 .aligned .opposed := obligation _ _

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
-/
/- 原文节选　第六条　各级人民政府应当采取相关措施，推进农村环境卫生综合治理体制机制改革与创新，鼓励社会资本参与农村环境卫生综合治理，鼓励企业、社会组织、志愿者参与农村环境卫生综合治理活动，组织开展卫生村组和卫生家庭创建活动。 -/
def norm_d2161f2e7789_6 : Norm := ⟨"各级人民政府", "采取相关措施，推进农村环境卫生综合治理体制机制改革与创新，鼓励社会资本参与农村环境卫生综合治理，鼓励企业、社会组织、志愿者参与农村环境卫生综合治理活动，组织开展卫生村组和卫生家庭创建活动", .require⟩
theorem cases_d2161f2e7789_6 : Cases norm_d2161f2e7789_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当采取措施，鼓励和支持农村居民使用天然气、煤层气、太阳能等清洁能源，提高农村清洁能源普及率。 -/
def norm_d2161f2e7789_14 : Norm := ⟨"各级人民政府", "采取措施，鼓励和支持农村居民使用天然气、煤层气、太阳能等清洁能源，提高农村清洁能源普及率", .require⟩
theorem cases_d2161f2e7789_14 : Cases norm_d2161f2e7789_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　农村居民应当增强环境保护卫生健康意识，减少生活垃圾产生，自觉遵守农村生活垃圾分类管理规定，分类投放生活垃圾，共同保护和改善农村卫生环境。 -/
def norm_d2161f2e7789_21 : Norm := ⟨"农村居民", "增强环境保护卫生健康意识，减少生活垃圾产生，自觉遵守农村生活垃圾分类管理规定，分类投放生活垃圾，共同保护和改善农村卫生环境", .require⟩
theorem cases_d2161f2e7789_21 : Cases norm_d2161f2e7789_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　村民委员会应当根据本村实际情况，建立农村保洁制度，建立农村保洁队伍，配备专（兼）职垃圾卫生管理人员或者保洁人员负责农村公共区域环境卫生保洁工作。 -/
def norm_d2161f2e7789_23 : Norm := ⟨"村民委员会", "根据本村实际情况，建立农村保洁制度，建立农村保洁队伍，配备专（兼）职垃圾卫生管理人员或者保洁人员负责农村公共区域环境卫生保洁工作", .require⟩
theorem cases_d2161f2e7789_23 : Cases norm_d2161f2e7789_23 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　乡（镇）人民政府应当按照规划要求，指导乡（镇）人民政府所在地的村合理规划建设街道和集贸市场，保持主次干道、街道两侧、集贸市场文化广场整洁干净。 -/
def norm_d2161f2e7789_42 : Norm := ⟨"乡（镇）人民政府", "按照规划要求，指导乡（镇）人民政府所在地的村合理规划建设街道和集贸市场，保持主次干道、街道两侧、集贸市场文化广场整洁干净", .require⟩
theorem cases_d2161f2e7789_42 : Cases norm_d2161f2e7789_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　村民委员会及驻村单位应当在乡（镇）卫生院的指导下，根据国家有关标准建设防鼠防蝇设施，开展病媒生物孳生地治理。 -/
def norm_d2161f2e7789_44 : Norm := ⟨"村民委员会及驻村单位", "在乡（镇）卫生院的指导下，根据国家有关标准建设防鼠防蝇设施，开展病媒生物孳生地治理", .require⟩
theorem cases_d2161f2e7789_44 : Cases norm_d2161f2e7789_44 .aligned .opposed := obligation _ _

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
-/
/- 原文节选　第十二条　文物建筑保护范围内的村（居）民委员会应当制定文物建筑防火安全公约，发现紧急情况，及时报告并组织开展群众性自防自救工作。 -/
def norm_ba257292c685_12 : Norm := ⟨"文物建筑保护范围内的村（居）民委员会", "制定文物建筑防火安全公约，发现紧急情况，及时报告并组织开展群众性自防自救工作", .require⟩
theorem cases_ba257292c685_12 : Cases norm_ba257292c685_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　管理机构应当依法确定消防安全管理人，组织实施日常消防安全管理工作。 -/
def norm_ba257292c685_15 : Norm := ⟨"管理机构", "依法确定消防安全管理人，组织实施日常消防安全管理工作", .require⟩
theorem cases_ba257292c685_15 : Cases norm_ba257292c685_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　管理机构应当公告公示文物建筑的名称、管理机构，消防安全责任人、消防安全管理人的姓名、职务、联系电话和监督举报电话。 -/
def norm_ba257292c685_17 : Norm := ⟨"管理机构", "公告公示文物建筑的名称、管理机构，消防安全责任人、消防安全管理人的姓名、职务、联系电话和监督举报电话", .require⟩
theorem cases_ba257292c685_17 : Cases norm_ba257292c685_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　文物保护单位保护范围内的其他单位应当采取防火措施，开展隐患自查，消除火灾隐患。 -/
def norm_ba257292c685_18 : Norm := ⟨"文物保护单位保护范围内的其他单位", "采取防火措施，开展隐患自查，消除火灾隐患", .require⟩
theorem cases_ba257292c685_18 : Cases norm_ba257292c685_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　管理机构应当依法开展火灾风险评估，结合评估结果，进行科学防护。 -/
def norm_ba257292c685_20 : Norm := ⟨"管理机构", "依法开展火灾风险评估，结合评估结果，进行科学防护", .require⟩
theorem cases_ba257292c685_20 : Cases norm_ba257292c685_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　管理机构应当落实消防安全隐患排查治理制度，定期开展防火巡查。 -/
def norm_ba257292c685_37 : Norm := ⟨"管理机构", "落实消防安全隐患排查治理制度，定期开展防火巡查", .require⟩
theorem cases_ba257292c685_37 : Cases norm_ba257292c685_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　管理机构应当定期开展消防安全培训，建立消防安全宣传教育培训档案。 -/
def norm_ba257292c685_39 : Norm := ⟨"管理机构", "定期开展消防安全培训，建立消防安全宣传教育培训档案", .require⟩
theorem cases_ba257292c685_39 : Cases norm_ba257292c685_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　管理机构应当在宗教旅游活动场所的公共部位明显位置设置疏散示意图、警示标识等，提示本场所火灾危险性，告知灭火、逃生设施器材的放置部位和使用方法。 -/
def norm_ba257292c685_40 : Norm := ⟨"管理机构", "在宗教旅游活动场所的公共部位明显位置设置疏散示意图、警示标识等，提示本场所火灾危险性，告知灭火、逃生设施器材的放置部位和使用方法", .require⟩
theorem cases_ba257292c685_40 : Cases norm_ba257292c685_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　管理机构应当制定灭火和应急疏散预案，组织开展灭火和应急疏散演练，并对演练效果进行评估。 -/
def norm_ba257292c685_43 : Norm := ⟨"管理机构", "制定灭火和应急疏散预案，组织开展灭火和应急疏散演练，并对演练效果进行评估", .require⟩
theorem cases_ba257292c685_43 : Cases norm_ba257292c685_43 .aligned .opposed := obligation _ _

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
-/
/- 原文节选　第九条　市人民政府应当按照国家规定的公共体育设施用地定额指标，建设符合国家标准的综合体育场、大中型全民健身活动中心、综合体育馆、游泳馆等体育设施。 -/
def norm_b331c9de7f92_9 : Norm := ⟨"市人民政府", "按照国家规定的公共体育设施用地定额指标，建设符合国家标准的综合体育场、大中型全民健身活动中心、综合体育馆、游泳馆等体育设施", .require⟩
theorem cases_b331c9de7f92_9 : Cases norm_b331c9de7f92_9 .aligned .opposed := obligation _ _

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
-/
/- 原文节选　第九条　村民委员会应当将农村自建房屋质量管理纳入村规民约，协助建房人按照有关规定办理农村房屋建设有关手续，协助乡（镇)人民政府做好农村自建房屋审批登记、巡查检查、服务保障等工作。 -/
def norm_78ea5423b7fe_9 : Norm := ⟨"村民委员会", "将农村自建房屋质量管理纳入村规民约，协助建房人按照有关规定办理农村房屋建设有关手续，协助乡（镇)人民政府做好农村自建房屋审批登记、巡查检查、服务保障等工作", .require⟩
theorem cases_78ea5423b7fe_9 : Cases norm_78ea5423b7fe_9 .aligned .opposed := obligation _ _

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
-/
/- 原文节选　第四条　国家湿地公园管理机构应当具体负责国家湿地公园的保护管理工作，制定并实施国家湿地公园总体规划和管理计划，完善保护管理制度。 -/
def norm_0cf21354c052_4 : Norm := ⟨"国家湿地公园管理机构", "具体负责国家湿地公园的保护管理工作，制定并实施国家湿地公园总体规划和管理计划，完善保护管理制度", .require⟩
theorem cases_0cf21354c052_4 : Cases norm_0cf21354c052_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　国家湿地公园管理机构应当组织开展湿地资源调查，对湿地资源进行动态监测和评估，建立资源档案，根据监测情况采取相应的保护管理措施，并向社会公布相关情况。 -/
def norm_0cf21354c052_8 : Norm := ⟨"国家湿地公园管理机构", "组织开展湿地资源调查，对湿地资源进行动态监测和评估，建立资源档案，根据监测情况采取相应的保护管理措施，并向社会公布相关情况", .require⟩
theorem cases_0cf21354c052_8 : Cases norm_0cf21354c052_8 .aligned .opposed := obligation _ _

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在地方立法工作中的主导作用。 -/
def norm_832ca0ef4d41_9 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_832ca0ef4d41_9 : Cases norm_832ca0ef4d41_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当将地方立法所需经费列入市本级财政预算，并予以保障。 -/
def norm_832ca0ef4d41_10 : Norm := ⟨"市人民政府", "将地方立法所需经费列入市本级财政预算，并予以保障", .require⟩
theorem cases_832ca0ef4d41_10 : Cases norm_832ca0ef4d41_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　常务委员会应当在本届市人民代表大会换届后六个月内编制五年立法规划，在每年的第四季度编制下一年度立法计划，加强对立法工作的统筹安排。 -/
def norm_832ca0ef4d41_17 : Norm := ⟨"常务委员会", "在本届市人民代表大会换届后六个月内编制五年立法规划，在每年的第四季度编制下一年度立法计划，加强对立法工作的统筹安排", .require⟩
theorem cases_832ca0ef4d41_17 : Cases norm_832ca0ef4d41_17 .aligned .opposed := obligation _ _

/- 原文节选　第八十一条　常务委员会应当根据国家和省立法情况、本市经济社会发展需要以及全面深化改革要求，适时修改或者废止法规。 -/
def norm_832ca0ef4d41_81 : Norm := ⟨"常务委员会", "根据国家和省立法情况、本市经济社会发展需要以及全面深化改革要求，适时修改或者废止法规", .require⟩
theorem cases_832ca0ef4d41_81 : Cases norm_832ca0ef4d41_81 .aligned .opposed := obligation _ _

/- 原文节选　第八十四条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_832ca0ef4d41_84 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_832ca0ef4d41_84 : Cases norm_832ca0ef4d41_84 .aligned .opposed := obligation _ _

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
-/
/- 原文节选　第五条　市人民政府应当加强对建筑垃圾管理工作的领导，将建筑垃圾管理纳入国民经济和社会发展规划，建立建筑垃圾管理协调机制，研究处理建筑垃圾管理中的重大问题。 -/
def norm_c74753939a5b_5 : Norm := ⟨"市人民政府", "加强对建筑垃圾管理工作的领导，将建筑垃圾管理纳入国民经济和社会发展规划，建立建筑垃圾管理协调机制，研究处理建筑垃圾管理中的重大问题", .require⟩
theorem cases_c74753939a5b_5 : Cases norm_c74753939a5b_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　施工单位应当在施工前编制建筑垃圾处理方案，并在开工前报市人民政府城市管理主管部门备案。 -/
def norm_c74753939a5b_9 : Norm := ⟨"施工单位", "在施工前编制建筑垃圾处理方案，并在开工前报市人民政府城市管理主管部门备案", .require⟩
theorem cases_c74753939a5b_9 : Cases norm_c74753939a5b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　施工单位应当加强施工现场管理，明确建筑垃圾管理人员。 -/
def norm_c74753939a5b_11 : Norm := ⟨"施工单位", "加强施工现场管理，明确建筑垃圾管理人员", .require⟩
theorem cases_c74753939a5b_11 : Cases norm_c74753939a5b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得将生活垃圾以及危险废物混入建筑垃圾。 -/
def norm_c74753939a5b_14 : Norm := ⟨"任何单位和个人", "将生活垃圾以及危险废物混入建筑垃圾", .forbid⟩
theorem cases_c74753939a5b_14 : Cases norm_c74753939a5b_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　所在地行政审批主管部门应当向社会公布取得城市建筑垃圾承运核准的单位名录。 -/
def norm_c74753939a5b_18 : Norm := ⟨"所在地行政审批主管部门", "向社会公布取得城市建筑垃圾承运核准的单位名录", .require⟩
theorem cases_c74753939a5b_18 : Cases norm_c74753939a5b_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府城市管理主管部门应当会同交通运输、公安、生态环境等部门建立建筑垃圾管理服务信息平台及相关管理制度。 -/
def norm_c74753939a5b_19 : Norm := ⟨"市人民政府城市管理主管部门", "会同交通运输、公安、生态环境等部门建立建筑垃圾管理服务信息平台及相关管理制度", .require⟩
theorem cases_c74753939a5b_19 : Cases norm_c74753939a5b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府城市管理主管部门应当会同相关部门建立健全建筑垃圾运输单位信用评价制度，将受处罚情况、安全事故信息等纳入信用评价范围。 -/
def norm_c74753939a5b_24 : Norm := ⟨"市人民政府城市管理主管部门", "会同相关部门建立健全建筑垃圾运输单位信用评价制度，将受处罚情况、安全事故信息等纳入信用评价范围", .require⟩
theorem cases_c74753939a5b_24 : Cases norm_c74753939a5b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府城市管理主管部门应当根据本市建筑垃圾消纳场所及资源化利用设施建设规划，组织建设消纳场所及资源化利用设施。 -/
def norm_c74753939a5b_25 : Norm := ⟨"市人民政府城市管理主管部门", "根据本市建筑垃圾消纳场所及资源化利用设施建设规划，组织建设消纳场所及资源化利用设施", .require⟩
theorem cases_c74753939a5b_25 : Cases norm_c74753939a5b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当优先安排建筑垃圾资源化利用项目建设用地，并在产业政策等方面给予扶持。 -/
def norm_c74753939a5b_26 : Norm := ⟨"市人民政府", "优先安排建筑垃圾资源化利用项目建设用地，并在产业政策等方面给予扶持", .require⟩
theorem cases_c74753939a5b_26 : Cases norm_c74753939a5b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当引导社会资本参与建筑垃圾资源化利用特许经营，支持建筑垃圾再生产品的研发机构和生产企业，鼓励建设单位、施工单位优先使用建筑垃圾再生产品。 -/
def norm_c74753939a5b_27 : Norm := ⟨"市人民政府", "引导社会资本参与建筑垃圾资源化利用特许经营，支持建筑垃圾再生产品的研发机构和生产企业，鼓励建设单位、施工单位优先使用建筑垃圾再生产品", .require⟩
theorem cases_c74753939a5b_27 : Cases norm_c74753939a5b_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自设立弃置场受纳建筑垃圾。 -/
def norm_c74753939a5b_31 : Norm := ⟨"任何单位和个人", "擅自设立弃置场受纳建筑垃圾", .forbid⟩
theorem cases_c74753939a5b_31 : Cases norm_c74753939a5b_31 .opposed .aligned := prohibition _ _

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
-/
/- 原文节选　第九条　市人民政府环境卫生主管部门应当根据经济社会发展水平和城市生活垃圾处理需要，编制城市生活垃圾分类目录、分类指引和分类收集容器设置规范，报市人民政府批准后向社会公布。 -/
def norm_fd6de7a768f1_9 : Norm := ⟨"市人民政府环境卫生主管部门", "根据经济社会发展水平和城市生活垃圾处理需要，编制城市生活垃圾分类目录、分类指引和分类收集容器设置规范，报市人民政府批准后向社会公布", .require⟩
theorem cases_fd6de7a768f1_9 : Cases norm_fd6de7a768f1_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　村（居）民委员会应当将城市生活垃圾分类行为规范纳入村（居）民公约。 -/
def norm_fd6de7a768f1_21 : Norm := ⟨"村（居）民委员会", "将城市生活垃圾分类行为规范纳入村（居）民公约", .require⟩
theorem cases_fd6de7a768f1_21 : Cases norm_fd6de7a768f1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府环境卫生主管部门应当建立城市生活垃圾分类监管平台，与住房和城乡建设、生态环境、商务等相关主管部门实现信息共享互通。 -/
def norm_fd6de7a768f1_25 : Norm := ⟨"市人民政府环境卫生主管部门", "建立城市生活垃圾分类监管平台，与住房和城乡建设、生态环境、商务等相关主管部门实现信息共享互通", .require⟩
theorem cases_fd6de7a768f1_25 : Cases norm_fd6de7a768f1_25 .aligned .opposed := obligation _ _

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
-/
/- 原文节选　第七条　企业事业单位和其他生产经营者应当履行防治大气污染的法定义务，执行大气污染物排放和控制标准，采取有效措施，防治和减少大气污染，并对造成的损害依法承担责任。 -/
def norm_d442be7e0010_7 : Norm := ⟨"企业事业单位和其他生产经营者", "履行防治大气污染的法定义务，执行大气污染物排放和控制标准，采取有效措施，防治和减少大气污染，并对造成的损害依法承担责任", .require⟩
theorem cases_d442be7e0010_7 : Cases norm_d442be7e0010_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　负有扬尘污染防治监督管理职责的部门应当根据各自监管职责分别制定建设工程、物料堆场、裸露地面、城市道路、公路等扬尘污染防治操作细则。 -/
def norm_d442be7e0010_43 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "根据各自监管职责分别制定建设工程、物料堆场、裸露地面、城市道路、公路等扬尘污染防治操作细则", .require⟩
theorem cases_d442be7e0010_43 : Cases norm_d442be7e0010_43 .aligned .opposed := obligation _ _

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
-/
/- 原文节选　第九条　市人民政府水行政主管部门应当根据省人民政府公布的泉域保护范围及其重点保护区范围，组织勘查定界，设立保护标志、提示标识，并建立档案。 -/
def norm_d0f08edf5771_9 : Norm := ⟨"市人民政府水行政主管部门", "根据省人民政府公布的泉域保护范围及其重点保护区范围，组织勘查定界，设立保护标志、提示标识，并建立档案", .require⟩
theorem cases_d0f08edf5771_9 : Cases norm_d0f08edf5771_9 .aligned .opposed := obligation _ _

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
-/
/- 原文节选　第十六条　施工单位不得将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位运输。 -/
def norm_d3f127b8f70e_16 : Norm := ⟨"施工单位", "将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位运输", .forbid⟩
theorem cases_d3f127b8f70e_16 : Cases norm_d3f127b8f70e_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　施工单位应当根据工程所在地人民政府大气污染应急预案要求，响应应急预案，采取应急措施。 -/
def norm_d3f127b8f70e_17 : Norm := ⟨"施工单位", "根据工程所在地人民政府大气污染应急预案要求，响应应急预案，采取应急措施", .require⟩
theorem cases_d3f127b8f70e_17 : Cases norm_d3f127b8f70e_17 .aligned .opposed := obligation _ _

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
-/
/- 原文节选　第九条　公民应当牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结，积极参与爱国主义教育实践活动。 -/
def norm_f2d790909ac1_9 : Norm := ⟨"公民", "牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结，积极参与爱国主义教育实践活动", .require⟩
theorem cases_f2d790909ac1_9 : Cases norm_f2d790909ac1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当自觉遵守《临汾市民文明公约》，自觉维护社会公德、职业道德、家庭美德，提升个人品德，积极参与文明行为工作。 -/
def norm_f2d790909ac1_10 : Norm := ⟨"公民", "自觉遵守《临汾市民文明公约》，自觉维护社会公德、职业道德、家庭美德，提升个人品德，积极参与文明行为工作", .require⟩
theorem cases_f2d790909ac1_10 : Cases norm_f2d790909ac1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当文明旅游，尊重旅游区当地风俗习惯、文化传统和宗教信仰，爱护景区文物古迹、建筑设施和自然生态环境。 -/
def norm_f2d790909ac1_16 : Norm := ⟨"公民", "文明旅游，尊重旅游区当地风俗习惯、文化传统和宗教信仰，爱护景区文物古迹、建筑设施和自然生态环境", .require⟩
theorem cases_f2d790909ac1_16 : Cases norm_f2d790909ac1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公民应当文明上网，传播先进文化，不编造、散布、浏览虚假、低俗、淫秽、迷信、暴力信息，抵制不健康的网络产品，自觉维护网络安全和网络秩序。 -/
def norm_f2d790909ac1_17 : Norm := ⟨"公民", "文明上网，传播先进文化，不编造、散布、浏览虚假、低俗、淫秽、迷信、暴力信息，抵制不健康的网络产品，自觉维护网络安全和网络秩序", .require⟩
theorem cases_f2d790909ac1_17 : Cases norm_f2d790909ac1_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公民应当移风易俗，节俭办理节庆、婚丧事宜，自觉抵制愚昧迷信及其他低俗活动。 -/
def norm_f2d790909ac1_21 : Norm := ⟨"公民", "移风易俗，节俭办理节庆、婚丧事宜，自觉抵制愚昧迷信及其他低俗活动", .require⟩
theorem cases_f2d790909ac1_21 : Cases norm_f2d790909ac1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公民应当合法诚信经营，明码标价，不欺骗、误导消费者，不做虚假广告，不制作、销售假冒伪劣产品。 -/
def norm_f2d790909ac1_22 : Norm := ⟨"公民", "合法诚信经营，明码标价，不欺骗、误导消费者，不做虚假广告，不制作、销售假冒伪劣产品", .require⟩
theorem cases_f2d790909ac1_22 : Cases norm_f2d790909ac1_22 .aligned .opposed := obligation _ _

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
-/
/- 原文节选　第七条　市人民政府应当依据国家和省规划纲要，建立以国土空间规划为基础，以专项规划为支撑的晋西太德塬规划体系，发挥规划对晋西太德塬生态保护的引领、指导和约束作用。 -/
def norm_0653bb47e2a6_7 : Norm := ⟨"市人民政府", "依据国家和省规划纲要，建立以国土空间规划为基础，以专项规划为支撑的晋西太德塬规划体系，发挥规划对晋西太德塬生态保护的引领、指导和约束作用", .require⟩
theorem cases_0653bb47e2a6_7 : Cases norm_0653bb47e2a6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　区域内县级人民政府应当因地制宜组织开展淤地坝建设，加快病险淤地坝除险加固和老旧淤地坝提升改造，建设安全监测和预警设施，将淤地坝工程防汛纳入地方防汛责任体系。 -/
def norm_0653bb47e2a6_17 : Norm := ⟨"区域内县级人民政府", "因地制宜组织开展淤地坝建设，加快病险淤地坝除险加固和老旧淤地坝提升改造，建设安全监测和预警设施，将淤地坝工程防汛纳入地方防汛责任体系", .require⟩
theorem cases_0653bb47e2a6_17 : Cases norm_0653bb47e2a6_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　区域内县级人民政府应当加强城乡污水集中处理设施的建设和运行维护，组织开展农村厕所改造和生活污水治理，在居住分散、干旱缺水的农村积极推进生活污水就近就地资源化利用。 -/
def norm_0653bb47e2a6_23 : Norm := ⟨"区域内县级人民政府", "加强城乡污水集中处理设施的建设和运行维护，组织开展农村厕所改造和生活污水治理，在居住分散、干旱缺水的农村积极推进生活污水就近就地资源化利用", .require⟩
theorem cases_0653bb47e2a6_23 : Cases norm_0653bb47e2a6_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　区域内县级人民政府应当加强固体废物处置设施的建设和运行维护，加强对固体废物倾倒、填埋、堆放、弃置、处理的管理。 -/
def norm_0653bb47e2a6_26 : Norm := ⟨"区域内县级人民政府", "加强固体废物处置设施的建设和运行维护，加强对固体废物倾倒、填埋、堆放、弃置、处理的管理", .require⟩
theorem cases_0653bb47e2a6_26 : Cases norm_0653bb47e2a6_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　区域内县级人民政府生态环境主管部门应当加强畜禽养殖污染的统一监督管理。 -/
def norm_0653bb47e2a6_28 : Norm := ⟨"区域内县级人民政府生态环境主管部门", "加强畜禽养殖污染的统一监督管理", .require⟩
theorem cases_0653bb47e2a6_28 : Cases norm_0653bb47e2a6_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　区域内县级人民政府应当根据取用水总量控制指标，推进县域水网建设，统一调度开发流域地表水、地下水和引黄水。 -/
def norm_0653bb47e2a6_30 : Norm := ⟨"区域内县级人民政府", "根据取用水总量控制指标，推进县域水网建设，统一调度开发流域地表水、地下水和引黄水", .require⟩
theorem cases_0653bb47e2a6_30 : Cases norm_0653bb47e2a6_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　区域内县级人民政府应当组织发展高效节水灌溉工程建设，推行管道输水、喷灌、微灌等高效节水灌溉方式和技术，选育推广低耗水、高耐旱农作物品种，推广有机旱作农业新技术，降低农业耗水量。 -/
def norm_0653bb47e2a6_32 : Norm := ⟨"区域内县级人民政府", "组织发展高效节水灌溉工程建设，推行管道输水、喷灌、微灌等高效节水灌溉方式和技术，选育推广低耗水、高耐旱农作物品种，推广有机旱作农业新技术，降低农业耗水量", .require⟩
theorem cases_0653bb47e2a6_32 : Cases norm_0653bb47e2a6_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　区域内县级人民政府应当发展节水型工业，推广应用节水技术装备，支持企业实施用水计量和节水技术改造，在工业园区开展企业间串联、分质、循环用水设施建设，推动企业节水增效。 -/
def norm_0653bb47e2a6_33 : Norm := ⟨"区域内县级人民政府", "发展节水型工业，推广应用节水技术装备，支持企业实施用水计量和节水技术改造，在工业园区开展企业间串联、分质、循环用水设施建设，推动企业节水增效", .require⟩
theorem cases_0653bb47e2a6_33 : Cases norm_0653bb47e2a6_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　区域内县级人民政府应当依法使用国家、省设立的晋西太德塬生态保护、资源能源节约集约利用、重大基础设施建设、产业转型升级和战略性新兴产业培育等专项生态保护基金。 -/
def norm_0653bb47e2a6_38 : Norm := ⟨"区域内县级人民政府", "依法使用国家、省设立的晋西太德塬生态保护、资源能源节约集约利用、重大基础设施建设、产业转型升级和战略性新兴产业培育等专项生态保护基金", .require⟩
theorem cases_0653bb47e2a6_38 : Cases norm_0653bb47e2a6_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　区域内县级人民政府应当建立健全晋西太德塬生态保护补偿机制，按照国家规定明确补偿范围，合理确定补偿标准。 -/
def norm_0653bb47e2a6_39 : Norm := ⟨"区域内县级人民政府", "建立健全晋西太德塬生态保护补偿机制，按照国家规定明确补偿范围，合理确定补偿标准", .require⟩
theorem cases_0653bb47e2a6_39 : Cases norm_0653bb47e2a6_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当建立健全突发生态事件应急联动工作机制，加强对突发生态事件的应急管理。 -/
def norm_0653bb47e2a6_41 : Norm := ⟨"市人民政府", "建立健全突发生态事件应急联动工作机制，加强对突发生态事件的应急管理", .require⟩
theorem cases_0653bb47e2a6_41 : Cases norm_0653bb47e2a6_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　区域内县级人民政府及其有关部门应当加强晋西太德塬生态保护监督管理能力建设，建立健全执法协调配合机制，依法查处破坏自然资源、污染环境、损害生态系统等违法行为。 -/
def norm_0653bb47e2a6_42 : Norm := ⟨"区域内县级人民政府及其有关部门", "加强晋西太德塬生态保护监督管理能力建设，建立健全执法协调配合机制，依法查处破坏自然资源、污染环境、损害生态系统等违法行为", .require⟩
theorem cases_0653bb47e2a6_42 : Cases norm_0653bb47e2a6_42 .aligned .opposed := obligation _ _

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
-/
/- 原文节选　第五条　市人民政府应当加强海绵城市建设管理，统筹海绵城市建设，建立健全海绵城市建设管理体制机制，协调解决海绵城市建设管理工作中的重大问题，将海绵城市建设管理工作纳入市政府对各县（市、区）人民政府和相关部门考核内容。 -/
def norm_8fd637efd0d6_5 : Norm := ⟨"市人民政府", "加强海绵城市建设管理，统筹海绵城市建设，建立健全海绵城市建设管理体制机制，协调解决海绵城市建设管理工作中的重大问题，将海绵城市建设管理工作纳入市政府对各县（市、区）人民政府和相关部门考核内容", .require⟩
theorem cases_8fd637efd0d6_5 : Cases norm_8fd637efd0d6_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　运营维护单位应当建立健全管理制度，加强日常巡查、维修和养护，保障设施正常运行，同时对海绵城市设施进行登记，对隐蔽建设、存在安全风险的海绵城市设施进行标识。 -/
def norm_8fd637efd0d6_18 : Norm := ⟨"运营维护单位", "建立健全管理制度，加强日常巡查、维修和养护，保障设施正常运行，同时对海绵城市设施进行登记，对隐蔽建设、存在安全风险的海绵城市设施进行标识", .require⟩
theorem cases_8fd637efd0d6_18 : Cases norm_8fd637efd0d6_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府城市管理主管部门应当建立海绵城市设施的运营检查和考核制度，监督运营维护主体对海绵城市设施进行日常维护。 -/
def norm_8fd637efd0d6_19 : Norm := ⟨"市人民政府城市管理主管部门", "建立海绵城市设施的运营检查和考核制度，监督运营维护主体对海绵城市设施进行日常维护", .require⟩
theorem cases_8fd637efd0d6_19 : Cases norm_8fd637efd0d6_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府城市管理主管部门应当建立健全海绵城市数据库和信息系统。 -/
def norm_8fd637efd0d6_20 : Norm := ⟨"市人民政府城市管理主管部门", "建立健全海绵城市数据库和信息系统", .require⟩
theorem cases_8fd637efd0d6_20 : Cases norm_8fd637efd0d6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府城市管理主管部门应当适时组织对海绵城市建设项目的运营、维护效果进行评估，加强监督和考核，并将监督考核结果向社会公布。 -/
def norm_8fd637efd0d6_21 : Norm := ⟨"市人民政府城市管理主管部门", "适时组织对海绵城市建设项目的运营、维护效果进行评估，加强监督和考核，并将监督考核结果向社会公布", .require⟩
theorem cases_8fd637efd0d6_21 : Cases norm_8fd637efd0d6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府住房和城乡建设部门应当组织建立海绵城市建设专家库，通过购买社会服务方式，开展海绵城市技术规则制定、相关技术研究指导、行业交流培训以及有关技术评审、论证等工作。 -/
def norm_8fd637efd0d6_24 : Norm := ⟨"市人民政府住房和城乡建设部门", "组织建立海绵城市建设专家库，通过购买社会服务方式，开展海绵城市技术规则制定、相关技术研究指导、行业交流培训以及有关技术评审、论证等工作", .require⟩
theorem cases_8fd637efd0d6_24 : Cases norm_8fd637efd0d6_24 .aligned .opposed := obligation _ _

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
-/
/- 原文节选　第八条　生态环境主管部门和其他负有燃煤污染防治监督管理职责的部门应当建立燃煤污染防治举报制度，公布举报电话、电子邮箱等，畅通举报渠道，对实名举报的，应及时反馈处理结果。 -/
def norm_80641606b31d_8 : Norm := ⟨"生态环境主管部门和其他负有燃煤污染防治监督管理职责的部门", "建立燃煤污染防治举报制度，公布举报电话、电子邮箱等，畅通举报渠道，对实名举报的，应及时反馈处理结果", .require⟩
theorem cases_80641606b31d_8 : Cases norm_80641606b31d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当建立高耗能、高污染行业过剩产能退出机制。 -/
def norm_80641606b31d_12 : Norm := ⟨"市人民政府", "建立高耗能、高污染行业过剩产能退出机制", .require⟩
theorem cases_80641606b31d_12 : Cases norm_80641606b31d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当按照省能源主管部门确定的燃煤总量控制目标，组织市发展改革、工业和信息化、能源、生态环境等主管部门制定燃煤削减和总量控制计划并组织实施。 -/
def norm_80641606b31d_13 : Norm := ⟨"市人民政府", "按照省能源主管部门确定的燃煤总量控制目标，组织市发展改革、工业和信息化、能源、生态环境等主管部门制定燃煤削减和总量控制计划并组织实施", .require⟩
theorem cases_80641606b31d_13 : Cases norm_80641606b31d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　燃煤电厂和其他燃煤单位应当采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置并保持正常使用，或者采取技术改造等其他控制大气污染物排放的措施。 -/
def norm_80641606b31d_16 : Norm := ⟨"燃煤电厂和其他燃煤单位", "采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置并保持正常使用，或者采取技术改造等其他控制大气污染物排放的措施", .require⟩
theorem cases_80641606b31d_16 : Cases norm_80641606b31d_16 .aligned .opposed := obligation _ _

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
-/
/- 原文节选　第六条　电动自行车相关行业协会应当建立健全行业规范，加强行业自律，引导、监督、协调会员单位依法从事生产、销售、维修、租赁、回收等经营活动，促进行业健康发展。 -/
def norm_b2dfcd624314_6 : Norm := ⟨"电动自行车相关行业协会", "建立健全行业规范，加强行业自律，引导、监督、协调会员单位依法从事生产、销售、维修、租赁、回收等经营活动，促进行业健康发展", .require⟩
theorem cases_b2dfcd624314_6 : Cases norm_b2dfcd624314_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公安机关交通管理部门应当对登记的电动自行车实行网络监管，建立数据库。 -/
def norm_b2dfcd624314_22 : Norm := ⟨"公安机关交通管理部门", "对登记的电动自行车实行网络监管，建立数据库", .require⟩
theorem cases_b2dfcd624314_22 : Cases norm_b2dfcd624314_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当规范互联网租赁电动自行车发展，结合本市实际，制定具体管理办法。 -/
def norm_b2dfcd624314_35 : Norm := ⟨"市人民政府", "规范互联网租赁电动自行车发展，结合本市实际，制定具体管理办法", .require⟩
theorem cases_b2dfcd624314_35 : Cases norm_b2dfcd624314_35 .aligned .opposed := obligation _ _

end LocalLaw.Duty

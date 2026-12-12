import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
-/
/- 原文节选　第八条　市容环境卫生主管部门应当建立投诉举报制度，公布投诉举报方式。 -/
def norm_8af785fc3947_8 : Norm := ⟨"市容环境卫生主管部门", "建立投诉举报制度，公布投诉举报方式", .require⟩
theorem cases_8af785fc3947_8 : Cases norm_8af785fc3947_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　建设主管部门应当会同市容环境卫生主管部门制定本辖区内海绵城市设施的专门保护措施。 -/
def norm_8af785fc3947_24 : Norm := ⟨"建设主管部门", "会同市容环境卫生主管部门制定本辖区内海绵城市设施的专门保护措施", .require⟩
theorem cases_8af785fc3947_24 : Cases norm_8af785fc3947_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市容环境卫生主管部门应当按照环境卫生设施专项规划和国家标准，建设、维护和管理公共厕所、垃圾中转站、垃圾处置场所、垃圾消纳场所等环境卫生设施。 -/
def norm_8af785fc3947_25 : Norm := ⟨"市容环境卫生主管部门", "按照环境卫生设施专项规划和国家标准，建设、维护和管理公共厕所、垃圾中转站、垃圾处置场所、垃圾消纳场所等环境卫生设施", .require⟩
theorem cases_8af785fc3947_25 : Cases norm_8af785fc3947_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市水域管理单位应当保持城市水域及其设施与周围人文景观相协调，并保持水面清洁，及时清除水面垃圾和富营养化植物。 -/
def norm_8af785fc3947_29 : Norm := ⟨"城市水域管理单位", "保持城市水域及其设施与周围人文景观相协调，并保持水面清洁，及时清除水面垃圾和富营养化植物", .require⟩
theorem cases_8af785fc3947_29 : Cases norm_8af785fc3947_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市容环境卫生主管部门应当会同有关部门制定生活垃圾分类标准并向社会公布。 -/
def norm_8af785fc3947_30 : Norm := ⟨"市容环境卫生主管部门", "会同有关部门制定生活垃圾分类标准并向社会公布", .require⟩
theorem cases_8af785fc3947_30 : Cases norm_8af785fc3947_30 .aligned .opposed := obligation _ _

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
-/
/- 原文节选　第四条　市人民政府应当会同株洲市人民政府建立区域大气污染协同防治联席会议机制，根据大气污染形势召开联席会议，协调解决区域大气污染协同防治重点问题，研究区域大气污染协同防治重大事项。 -/
def norm_a1b2cdf143f9_4 : Norm := ⟨"市人民政府", "会同株洲市人民政府建立区域大气污染协同防治联席会议机制，根据大气污染形势召开联席会议，协调解决区域大气污染协同防治重点问题，研究区域大气污染协同防治重大事项", .require⟩
theorem cases_a1b2cdf143f9_4 : Cases norm_a1b2cdf143f9_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当会同株洲市人民政府推动工业、能源、建筑、交通等重点领域绿色低碳转型。 -/
def norm_a1b2cdf143f9_7 : Norm := ⟨"市人民政府", "会同株洲市人民政府推动工业、能源、建筑、交通等重点领域绿色低碳转型", .require⟩
theorem cases_a1b2cdf143f9_7 : Cases norm_a1b2cdf143f9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当会同株洲市人民政府开展秸秆综合利用合作，鼓励和支持采用先进适用技术，完善秸秆综合利用方式，提高秸秆综合利用水平。 -/
def norm_a1b2cdf143f9_10 : Norm := ⟨"市人民政府", "会同株洲市人民政府开展秸秆综合利用合作，鼓励和支持采用先进适用技术，完善秸秆综合利用方式，提高秸秆综合利用水平", .require⟩
theorem cases_a1b2cdf143f9_10 : Cases norm_a1b2cdf143f9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当会同株洲市人民政府建立重污染天气预警联动应急响应机制，开展重污染天气形势联合研判，及时通报区域重污染预警信息，根据预警等级启动应急预案，并采取相应的应急响应措施。 -/
def norm_a1b2cdf143f9_12 : Norm := ⟨"市人民政府", "会同株洲市人民政府建立重污染天气预警联动应急响应机制，开展重污染天气形势联合研判，及时通报区域重污染预警信息，根据预警等级启动应急预案，并采取相应的应急响应措施", .require⟩
theorem cases_a1b2cdf143f9_12 : Cases norm_a1b2cdf143f9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当会同株洲市人民政府加强大气污染防治科研合作，开展区域大气污染成因、溯源、防治技术以及管控策略等环境问题的联合科研，提升大气污染防治科技支撑能力。 -/
def norm_a1b2cdf143f9_14 : Norm := ⟨"市人民政府", "会同株洲市人民政府加强大气污染防治科研合作，开展区域大气污染成因、溯源、防治技术以及管控策略等环境问题的联合科研，提升大气污染防治科技支撑能力", .require⟩
theorem cases_a1b2cdf143f9_14 : Cases norm_a1b2cdf143f9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民代表大会常务委员会应当会同株洲市人民代表大会常务委员会建立协同监督机制，采取执法检查、视察、专题调研等方式，加强对贯彻实施大气污染防治法律法规情况的监督。 -/
def norm_a1b2cdf143f9_16 : Norm := ⟨"市人民代表大会常务委员会", "会同株洲市人民代表大会常务委员会建立协同监督机制，采取执法检查、视察、专题调研等方式，加强对贯彻实施大气污染防治法律法规情况的监督", .require⟩
theorem cases_a1b2cdf143f9_16 : Cases norm_a1b2cdf143f9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当会同株洲市人民政府推动与其他相邻市建立大气污染联合防治协调机制，开展区域合作，共同推进大气污染联防联控。 -/
def norm_a1b2cdf143f9_17 : Norm := ⟨"市人民政府", "会同株洲市人民政府推动与其他相邻市建立大气污染联合防治协调机制，开展区域合作，共同推进大气污染联防联控", .require⟩
theorem cases_a1b2cdf143f9_17 : Cases norm_a1b2cdf143f9_17 .aligned .opposed := obligation _ _

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
-/
/- 原文节选　第四条　市人民政府应当加强饮用水水源保护，将饮用水水源保护工作纳入国民经济和社会发展规划，建立联席会议制度，统筹安排所需经费。 -/
def norm_14375d131758_4 : Norm := ⟨"市人民政府", "加强饮用水水源保护，将饮用水水源保护工作纳入国民经济和社会发展规划，建立联席会议制度，统筹安排所需经费", .require⟩
theorem cases_14375d131758_4 : Cases norm_14375d131758_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当制定饮用水水源保护生态补偿具体办法，设立饮用水水源保护生态补偿专项资金，用于水源地的水源保护、产业发展和民生保障。 -/
def norm_14375d131758_7 : Norm := ⟨"市人民政府", "制定饮用水水源保护生态补偿具体办法，设立饮用水水源保护生态补偿专项资金，用于水源地的水源保护、产业发展和民生保障", .require⟩
theorem cases_14375d131758_7 : Cases norm_14375d131758_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及有关部门应当加强饮用水水源保护的宣传教育，提高公众参与饮用水水源的保护意识。 -/
def norm_14375d131758_9 : Norm := ⟨"各级人民政府及有关部门", "加强饮用水水源保护的宣传教育，提高公众参与饮用水水源的保护意识", .require⟩
theorem cases_14375d131758_9 : Cases norm_14375d131758_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当在饮用水水源一级保护区、二级保护区和准保护区的边界设立明确的地理界标和明显的警示标志，并在一级保护区陆域边界设置隔离防护设施。 -/
def norm_14375d131758_11 : Norm := ⟨"市人民政府", "在饮用水水源一级保护区、二级保护区和准保护区的边界设立明确的地理界标和明显的警示标志，并在一级保护区陆域边界设置隔离防护设施", .require⟩
theorem cases_14375d131758_11 : Cases norm_14375d131758_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当建立饮用水水源地断面水质监测预警预报系统，制定断面水质考核标准。 -/
def norm_14375d131758_23 : Norm := ⟨"市人民政府", "建立饮用水水源地断面水质监测预警预报系统，制定断面水质考核标准", .require⟩
theorem cases_14375d131758_23 : Cases norm_14375d131758_23 .aligned .opposed := obligation _ _

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
-/
/- 原文节选　第七条　单位和个人应当积极参与文明行为促进活动。 -/
def norm_2555d66fe92e_7 : Norm := ⟨"单位和个人", "积极参与文明行为促进活动", .require⟩
theorem cases_2555d66fe92e_7 : Cases norm_2555d66fe92e_7 .aligned .opposed := obligation _ _

/- 《萍乡市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150
-/
/- 原文节选　第四条　各级人民政府以及相关部门应当开展烟花爆竹燃放管理的宣传活动。 -/
def norm_ffe1cc57d4f3_4 : Norm := ⟨"各级人民政府以及相关部门", "开展烟花爆竹燃放管理的宣传活动", .require⟩
theorem cases_ffe1cc57d4f3_4 : Cases norm_ffe1cc57d4f3_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　学校应当对学生进行依法、文明、安全燃放烟花爆竹的教育。 -/
def norm_ffe1cc57d4f3_5 : Norm := ⟨"学校", "对学生进行依法、文明、安全燃放烟花爆竹的教育", .require⟩
theorem cases_ffe1cc57d4f3_5 : Cases norm_ffe1cc57d4f3_5 .aligned .opposed := obligation _ _

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
-/
/- 原文节选　第二十条　任何单位和个人不得利用气瓶倒灌方式充装瓶装液化石油气。 -/
def norm_481862debaf4_20 : Norm := ⟨"任何单位和个人", "利用气瓶倒灌方式充装瓶装液化石油气", .forbid⟩
theorem cases_481862debaf4_20 : Cases norm_481862debaf4_20 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　燃气经营者应当建立燃气设施定期巡查制度。 -/
def norm_481862debaf4_37 : Norm := ⟨"燃气经营者", "建立燃气设施定期巡查制度", .require⟩
theorem cases_481862debaf4_37 : Cases norm_481862debaf4_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　燃气主管部门应当会同有关部门制定燃气安全事故应急预案，报本级人民政府批准。 -/
def norm_481862debaf4_38 : Norm := ⟨"燃气主管部门", "会同有关部门制定燃气安全事故应急预案，报本级人民政府批准", .require⟩
theorem cases_481862debaf4_38 : Cases norm_481862debaf4_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　燃气主管部门和其他有关部门应当建立燃气安全网络监控平台系统，运用信息化技术对燃气经营者的经营活动和燃气设施、设备、器材的安全性进行监督管理。 -/
def norm_481862debaf4_39 : Norm := ⟨"燃气主管部门和其他有关部门", "建立燃气安全网络监控平台系统，运用信息化技术对燃气经营者的经营活动和燃气设施、设备、器材的安全性进行监督管理", .require⟩
theorem cases_481862debaf4_39 : Cases norm_481862debaf4_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　燃气经营者应当制定年度入户安全检查计划，并报燃气主管部门。 -/
def norm_481862debaf4_40 : Norm := ⟨"燃气经营者", "制定年度入户安全检查计划，并报燃气主管部门", .require⟩
theorem cases_481862debaf4_40 : Cases norm_481862debaf4_40 .aligned .opposed := obligation _ _

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
-/
/- 原文节选　第四条　各级人民政府应当加强对爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划，统筹安排所需经费。 -/
def norm_76e8e76704ba_4 : Norm := ⟨"各级人民政府", "加强对爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划，统筹安排所需经费", .require⟩
theorem cases_76e8e76704ba_4 : Cases norm_76e8e76704ba_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府及相关部门应当加强生活垃圾的收集、运输、处理设施建设，做到数量充足、布局合理、管理规范，逐步实现生活垃圾处理减量化、资源化、无害化。 -/
def norm_76e8e76704ba_10 : Norm := ⟨"各级人民政府及相关部门", "加强生活垃圾的收集、运输、处理设施建设，做到数量充足、布局合理、管理规范，逐步实现生活垃圾处理减量化、资源化、无害化", .require⟩
theorem cases_76e8e76704ba_10 : Cases norm_76e8e76704ba_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当加强吸烟危害健康的宣传教育，推进无烟机关、无烟家庭、无烟医院、无烟学校等无烟环境建设。 -/
def norm_76e8e76704ba_13 : Norm := ⟨"各级人民政府", "加强吸烟危害健康的宣传教育，推进无烟机关、无烟家庭、无烟医院、无烟学校等无烟环境建设", .require⟩
theorem cases_76e8e76704ba_13 : Cases norm_76e8e76704ba_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当根据蚊、蝇、蟑螂、鼠等病媒生物的孳生规律，采取综合防治措施，组织开展病媒生物预防控制工作。 -/
def norm_76e8e76704ba_14 : Norm := ⟨"各级人民政府", "根据蚊、蝇、蟑螂、鼠等病媒生物的孳生规律，采取综合防治措施，组织开展病媒生物预防控制工作", .require⟩
theorem cases_76e8e76704ba_14 : Cases norm_76e8e76704ba_14 .aligned .opposed := obligation _ _

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
-/
/- 原文节选　第三条　县级以上人民政府应当加强对本行政区域内电动车管理工作的领导，建立工作协调机制，督促有关管理部门依法履行监督管理职责，所需经费纳入本级财政预算。 -/
def norm_4128eb28702e_3 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内电动车管理工作的领导，建立工作协调机制，督促有关管理部门依法履行监督管理职责，所需经费纳入本级财政预算", .require⟩
theorem cases_4128eb28702e_3 : Cases norm_4128eb28702e_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公安机关交通管理部门应当将电动自行车登记的条件、程序、申请表、示范文本和需要提交的材料等向社会公布，合理设置办理点，简化办理手续，为公众查询、办理登记提供便利。 -/
def norm_4128eb28702e_9 : Norm := ⟨"公安机关交通管理部门", "将电动自行车登记的条件、程序、申请表、示范文本和需要提交的材料等向社会公布，合理设置办理点，简化办理手续，为公众查询、办理登记提供便利", .require⟩
theorem cases_4128eb28702e_9 : Cases norm_4128eb28702e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府及其相关管理部门应当采取措施，引导电动车所有人投保第三者责任险、驾驶人人身意外伤害险等险种。 -/
def norm_4128eb28702e_11 : Norm := ⟨"县级以上人民政府及其相关管理部门", "采取措施，引导电动车所有人投保第三者责任险、驾驶人人身意外伤害险等险种", .require⟩
theorem cases_4128eb28702e_11 : Cases norm_4128eb28702e_11 .aligned .opposed := obligation _ _

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
-/
/- 原文节选　第五十四条　市人民代表大会常务委员会应当在地方性法规公布后及时将常务委员会发布的公告、法规正式文本及说明报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。 -/
def norm_918c4982f5e0_54 : Norm := ⟨"市人民代表大会常务委员会", "在地方性法规公布后及时将常务委员会发布的公告、法规正式文本及说明报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案", .require⟩
theorem cases_918c4982f5e0_54 : Cases norm_918c4982f5e0_54 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　市人民代表大会常务委员会应当加强立法智库建设，通过聘请立法咨询专家、设立地方立法研究基地等方式，发挥专家在立法论证评估、立法理论研究等方面的作用，推动形成地方立法工作合力。 -/
def norm_918c4982f5e0_65 : Norm := ⟨"市人民代表大会常务委员会", "加强立法智库建设，通过聘请立法咨询专家、设立地方立法研究基地等方式，发挥专家在立法论证评估、立法理论研究等方面的作用，推动形成地方立法工作合力", .require⟩
theorem cases_918c4982f5e0_65 : Cases norm_918c4982f5e0_65 .aligned .opposed := obligation _ _

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
-/
/- 原文节选　第十一条　市人民政府应当会同株洲市人民政府制定萍水河—渌水流域突发水生态环境事件联合应急预案，适时开展联合应急演练。 -/
def norm_b17670554fed_11 : Norm := ⟨"市人民政府", "会同株洲市人民政府制定萍水河—渌水流域突发水生态环境事件联合应急预案，适时开展联合应急演练", .require⟩
theorem cases_b17670554fed_11 : Cases norm_b17670554fed_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当会同株洲市人民政府探索建立县级人民政府之间的生态保护补偿制度。 -/
def norm_b17670554fed_12 : Norm := ⟨"市人民政府", "会同株洲市人民政府探索建立县级人民政府之间的生态保护补偿制度", .require⟩
theorem cases_b17670554fed_12 : Cases norm_b17670554fed_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当会同株洲市人民政府建立问责机制。 -/
def norm_b17670554fed_14 : Norm := ⟨"市人民政府", "会同株洲市人民政府建立问责机制", .require⟩
theorem cases_b17670554fed_14 : Cases norm_b17670554fed_14 .aligned .opposed := obligation _ _

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
-/
/- 原文节选　第七条　气象主管机构应当加强雷电监测、预报预警业务系统建设，提高雷电监测、预报预警的准确率、时效性。 -/
def norm_b44bc086ec0b_7 : Norm := ⟨"气象主管机构", "加强雷电监测、预报预警业务系统建设，提高雷电监测、预报预警的准确率、时效性", .require⟩
theorem cases_b44bc086ec0b_7 : Cases norm_b44bc086ec0b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各相关部门应当按照谁审批、谁负责、谁监管的原则，履行建设工程雷电灾害防御监管职责。 -/
def norm_b44bc086ec0b_14 : Norm := ⟨"各相关部门", "按照谁审批、谁负责、谁监管的原则，履行建设工程雷电灾害防御监管职责", .require⟩
theorem cases_b44bc086ec0b_14 : Cases norm_b44bc086ec0b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　气象主管机构应当加强雷电防护装置检测单位信用管理，将雷电防护装置检测单位的检测活动和监督管理等信息纳入信用档案，并依法通过信用信息平台及时向社会公布。 -/
def norm_b44bc086ec0b_19 : Norm := ⟨"气象主管机构", "加强雷电防护装置检测单位信用管理，将雷电防护装置检测单位的检测活动和监督管理等信息纳入信用档案，并依法通过信用信息平台及时向社会公布", .require⟩
theorem cases_b44bc086ec0b_19 : Cases norm_b44bc086ec0b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县（区）气象主管机构应当会同乡（镇）人民政府制定农村雷电防护设施建设规划，报县级人民政府批准后组织实施。 -/
def norm_b44bc086ec0b_21 : Norm := ⟨"县（区）气象主管机构", "会同乡（镇）人民政府制定农村雷电防护设施建设规划，报县级人民政府批准后组织实施", .require⟩
theorem cases_b44bc086ec0b_21 : Cases norm_b44bc086ec0b_21 .aligned .opposed := obligation _ _

end LocalLaw.Duty

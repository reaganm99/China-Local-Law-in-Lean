import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
-/
/- 原文节选　第十三条　县（区）人民政府应当建立文物古迹、历史建筑、传统建筑、古路桥涵、古井古塘、古树名木、非物质文化遗产保护传承相关场所等保护对象清单，实行挂牌保护。 -/
def norm_dae0d98ef92d_13 : Norm := ⟨"县（区）人民政府", "建立文物古迹、历史建筑、传统建筑、古路桥涵、古井古塘、古树名木、非物质文化遗产保护传承相关场所等保护对象清单，实行挂牌保护", .require⟩
theorem cases_dae0d98ef92d_13 : Cases norm_dae0d98ef92d_13 .aligned .opposed := obligation _ _

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
-/
/- 原文节选　第十八条　公园管理机构不得将管理用房改作经营性用房或者出租、出借给他人使用。 -/
def norm_5c0c15245c16_18 : Norm := ⟨"公园管理机构", "将管理用房改作经营性用房或者出租、出借给他人使用", .forbid⟩
theorem cases_5c0c15245c16_18 : Cases norm_5c0c15245c16_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　公园管理机构应当公布服务监督电话，受理群众举报，满足游人合理需求，接受群众监督，完善公园服务。 -/
def norm_5c0c15245c16_21 : Norm := ⟨"公园管理机构", "公布服务监督电话，受理群众举报，满足游人合理需求，接受群众监督，完善公园服务", .require⟩
theorem cases_5c0c15245c16_21 : Cases norm_5c0c15245c16_21 .aligned .opposed := obligation _ _

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
-/
/- 原文节选　第四条　市人民政府应当加强对农村人居环境治理工作的领导，建立统筹协调和督促检查工作机制，及时处理农村人居环境治理中的重大事项。 -/
def norm_7695cffe7983_4 : Norm := ⟨"市人民政府", "加强对农村人居环境治理工作的领导，建立统筹协调和督促检查工作机制，及时处理农村人居环境治理中的重大事项", .require⟩
theorem cases_7695cffe7983_4 : Cases norm_7695cffe7983_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　村（居）民委员会应当发挥村（居）民自治作用，完善村规民约、居民公约，组织和引导村（居）民开展农村人居环境治理。 -/
def norm_7695cffe7983_6 : Norm := ⟨"村（居）民委员会", "发挥村（居）民自治作用，完善村规民约、居民公约，组织和引导村（居）民开展农村人居环境治理", .require⟩
theorem cases_7695cffe7983_6 : Cases norm_7695cffe7983_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当合理安排农村人居环境治理的资金投入，建立财政奖补、村（居）民委员会和村（居）民自筹、受益主体付费、社会资助的农村人居环境治理多元化投入机制。 -/
def norm_7695cffe7983_7 : Norm := ⟨"各级人民政府", "合理安排农村人居环境治理的资金投入，建立财政奖补、村（居）民委员会和村（居）民自筹、受益主体付费、社会资助的农村人居环境治理多元化投入机制", .require⟩
theorem cases_7695cffe7983_7 : Cases norm_7695cffe7983_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当加强农村人居环境治理宣传教育，鼓励和引导公众参与农村人居环境治理活动。 -/
def norm_7695cffe7983_8 : Norm := ⟨"各级人民政府", "加强农村人居环境治理宣传教育，鼓励和引导公众参与农村人居环境治理活动", .require⟩
theorem cases_7695cffe7983_8 : Cases norm_7695cffe7983_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当根据村庄区位优势、资源禀赋、生态特征和人文特色，推进乡村绿化美化，因地制宜建设宜居宜业和美乡村。 -/
def norm_7695cffe7983_23 : Norm := ⟨"各级人民政府", "根据村庄区位优势、资源禀赋、生态特征和人文特色，推进乡村绿化美化，因地制宜建设宜居宜业和美乡村", .require⟩
theorem cases_7695cffe7983_23 : Cases norm_7695cffe7983_23 .aligned .opposed := obligation _ _

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
-/
/- 原文节选　第四条　市人民政府应当加强对卫河保护工作的领导，建立健全卫河保护工作联席会议制度，统筹解决卫河保护工作中的重大事项，将卫河保护工作纳入国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_856b8d6d6417_4 : Norm := ⟨"市人民政府", "加强对卫河保护工作的领导，建立健全卫河保护工作联席会议制度，统筹解决卫河保护工作中的重大事项，将卫河保护工作纳入国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_856b8d6d6417_4 : Cases norm_856b8d6d6417_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　卫河流域各级人民政府应当加强卫河保护的宣传教育，普及生态保护、水灾害防治和大运河文化遗产保护知识。 -/
def norm_856b8d6d6417_8 : Norm := ⟨"卫河流域各级人民政府", "加强卫河保护的宣传教育，普及生态保护、水灾害防治和大运河文化遗产保护知识", .require⟩
theorem cases_856b8d6d6417_8 : Cases norm_856b8d6d6417_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当与安阳市、新乡市、焦作市、濮阳市人民政府和海河水利委员会及其所属管理机构共同建立卫河流域市际联席会议机制，推动跨区域协作，共同做好卫河保护工作。 -/
def norm_856b8d6d6417_12 : Norm := ⟨"市人民政府", "与安阳市、新乡市、焦作市、濮阳市人民政府和海河水利委员会及其所属管理机构共同建立卫河流域市际联席会议机制，推动跨区域协作，共同做好卫河保护工作", .require⟩
theorem cases_856b8d6d6417_12 : Cases norm_856b8d6d6417_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当与安阳市、新乡市、焦作市、濮阳市人民政府和海河水利委员会及其所属管理机构共同加强卫河保护的行政执法，对破坏自然资源、侵占河道水域岸线、污染生态环境等违法行为开展联合执法。 -/
def norm_856b8d6d6417_16 : Norm := ⟨"市人民政府", "与安阳市、新乡市、焦作市、濮阳市人民政府和海河水利委员会及其所属管理机构共同加强卫河保护的行政执法，对破坏自然资源、侵占河道水域岸线、污染生态环境等违法行为开展联合执法", .require⟩
theorem cases_856b8d6d6417_16 : Cases norm_856b8d6d6417_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当根据依法批准的流域水生态环境保护规划和实际需要，组织编制本行政区域的卫河水生态环境保护规划，并向社会公布。 -/
def norm_856b8d6d6417_21 : Norm := ⟨"市人民政府", "根据依法批准的流域水生态环境保护规划和实际需要，组织编制本行政区域的卫河水生态环境保护规划，并向社会公布", .require⟩
theorem cases_856b8d6d6417_21 : Cases norm_856b8d6d6417_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当加强与海河水利委员会及其所属管理机构、省海河流域水利事务中心的沟通，与安阳市、新乡市、焦作市、濮阳市人民政府共同建设卫河流域防洪减灾体系，加强跨区域防洪减灾体系协同，推动卫河、共产主义渠上下游防洪减灾联动，有效提升卫河流域防御洪涝灾害的能力。 -/
def norm_856b8d6d6417_29 : Norm := ⟨"市人民政府", "加强与海河水利委员会及其所属管理机构、省海河流域水利事务中心的沟通，与安阳市、新乡市、焦作市、濮阳市人民政府共同建设卫河流域防洪减灾体系，加强跨区域防洪减灾体系协同，推动卫河、共产主义渠上下游防洪减灾联动，有效提升卫河流域防御洪涝灾害的能力", .require⟩
theorem cases_856b8d6d6417_29 : Cases norm_856b8d6d6417_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当与安阳市、新乡市、焦作市、濮阳市人民政府共同推动卫河流域防洪规划编制，并纳入海河流域防洪规划、漳卫河系防洪规划。 -/
def norm_856b8d6d6417_30 : Norm := ⟨"市人民政府", "与安阳市、新乡市、焦作市、濮阳市人民政府共同推动卫河流域防洪规划编制，并纳入海河流域防洪规划、漳卫河系防洪规划", .require⟩
theorem cases_856b8d6d6417_30 : Cases norm_856b8d6d6417_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当与安阳市、新乡市、焦作市、濮阳市人民政府和海河水利委员会及其所属管理机构共同建立联动清淤疏浚工作机制，定期开展河道淤积监测和河势调查，联动实施清淤疏浚，提高河道行洪能力。 -/
def norm_856b8d6d6417_34 : Norm := ⟨"市人民政府", "与安阳市、新乡市、焦作市、濮阳市人民政府和海河水利委员会及其所属管理机构共同建立联动清淤疏浚工作机制，定期开展河道淤积监测和河势调查，联动实施清淤疏浚，提高河道行洪能力", .require⟩
theorem cases_856b8d6d6417_34 : Cases norm_856b8d6d6417_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市防汛指挥机构应当与安阳市、新乡市、焦作市、濮阳市防汛指挥机构在省防汛指挥机构指导下，实现汛期水库、河道枢纽工程等防洪工程的联合调度。 -/
def norm_856b8d6d6417_40 : Norm := ⟨"市防汛指挥机构", "与安阳市、新乡市、焦作市、濮阳市防汛指挥机构在省防汛指挥机构指导下，实现汛期水库、河道枢纽工程等防洪工程的联合调度", .require⟩
theorem cases_856b8d6d6417_40 : Cases norm_856b8d6d6417_40 .aligned .opposed := obligation _ _

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
-/
/- 原文节选　第八条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。 -/
def norm_5839faa4836e_8 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_5839faa4836e_8 : Cases norm_5839faa4836e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民代表大会常务委员会应当通过编制立法规划、立法计划等形式，加强对立法工作的统筹安排。 -/
def norm_5839faa4836e_13 : Norm := ⟨"市人民代表大会常务委员会", "通过编制立法规划、立法计划等形式，加强对立法工作的统筹安排", .require⟩
theorem cases_5839faa4836e_13 : Cases norm_5839faa4836e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　有关单位应当按照立法计划的安排，做好地方性法规的起草工作。 -/
def norm_5839faa4836e_17 : Norm := ⟨"有关单位", "按照立法计划的安排，做好地方性法规的起草工作", .require⟩
theorem cases_5839faa4836e_17 : Cases norm_5839faa4836e_17 .aligned .opposed := obligation _ _

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
-/
/- 原文节选　第十三条　任何单位和个人不得擅自在城市道路两侧、广场、公园或者其他公共场所堆放物料，搭建建（构）筑物或者其他设施。 -/
def norm_c9df224107f8_13 : Norm := ⟨"任何单位和个人", "擅自在城市道路两侧、广场、公园或者其他公共场所堆放物料，搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_c9df224107f8_13 : Cases norm_c9df224107f8_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　县（区）人民政府应当根据需要在公共场所设置公共张贴栏，并负责日常管理。 -/
def norm_c9df224107f8_18 : Norm := ⟨"县（区）人民政府", "根据需要在公共场所设置公共张贴栏，并负责日常管理", .require⟩
theorem cases_c9df224107f8_18 : Cases norm_c9df224107f8_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城乡规划行政主管部门应当按照城市停车场（库）设计标准和规范要求，合理确定建筑物停车泊位配建标准和公共停车场布局、规模。 -/
def norm_c9df224107f8_22 : Norm := ⟨"城乡规划行政主管部门", "按照城市停车场（库）设计标准和规范要求，合理确定建筑物停车泊位配建标准和公共停车场布局、规模", .require⟩
theorem cases_c9df224107f8_22 : Cases norm_c9df224107f8_22 .aligned .opposed := obligation _ _

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
-/
/- 原文节选　第十五条　环境卫生主管部门应当建立城市生活垃圾分类投放激励、监测、评价机制，推行生活垃圾撤桶并点、定时定点分类投放制度，通过积分兑换等方式，引导、督促生活垃圾准确投放。 -/
def norm_2c08dbbbb647_15 : Norm := ⟨"环境卫生主管部门", "建立城市生活垃圾分类投放激励、监测、评价机制，推行生活垃圾撤桶并点、定时定点分类投放制度，通过积分兑换等方式，引导、督促生活垃圾准确投放", .require⟩
theorem cases_2c08dbbbb647_15 : Cases norm_2c08dbbbb647_15 .aligned .opposed := obligation _ _

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
-/
/- 原文节选　第七条　各级人民政府应当加强大气生态环境保护宣传，提高公众的大气环保意识，对在防治大气污染、保护和改善大气环境方面取得显著成绩的单位和个人给予奖励。 -/
def norm_1b642e31db52_7 : Norm := ⟨"各级人民政府", "加强大气生态环境保护宣传，提高公众的大气环保意识，对在防治大气污染、保护和改善大气环境方面取得显著成绩的单位和个人给予奖励", .require⟩
theorem cases_1b642e31db52_7 : Cases norm_1b642e31db52_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当制定大气环境质量限期达标规划，并向社会公布、按照规定备案。 -/
def norm_1b642e31db52_8 : Norm := ⟨"市人民政府", "制定大气环境质量限期达标规划，并向社会公布、按照规定备案", .require⟩
theorem cases_1b642e31db52_8 : Cases norm_1b642e31db52_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。 -/
def norm_1b642e31db52_15 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账", .require⟩
theorem cases_1b642e31db52_15 : Cases norm_1b642e31db52_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当根据省煤炭消费总量控制规划和削减目标，制定本市煤炭消费总量控制方案。 -/
def norm_1b642e31db52_17 : Norm := ⟨"市人民政府", "根据省煤炭消费总量控制规划和削减目标，制定本市煤炭消费总量控制方案", .require⟩
theorem cases_1b642e31db52_17 : Cases norm_1b642e31db52_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当加强煤炭质量管理，推进煤炭清洁利用，逐步实施气代煤、电代煤。 -/
def norm_1b642e31db52_18 : Norm := ⟨"各级人民政府", "加强煤炭质量管理，推进煤炭清洁利用，逐步实施气代煤、电代煤", .require⟩
theorem cases_1b642e31db52_18 : Cases norm_1b642e31db52_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当采取严格的抑尘措施，防治扬尘污染。 -/
def norm_1b642e31db52_29 : Norm := ⟨"各级人民政府", "采取严格的抑尘措施，防治扬尘污染", .require⟩
theorem cases_1b642e31db52_29 : Cases norm_1b642e31db52_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　建设单位应当将防治扬尘污染的费用列入工程造价，在施工合同中明确施工单位的扬尘污染防治责任。 -/
def norm_1b642e31db52_30 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，在施工合同中明确施工单位的扬尘污染防治责任", .require⟩
theorem cases_1b642e31db52_30 : Cases norm_1b642e31db52_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府生态环境主管部门应当会同气象机构和工业和信息化等主管部门，建立重污染天气监测预警和会商机制，进行大气环境质量和重污染天气预测预报。 -/
def norm_1b642e31db52_39 : Norm := ⟨"市人民政府生态环境主管部门", "会同气象机构和工业和信息化等主管部门，建立重污染天气监测预警和会商机制，进行大气环境质量和重污染天气预测预报", .require⟩
theorem cases_1b642e31db52_39 : Cases norm_1b642e31db52_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　纳入重污染天气应急预案的企业应当制定重污染天气应急响应操作方案，并报生态环境主管部门和有关部门备案。 -/
def norm_1b642e31db52_41 : Norm := ⟨"纳入重污染天气应急预案的企业", "制定重污染天气应急响应操作方案，并报生态环境主管部门和有关部门备案", .require⟩
theorem cases_1b642e31db52_41 : Cases norm_1b642e31db52_41 .aligned .opposed := obligation _ _

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
-/
/- 原文节选　第十三条　市人民政府民政主管部门应当会同市场监管部门建立老年助餐服务质量评价和监督体系。 -/
def norm_cf4b205d10d3_13 : Norm := ⟨"市人民政府民政主管部门", "会同市场监管部门建立老年助餐服务质量评价和监督体系", .require⟩
theorem cases_cf4b205d10d3_13 : Cases norm_cf4b205d10d3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府民政主管部门应当建立健全综合养老服务平台，提供养老服务信息查询、政策咨询、网上办事等服务，并依托平台做好居家社区养老服务质量监督评价工作。 -/
def norm_cf4b205d10d3_17 : Norm := ⟨"市人民政府民政主管部门", "建立健全综合养老服务平台，提供养老服务信息查询、政策咨询、网上办事等服务，并依托平台做好居家社区养老服务质量监督评价工作", .require⟩
theorem cases_cf4b205d10d3_17 : Cases norm_cf4b205d10d3_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府民政主管部门应当定期对居家社区养老服务机构服务情况进行综合评估，结果向社会公布，并作为政府购买服务、财政补贴的参考依据。 -/
def norm_cf4b205d10d3_24 : Norm := ⟨"市人民政府民政主管部门", "定期对居家社区养老服务机构服务情况进行综合评估，结果向社会公布，并作为政府购买服务、财政补贴的参考依据", .require⟩
theorem cases_cf4b205d10d3_24 : Cases norm_cf4b205d10d3_24 .aligned .opposed := obligation _ _

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
-/
/- 原文节选　第三十条　教育行政部门和教育机构应当推进文明校园建设，将文明行为规范纳入文明校园创建和思想政治教育。 -/
def norm_7ba15b4c85b7_30 : Norm := ⟨"教育行政部门和教育机构", "推进文明校园建设，将文明行为规范纳入文明校园创建和思想政治教育", .require⟩
theorem cases_7ba15b4c85b7_30 : Cases norm_7ba15b4c85b7_30 .aligned .opposed := obligation _ _

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
-/
/- 原文节选　第七条　民营企业应当强化和创新管理，推进现代企业制度建设，完善企业治理结构，规范股东行为，建立健全企业决策机制，形成有效内部监督和风险防控机制，促进企业健康可持续发展。 -/
def norm_ca5b4197d59e_7 : Norm := ⟨"民营企业", "强化和创新管理，推进现代企业制度建设，完善企业治理结构，规范股东行为，建立健全企业决策机制，形成有效内部监督和风险防控机制，促进企业健康可持续发展", .require⟩
theorem cases_ca5b4197d59e_7 : Cases norm_ca5b4197d59e_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　行政机关应当规范对民营企业的行政执法行为，建立健全随机抽查、联合检查机制以及区域性、行业性问题的综合整治机制，避免多头执法、重复检查和选择性执法。 -/
def norm_ca5b4197d59e_20 : Norm := ⟨"行政机关", "规范对民营企业的行政执法行为，建立健全随机抽查、联合检查机制以及区域性、行业性问题的综合整治机制，避免多头执法、重复检查和选择性执法", .require⟩
theorem cases_ca5b4197d59e_20 : Cases norm_ca5b4197d59e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市发展改革部门应当设立民营企业投诉受理电话专线，建立投诉举报、办理、督办、反馈、回访、评价的长效机制。 -/
def norm_ca5b4197d59e_24 : Norm := ⟨"市发展改革部门", "设立民营企业投诉受理电话专线，建立投诉举报、办理、督办、反馈、回访、评价的长效机制", .require⟩
theorem cases_ca5b4197d59e_24 : Cases norm_ca5b4197d59e_24 .aligned .opposed := obligation _ _

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
-/
/- 原文节选　第六条　市人民政府应当加强对浚县古城保护工作的组织领导。 -/
def norm_a41118621cb2_6 : Norm := ⟨"市人民政府", "加强对浚县古城保护工作的组织领导", .require⟩
theorem cases_a41118621cb2_6 : Cases norm_a41118621cb2_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　浚县人民政府应当组织编制浚县历史文化名城保护规划，经浚县人民代表大会或者其常务委员会审查同意后，由市政府报省政府批准，报国务院住房城乡建设主管部门和国务院文物主管部门备案。 -/
def norm_a41118621cb2_15 : Norm := ⟨"浚县人民政府", "组织编制浚县历史文化名城保护规划，经浚县人民代表大会或者其常务委员会审查同意后，由市政府报省政府批准，报国务院住房城乡建设主管部门和国务院文物主管部门备案", .require⟩
theorem cases_a41118621cb2_15 : Cases norm_a41118621cb2_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　浚县人民政府绿化主管部门应当加强对古城保护范围内古树名木的保护，制定古树名木保护方案。 -/
def norm_a41118621cb2_21 : Norm := ⟨"浚县人民政府绿化主管部门", "加强对古城保护范围内古树名木的保护，制定古树名木保护方案", .require⟩
theorem cases_a41118621cb2_21 : Cases norm_a41118621cb2_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　浚县人民政府应当控制古城核心区人口密度，使其达到合理水平。 -/
def norm_a41118621cb2_22 : Norm := ⟨"浚县人民政府", "控制古城核心区人口密度，使其达到合理水平", .require⟩
theorem cases_a41118621cb2_22 : Cases norm_a41118621cb2_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　浚县人民政府住房城乡建设主管部门应当加强历史文化街区、历史风貌区的保护整治，保持传统街巷格局，逐步恢复历史环境风貌。 -/
def norm_a41118621cb2_23 : Norm := ⟨"浚县人民政府住房城乡建设主管部门", "加强历史文化街区、历史风貌区的保护整治，保持传统街巷格局，逐步恢复历史环境风貌", .require⟩
theorem cases_a41118621cb2_23 : Cases norm_a41118621cb2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　浚县人民政府住房城乡建设等主管部门以及古城保护管理机构应当加强整治修复古城水系，完善古城雨污分流、污水处理等基础设施建设，保持水体洁净。 -/
def norm_a41118621cb2_24 : Norm := ⟨"浚县人民政府住房城乡建设等主管部门以及古城保护管理机构", "加强整治修复古城水系，完善古城雨污分流、污水处理等基础设施建设，保持水体洁净", .require⟩
theorem cases_a41118621cb2_24 : Cases norm_a41118621cb2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　浚县人民政府应当加强正月古庙会等大型群众文化活动的管理，制定安全应急预案和活动方案，保障人民群众生命财产安全，保护古城文物、建筑和设施安全。 -/
def norm_a41118621cb2_29 : Norm := ⟨"浚县人民政府", "加强正月古庙会等大型群众文化活动的管理，制定安全应急预案和活动方案，保障人民群众生命财产安全，保护古城文物、建筑和设施安全", .require⟩
theorem cases_a41118621cb2_29 : Cases norm_a41118621cb2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　浚县人民政府应当加强数字化信息系统建设，运用物联网、大数据、云计算、人工智能等现代信息技术，提升古城保护信息化管理水平。 -/
def norm_a41118621cb2_30 : Norm := ⟨"浚县人民政府", "加强数字化信息系统建设，运用物联网、大数据、云计算、人工智能等现代信息技术，提升古城保护信息化管理水平", .require⟩
theorem cases_a41118621cb2_30 : Cases norm_a41118621cb2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　浚县人民政府应当加强子贡儒商文化、大运河文化等具有浚县特色传统文化的挖掘研究，统筹古城文化资源保护、开发、利用。 -/
def norm_a41118621cb2_31 : Norm := ⟨"浚县人民政府", "加强子贡儒商文化、大运河文化等具有浚县特色传统文化的挖掘研究，统筹古城文化资源保护、开发、利用", .require⟩
theorem cases_a41118621cb2_31 : Cases norm_a41118621cb2_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　浚县人民政府应当开展对非物质文化遗产等传统文化的整理和利用，制定非物质文化遗产活化利用办法，弘扬优秀传统文化。 -/
def norm_a41118621cb2_32 : Norm := ⟨"浚县人民政府", "开展对非物质文化遗产等传统文化的整理和利用，制定非物质文化遗产活化利用办法，弘扬优秀传统文化", .require⟩
theorem cases_a41118621cb2_32 : Cases norm_a41118621cb2_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　浚县人民政府应当制定浚县古城标识，加强标识的保护和利用，强化浚县古城品牌效应。 -/
def norm_a41118621cb2_33 : Norm := ⟨"浚县人民政府", "制定浚县古城标识，加强标识的保护和利用，强化浚县古城品牌效应", .require⟩
theorem cases_a41118621cb2_33 : Cases norm_a41118621cb2_33 .aligned .opposed := obligation _ _

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
-/
/- 原文节选　第四条　市人民政府应当加强对淇河保护工作的组织领导，建立工作机制，统筹协调本市行政区域内淇河保护管理工作。 -/
def norm_b57c8a14ed80_4 : Norm := ⟨"市人民政府", "加强对淇河保护工作的组织领导，建立工作机制，统筹协调本市行政区域内淇河保护管理工作", .require⟩
theorem cases_b57c8a14ed80_4 : Cases norm_b57c8a14ed80_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当按照淇河水功能区保护目标，规范水功能的管理，加强水资源管理和保护，保障水资源的可持续利用。 -/
def norm_b57c8a14ed80_22 : Norm := ⟨"市人民政府", "按照淇河水功能区保护目标，规范水功能的管理，加强水资源管理和保护，保障水资源的可持续利用", .require⟩
theorem cases_b57c8a14ed80_22 : Cases norm_b57c8a14ed80_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生态环境主管部门应当加强淇河污染防治、生态保护的行政检查和行政执法。 -/
def norm_b57c8a14ed80_23 : Norm := ⟨"生态环境主管部门", "加强淇河污染防治、生态保护的行政检查和行政执法", .require⟩
theorem cases_b57c8a14ed80_23 : Cases norm_b57c8a14ed80_23 .aligned .opposed := obligation _ _

/- 《鹤壁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
-/
/- 原文节选　第八条　各级人民政府及有关部门应当建立健全重大决策社会稳定风险评估制度，对事关经济社会发展、涉及公民重大利益、容易引发社会稳定问题的重大决策，在作出决策之前进行社会稳定风险评估。 -/
def norm_5b8ddd52f0e3_8 : Norm := ⟨"各级人民政府及有关部门", "建立健全重大决策社会稳定风险评估制度，对事关经济社会发展、涉及公民重大利益、容易引发社会稳定问题的重大决策，在作出决策之前进行社会稳定风险评估", .require⟩
theorem cases_5b8ddd52f0e3_8 : Cases norm_5b8ddd52f0e3_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及有关部门应当畅通和规范群众诉求表达、利益协调、权益保障渠道，建立健全协商、调解、仲裁、行政裁决、行政复议、诉讼等衔接协调的矛盾纠纷化解机制，完善人民调解、行政调解、司法调解联动工作体系。 -/
def norm_5b8ddd52f0e3_9 : Norm := ⟨"各级人民政府及有关部门", "畅通和规范群众诉求表达、利益协调、权益保障渠道，建立健全协商、调解、仲裁、行政裁决、行政复议、诉讼等衔接协调的矛盾纠纷化解机制，完善人民调解、行政调解、司法调解联动工作体系", .require⟩
theorem cases_5b8ddd52f0e3_9 : Cases norm_5b8ddd52f0e3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市卫生健康部门应当建立心理援助服务平台，健全社会心理服务体系，开展心理咨询、危机干预、情绪疏解等心理援助服务。 -/
def norm_5b8ddd52f0e3_13 : Norm := ⟨"市卫生健康部门", "建立心理援助服务平台，健全社会心理服务体系，开展心理咨询、危机干预、情绪疏解等心理援助服务", .require⟩
theorem cases_5b8ddd52f0e3_13 : Cases norm_5b8ddd52f0e3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　司法行政部门应当制定并组织实施法治宣传教育规划。 -/
def norm_5b8ddd52f0e3_14 : Norm := ⟨"司法行政部门", "制定并组织实施法治宣传教育规划", .require⟩
theorem cases_5b8ddd52f0e3_14 : Cases norm_5b8ddd52f0e3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　住宅项目建设单位应当执行有关住宅项目安全防范设施建设的规范、标准、规定。 -/
def norm_5b8ddd52f0e3_15 : Norm := ⟨"住宅项目建设单位", "执行有关住宅项目安全防范设施建设的规范、标准、规定", .require⟩
theorem cases_5b8ddd52f0e3_15 : Cases norm_5b8ddd52f0e3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府以及有关部门应当将社会治安管理工作纳入依法编制的自然灾害、事故灾难、公共卫生事件、社会安全事件应急预案，并组织实施。 -/
def norm_5b8ddd52f0e3_16 : Norm := ⟨"各级人民政府以及有关部门", "将社会治安管理工作纳入依法编制的自然灾害、事故灾难、公共卫生事件、社会安全事件应急预案，并组织实施", .require⟩
theorem cases_5b8ddd52f0e3_16 : Cases norm_5b8ddd52f0e3_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府及有关部门应当以政府购买服务等方式组织社会力量参与社会治安管理相关的辅助性工作。 -/
def norm_5b8ddd52f0e3_20 : Norm := ⟨"各级人民政府及有关部门", "以政府购买服务等方式组织社会力量参与社会治安管理相关的辅助性工作", .require⟩
theorem cases_5b8ddd52f0e3_20 : Cases norm_5b8ddd52f0e3_20 .aligned .opposed := obligation _ _

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
-/
/- 原文节选　第七条　市和辛村遗址所在地县级人民政府应当将辛村遗址保护工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_1caf5587da9b_7 : Norm := ⟨"市和辛村遗址所在地县级人民政府", "将辛村遗址保护工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_1caf5587da9b_7 : Cases norm_1caf5587da9b_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当组织编制辛村遗址保护规划，经国务院文物主管部门同意后由省人民政府批准公布。 -/
def norm_1caf5587da9b_8 : Norm := ⟨"市人民政府", "组织编制辛村遗址保护规划，经国务院文物主管部门同意后由省人民政府批准公布", .require⟩
theorem cases_1caf5587da9b_8 : Cases norm_1caf5587da9b_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　辛村遗址所在地县级人民政府应当依法在辛村遗址保护范围和建设控制地带设置保护标志和界桩。 -/
def norm_1caf5587da9b_9 : Norm := ⟨"辛村遗址所在地县级人民政府", "依法在辛村遗址保护范围和建设控制地带设置保护标志和界桩", .require⟩
theorem cases_1caf5587da9b_9 : Cases norm_1caf5587da9b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市和辛村遗址所在地县级人民政府应当组织制定辛村遗址保护工作应急预案。 -/
def norm_1caf5587da9b_15 : Norm := ⟨"市和辛村遗址所在地县级人民政府", "组织制定辛村遗址保护工作应急预案", .require⟩
theorem cases_1caf5587da9b_15 : Cases norm_1caf5587da9b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当组织引导高等院校、科研机构和专家学者开展辛村遗址相关的学术研究与交流，挖掘、阐释辛村遗址的文化内涵和价值。 -/
def norm_1caf5587da9b_16 : Norm := ⟨"市人民政府", "组织引导高等院校、科研机构和专家学者开展辛村遗址相关的学术研究与交流，挖掘、阐释辛村遗址的文化内涵和价值", .require⟩
theorem cases_1caf5587da9b_16 : Cases norm_1caf5587da9b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市和辛村遗址所在地县级人民政府应当建设辛村遗址公园，打造具有保护、收藏、科研、参观、教育、游憩等功能的城市公共空间。 -/
def norm_1caf5587da9b_17 : Norm := ⟨"市和辛村遗址所在地县级人民政府", "建设辛村遗址公园，打造具有保护、收藏、科研、参观、教育、游憩等功能的城市公共空间", .require⟩
theorem cases_1caf5587da9b_17 : Cases norm_1caf5587da9b_17 .aligned .opposed := obligation _ _

end LocalLaw.Duty

import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
-/
/- 原文节选　第二十三条　乡（镇）人民政府应当排查、整治农村非正规垃圾堆放点。 -/
def norm_9ba7285563b9_23 : Norm := ⟨"乡（镇）人民政府", "排查、整治农村非正规垃圾堆放点", .require⟩
theorem cases_9ba7285563b9_23 : Cases norm_9ba7285563b9_23 .aligned .opposed := obligation _ _

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
-/
/- 原文节选　第十二条　村民委员会应当协助乡镇人民政府和有关部门做好农村道路交通安全治理工作。 -/
def norm_76077ec60450_12 : Norm := ⟨"村民委员会", "协助乡镇人民政府和有关部门做好农村道路交通安全治理工作", .require⟩
theorem cases_76077ec60450_12 : Cases norm_76077ec60450_12 .aligned .opposed := obligation _ _

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
-/
/- 原文节选　第九条　常务委员会法制工作机构应当于每年下半年开始征集下一年度立法计划建议项目。 -/
def norm_d308f6e77b95_9 : Norm := ⟨"常务委员会法制工作机构", "于每年下半年开始征集下一年度立法计划建议项目", .require⟩
theorem cases_d308f6e77b95_9 : Cases norm_d308f6e77b95_9 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市人民代表大会常务委员会应当与市人民政府建立立法工作联席会议制度，协调解决在立法规划、年度立法计划编制，法规案起草、审议、修改以及其他立法工作中遇到的重大问题。 -/
def norm_d308f6e77b95_57 : Norm := ⟨"市人民代表大会常务委员会", "与市人民政府建立立法工作联席会议制度，协调解决在立法规划、年度立法计划编制，法规案起草、审议、修改以及其他立法工作中遇到的重大问题", .require⟩
theorem cases_d308f6e77b95_57 : Cases norm_d308f6e77b95_57 .aligned .opposed := obligation _ _

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
-/
/- 原文节选　第六条　城市供热主管部门应当加强城市供热信息化建设，建立城市供热监管和服务信息平台，实现供热信息综合应用和数据共享。 -/
def norm_940757cafb8c_6 : Norm := ⟨"城市供热主管部门", "加强城市供热信息化建设，建立城市供热监管和服务信息平台，实现供热信息综合应用和数据共享", .require⟩
theorem cases_940757cafb8c_6 : Cases norm_940757cafb8c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市供热主管部门应当会同有关部门依据国土空间总体规划，编制城市供热专项规划，经本级人民政府批准后，由城市供热主管部门组织实施。 -/
def norm_940757cafb8c_7 : Norm := ⟨"城市供热主管部门", "会同有关部门依据国土空间总体规划，编制城市供热专项规划，经本级人民政府批准后，由城市供热主管部门组织实施", .require⟩
theorem cases_940757cafb8c_7 : Cases norm_940757cafb8c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市供热主管部门应当根据城市供热专项规划，统筹安排热源建设、热量分配和管网布局，明确供热区域和供热方式。 -/
def norm_940757cafb8c_8 : Norm := ⟨"城市供热主管部门", "根据城市供热专项规划，统筹安排热源建设、热量分配和管网布局，明确供热区域和供热方式", .require⟩
theorem cases_940757cafb8c_8 : Cases norm_940757cafb8c_8 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　接管企业应当向用户提供安全稳定的供热服务，对接管项目收取的热费及支出情况单独记账，独立核算，接受有关部门的监督，发现问题及时整改。 -/
def norm_940757cafb8c_41 : Norm := ⟨"接管企业", "向用户提供安全稳定的供热服务，对接管项目收取的热费及支出情况单独记账，独立核算，接受有关部门的监督，发现问题及时整改", .require⟩
theorem cases_940757cafb8c_41 : Cases norm_940757cafb8c_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　城市供热主管部门应当建立健全供热服务规范与考核体系，对热经营企业的服务质量、履行责任和义务、居民满意度、智能供热等情况定期进行考核，并将考核结果于每年度供热期结束后向社会公布。 -/
def norm_940757cafb8c_43 : Norm := ⟨"城市供热主管部门", "建立健全供热服务规范与考核体系，对热经营企业的服务质量、履行责任和义务、居民满意度、智能供热等情况定期进行考核，并将考核结果于每年度供热期结束后向社会公布", .require⟩
theorem cases_940757cafb8c_43 : Cases norm_940757cafb8c_43 .aligned .opposed := obligation _ _

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
-/
/- 原文节选　第五条　人民政府应当加强对公园和广场管理工作的领导，将公园和广场建设纳入城市建设相关专项规划，并明确公园和广场管理职责，建立统筹协调、考核评价、经费保障、责任追究等机制。 -/
def norm_eabaa9c45c24_5 : Norm := ⟨"人民政府", "加强对公园和广场管理工作的领导，将公园和广场建设纳入城市建设相关专项规划，并明确公园和广场管理职责，建立统筹协调、考核评价、经费保障、责任追究等机制", .require⟩
theorem cases_eabaa9c45c24_5 : Cases norm_eabaa9c45c24_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公园和广场管理机构应当落实安全主体责任，加强安全管理。 -/
def norm_eabaa9c45c24_20 : Norm := ⟨"公园和广场管理机构", "落实安全主体责任，加强安全管理", .require⟩
theorem cases_eabaa9c45c24_20 : Cases norm_eabaa9c45c24_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公园和广场管理机构应当加强对公园和广场内古树名木、雕塑作品和文物古迹的保护。 -/
def norm_eabaa9c45c24_22 : Norm := ⟨"公园和广场管理机构", "加强对公园和广场内古树名木、雕塑作品和文物古迹的保护", .require⟩
theorem cases_eabaa9c45c24_22 : Cases norm_eabaa9c45c24_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公园和广场管理机构应当合理规定娱乐、健身、直播等活动的区域、时间、音量，并向社会公告。 -/
def norm_eabaa9c45c24_23 : Norm := ⟨"公园和广场管理机构", "合理规定娱乐、健身、直播等活动的区域、时间、音量，并向社会公告", .require⟩
theorem cases_eabaa9c45c24_23 : Cases norm_eabaa9c45c24_23 .aligned .opposed := obligation _ _

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
-/
/- 原文节选　第九条　工程施工单位应当编制建筑垃圾处理方案，采取污染防治措施，并于进场施工前报工程项目所在地县级以上城市管理部门备案。 -/
def norm_3ab3ac688d78_9 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，采取污染防治措施，并于进场施工前报工程项目所在地县级以上城市管理部门备案", .require⟩
theorem cases_3ab3ac688d78_9 : Cases norm_3ab3ac688d78_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　施工单位应当设置围挡隔离作业，设立警示标志，采取防尘、除尘措施，及时分拣、组织清运建筑垃圾。 -/
def norm_3ab3ac688d78_10 : Norm := ⟨"施工单位", "设置围挡隔离作业，设立警示标志，采取防尘、除尘措施，及时分拣、组织清运建筑垃圾", .require⟩
theorem cases_3ab3ac688d78_10 : Cases norm_3ab3ac688d78_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市管理部门应当将经依法核准从事建筑垃圾运输的单位向社会公布。 -/
def norm_3ab3ac688d78_14 : Norm := ⟨"城市管理部门", "将经依法核准从事建筑垃圾运输的单位向社会公布", .require⟩
theorem cases_3ab3ac688d78_14 : Cases norm_3ab3ac688d78_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理部门应当会同发展和改革、自然资源、住房和城乡建设、生态环境、财政等部门，按照建筑垃圾污染环境防治工作规划与城市建设和管理需要，编制本区域建筑垃圾消纳处置设施、场所建设计划，报同级人民政府批准后组织实施。 -/
def norm_3ab3ac688d78_19 : Norm := ⟨"城市管理部门", "会同发展和改革、自然资源、住房和城乡建设、生态环境、财政等部门，按照建筑垃圾污染环境防治工作规划与城市建设和管理需要，编制本区域建筑垃圾消纳处置设施、场所建设计划，报同级人民政府批准后组织实施", .require⟩
theorem cases_3ab3ac688d78_19 : Cases norm_3ab3ac688d78_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市管理部门应当根据违法行为的事实、性质、情节以及社会危害程度等，依法制定行政处罚裁量基准，细化量化裁量范围、种类、幅度等并向社会公布。 -/
def norm_3ab3ac688d78_26 : Norm := ⟨"城市管理部门", "根据违法行为的事实、性质、情节以及社会危害程度等，依法制定行政处罚裁量基准，细化量化裁量范围、种类、幅度等并向社会公布", .require⟩
theorem cases_3ab3ac688d78_26 : Cases norm_3ab3ac688d78_26 .aligned .opposed := obligation _ _

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
-/
/- 原文节选　第十五条　任何单位和个人不得擅自改变或占用城市绿地。 -/
def norm_30543a89d603_15 : Norm := ⟨"任何单位和个人", "擅自改变或占用城市绿地", .forbid⟩
theorem cases_30543a89d603_15 : Cases norm_30543a89d603_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　任何单位和个人不得随意更换城市主次干道行道树和行道树树种。 -/
def norm_30543a89d603_20 : Norm := ⟨"任何单位和个人", "随意更换城市主次干道行道树和行道树树种", .forbid⟩
theorem cases_30543a89d603_20 : Cases norm_30543a89d603_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自砍伐、更新树木。 -/
def norm_30543a89d603_21 : Norm := ⟨"任何单位和个人", "擅自砍伐、更新树木", .forbid⟩
theorem cases_30543a89d603_21 : Cases norm_30543a89d603_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自移植、砍伐古树名木。 -/
def norm_30543a89d603_22 : Norm := ⟨"任何单位和个人", "擅自移植、砍伐古树名木", .forbid⟩
theorem cases_30543a89d603_22 : Cases norm_30543a89d603_22 .opposed .aligned := prohibition _ _

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
-/
/- 原文节选　第四条　各级人民政府应当对本行政区域的大气环境质量负责。 -/
def norm_ccb20c851112_4 : Norm := ⟨"各级人民政府", "对本行政区域的大气环境质量负责", .require⟩
theorem cases_ccb20c851112_4 : Cases norm_ccb20c851112_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加强大气环境保护宣传教育，鼓励、支持、引导社会各界积极参与保护大气环境，形成全社会保护大气环境的氛围。 -/
def norm_ccb20c851112_6 : Norm := ⟨"各级人民政府", "加强大气环境保护宣传教育，鼓励、支持、引导社会各界积极参与保护大气环境，形成全社会保护大气环境的氛围", .require⟩
theorem cases_ccb20c851112_6 : Cases norm_ccb20c851112_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　企业事业单位和其他生产经营者应当采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_ccb20c851112_7 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_ccb20c851112_7 : Cases norm_ccb20c851112_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当按照国家和省关于重点大气污染物总量控制目标的要求，科学有效地削减和控制排放总量。 -/
def norm_ccb20c851112_8 : Norm := ⟨"市人民政府", "按照国家和省关于重点大气污染物总量控制目标的要求，科学有效地削减和控制排放总量", .require⟩
theorem cases_ccb20c851112_8 : Cases norm_ccb20c851112_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　重点排污单位应当按照国家、省、市有关规定和监测规范要求，安装大气污染物排放自动监测设备，与生态环境主管部门联网，保证监测设备正常运行，依法公开排污信息，并对自动监测数据的真实性和准确性负责。 -/
def norm_ccb20c851112_10 : Norm := ⟨"重点排污单位", "按照国家、省、市有关规定和监测规范要求，安装大气污染物排放自动监测设备，与生态环境主管部门联网，保证监测设备正常运行，依法公开排污信息，并对自动监测数据的真实性和准确性负责", .require⟩
theorem cases_ccb20c851112_10 : Cases norm_ccb20c851112_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　机动车排放检验机构应当按照法律、法规要求和相关技术规范开展检验，提供真实、客观、准确检验数据，健全并落实检验数据质量控制与管理制度，对检验数据的真实性和准确性负责。 -/
def norm_ccb20c851112_12 : Norm := ⟨"机动车排放检验机构", "按照法律、法规要求和相关技术规范开展检验，提供真实、客观、准确检验数据，健全并落实检验数据质量控制与管理制度，对检验数据的真实性和准确性负责", .require⟩
theorem cases_ccb20c851112_12 : Cases norm_ccb20c851112_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　燃煤电厂和其他燃煤单位应当采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施。 -/
def norm_ccb20c851112_17 : Norm := ⟨"燃煤电厂和其他燃煤单位", "采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施", .require⟩
theorem cases_ccb20c851112_17 : Cases norm_ccb20c851112_17 .aligned .opposed := obligation _ _

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
-/
/- 原文节选　第七条　公民应当弘扬中华民族传统美德，遵守社会公德、严守职业道德、恪守家庭美德、提升个人品德，强化社会责任意识、规则意识、诚信意识、奉献意识。 -/
def norm_6158e2e1cca6_7 : Norm := ⟨"公民", "弘扬中华民族传统美德，遵守社会公德、严守职业道德、恪守家庭美德、提升个人品德，强化社会责任意识、规则意识、诚信意识、奉献意识", .require⟩
theorem cases_6158e2e1cca6_7 : Cases norm_6158e2e1cca6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公民应当文明就医，遵守医疗机构管理规定，尊重医务人员，配合开展诊疗活动，通过合法途径解决医疗纠纷。 -/
def norm_6158e2e1cca6_12 : Norm := ⟨"公民", "文明就医，遵守医疗机构管理规定，尊重医务人员，配合开展诊疗活动，通过合法途径解决医疗纠纷", .require⟩
theorem cases_6158e2e1cca6_12 : Cases norm_6158e2e1cca6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公民应当文明旅游，尊重当地民族及风俗习惯、传统文化和宗教信仰，爱护文物古迹、旅游设施。 -/
def norm_6158e2e1cca6_13 : Norm := ⟨"公民", "文明旅游，尊重当地民族及风俗习惯、传统文化和宗教信仰，爱护文物古迹、旅游设施", .require⟩
theorem cases_6158e2e1cca6_13 : Cases norm_6158e2e1cca6_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市精神文明建设指导委员会办事机构应当制定关爱扶持办法，对生活有困难的道德模范、优秀志愿者等文明行为先进人物给予帮扶。 -/
def norm_6158e2e1cca6_21 : Norm := ⟨"市精神文明建设指导委员会办事机构", "制定关爱扶持办法，对生活有困难的道德模范、优秀志愿者等文明行为先进人物给予帮扶", .require⟩
theorem cases_6158e2e1cca6_21 : Cases norm_6158e2e1cca6_21 .aligned .opposed := obligation _ _

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
-/
/- 原文节选　第十六条　施工图审查机构应当对施工图设计的海绵城市专篇进行审查。 -/
def norm_cf90b48eede3_16 : Norm := ⟨"施工图审查机构", "对施工图设计的海绵城市专篇进行审查", .require⟩
theorem cases_cf90b48eede3_16 : Cases norm_cf90b48eede3_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　运营维护单位应当对海绵城市设施进行登记，建立健全运行维护制度和操作规程，对隐蔽建设和存在安全风险的海绵城市设施进行标识，开展定期巡查、养护和维修，制定应急处理预案，鼓励利用数字化、智慧化手段加强运营管理，保障海绵城市设施正常运行。 -/
def norm_cf90b48eede3_22 : Norm := ⟨"运营维护单位", "对海绵城市设施进行登记，建立健全运行维护制度和操作规程，对隐蔽建设和存在安全风险的海绵城市设施进行标识，开展定期巡查、养护和维修，制定应急处理预案，鼓励利用数字化、智慧化手段加强运营管理，保障海绵城市设施正常运行", .require⟩
theorem cases_cf90b48eede3_22 : Cases norm_cf90b48eede3_22 .aligned .opposed := obligation _ _

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
-/
/- 原文节选　第三十四条　被监督考核单位应当配合市、县（市、区）爱卫会组织的监督考核工作，按照要求提供相关资料并对存在的问题进行整改。 -/
def norm_a3af22f897c6_34 : Norm := ⟨"被监督考核单位", "配合市、县（市、区）爱卫会组织的监督考核工作，按照要求提供相关资料并对存在的问题进行整改", .require⟩
theorem cases_a3af22f897c6_34 : Cases norm_a3af22f897c6_34 .aligned .opposed := obligation _ _

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
-/
/- 原文节选　第七条　单位和个人应当遵守生活垃圾分类的规定，减少生活垃圾产生，分类投放生活垃圾，承担生活垃圾产生者的责任。 -/
def norm_ce6447a3e0bb_7 : Norm := ⟨"单位和个人", "遵守生活垃圾分类的规定，减少生活垃圾产生，分类投放生活垃圾，承担生活垃圾产生者的责任", .require⟩
theorem cases_ce6447a3e0bb_7 : Cases norm_ce6447a3e0bb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府城市管理主管部门应当按照国家和省有关规定，制定生活垃圾分类收集、分类贮存、分类运输和分类处理设施、场所建设运行规范，发布收集容器配备、更新和分类收集设施、收集容器使用指南，发布生活垃圾分类指导目录。 -/
def norm_ce6447a3e0bb_13 : Norm := ⟨"市人民政府城市管理主管部门", "按照国家和省有关规定，制定生活垃圾分类收集、分类贮存、分类运输和分类处理设施、场所建设运行规范，发布收集容器配备、更新和分类收集设施、收集容器使用指南，发布生活垃圾分类指导目录", .require⟩
theorem cases_ce6447a3e0bb_13 : Cases norm_ce6447a3e0bb_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市城市管理主管部门应当对生活垃圾的组成、性质、产量等进行常规性调查，并对生活垃圾分类情况进行定期评估。 -/
def norm_ce6447a3e0bb_28 : Norm := ⟨"市城市管理主管部门", "对生活垃圾的组成、性质、产量等进行常规性调查，并对生活垃圾分类情况进行定期评估", .require⟩
theorem cases_ce6447a3e0bb_28 : Cases norm_ce6447a3e0bb_28 .aligned .opposed := obligation _ _

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
-/
/- 原文节选　第二十条　饮用水水源保护区所在地人民政府或政府派出机构应当支持饮用水水源经营管理单位做好地理界标、警示标志和隔离防护网等设施的设置。 -/
def norm_b01c60b5529a_20 : Norm := ⟨"饮用水水源保护区所在地人民政府或政府派出机构", "支持饮用水水源经营管理单位做好地理界标、警示标志和隔离防护网等设施的设置", .require⟩
theorem cases_b01c60b5529a_20 : Cases norm_b01c60b5529a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得以租赁或者受让等形式，利用饮用水水源保护区内的土地、建（构）筑物及其他设施从事危害饮用水水源安全的生产经营项目和活动。 -/
def norm_b01c60b5529a_27 : Norm := ⟨"任何单位和个人", "以租赁或者受让等形式，利用饮用水水源保护区内的土地、建（构）筑物及其他设施从事危害饮用水水源安全的生产经营项目和活动", .forbid⟩
theorem cases_b01c60b5529a_27 : Cases norm_b01c60b5529a_27 .opposed .aligned := prohibition _ _

end LocalLaw.Duty

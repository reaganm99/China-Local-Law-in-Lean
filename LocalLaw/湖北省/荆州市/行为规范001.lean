import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
-/
/- 原文节选　第十条　市人民政府应当根据城市总体规划、历史文化名城保护规划和荆州城墙保护规划，组织编制古城保护规划，报市人民代表大会常务委员会审议。 -/
def norm_be6abbd573cf_10 : Norm := ⟨"市人民政府", "根据城市总体规划、历史文化名城保护规划和荆州城墙保护规划，组织编制古城保护规划，报市人民代表大会常务委员会审议", .require⟩
theorem cases_be6abbd573cf_10 : Cases norm_be6abbd573cf_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市城市管理部门应当制定与古城风貌相协调的沿街广告、店铺招牌、标识、标志等规划。 -/
def norm_be6abbd573cf_22 : Norm := ⟨"市城市管理部门", "制定与古城风貌相协调的沿街广告、店铺招牌、标识、标志等规划", .require⟩
theorem cases_be6abbd573cf_22 : Cases norm_be6abbd573cf_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当严格保护古城历史风貌、传统格局和自然环境。 -/
def norm_be6abbd573cf_24 : Norm := ⟨"市人民政府", "严格保护古城历史风貌、传统格局和自然环境", .require⟩
theorem cases_be6abbd573cf_24 : Cases norm_be6abbd573cf_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当对古城内外道路交通进行全面规划建设，逐步改善古城内和古城周边道路交通状况。 -/
def norm_be6abbd573cf_26 : Norm := ⟨"市人民政府", "对古城内外道路交通进行全面规划建设，逐步改善古城内和古城周边道路交通状况", .require⟩
theorem cases_be6abbd573cf_26 : Cases norm_be6abbd573cf_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当统筹规划古城的合理利用，发展相关文化旅游产业。 -/
def norm_be6abbd573cf_31 : Norm := ⟨"市人民政府", "统筹规划古城的合理利用，发展相关文化旅游产业", .require⟩
theorem cases_be6abbd573cf_31 : Cases norm_be6abbd573cf_31 .aligned .opposed := obligation _ _

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
-/
/- 原文节选　第五条　市人民政府应当加强对机动车停车管理工作的领导，建立综合协调机制，统筹制定政策措施，推动停车设施智能化、信息化建设，研究解决停车管理中的重大问题。 -/
def norm_e7e4a3396f0b_5 : Norm := ⟨"市人民政府", "加强对机动车停车管理工作的领导，建立综合协调机制，统筹制定政策措施，推动停车设施智能化、信息化建设，研究解决停车管理中的重大问题", .require⟩
theorem cases_e7e4a3396f0b_5 : Cases norm_e7e4a3396f0b_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府及有关部门应当加强文明停车宣传教育，倡导公交先行、绿色出行理念，鼓励开展维护停车秩序等志愿活动。 -/
def norm_e7e4a3396f0b_7 : Norm := ⟨"市人民政府及有关部门", "加强文明停车宣传教育，倡导公交先行、绿色出行理念，鼓励开展维护停车秩序等志愿活动", .require⟩
theorem cases_e7e4a3396f0b_7 : Cases norm_e7e4a3396f0b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　自然资源和规划部门应当根据城区功能布局、土地开发强度、公共交通服务水平、道路疏通能力等因素，科学合理确定新建、改建、扩建公共建筑和居住小区等配建停车设施标准。 -/
def norm_e7e4a3396f0b_11 : Norm := ⟨"自然资源和规划部门", "根据城区功能布局、土地开发强度、公共交通服务水平、道路疏通能力等因素，科学合理确定新建、改建、扩建公共建筑和居住小区等配建停车设施标准", .require⟩
theorem cases_e7e4a3396f0b_11 : Cases norm_e7e4a3396f0b_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市管理执法部门应当组织建设智慧停车综合管理平台，统一采集和处理各类停车设施的信息与数据，接入智慧城管系统和公安交管技术监控系统，实现信息与数据互联互通。 -/
def norm_e7e4a3396f0b_23 : Norm := ⟨"城市管理执法部门", "组织建设智慧停车综合管理平台，统一采集和处理各类停车设施的信息与数据，接入智慧城管系统和公安交管技术监控系统，实现信息与数据互联互通", .require⟩
theorem cases_e7e4a3396f0b_23 : Cases norm_e7e4a3396f0b_23 .aligned .opposed := obligation _ _

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
-/
/- 原文节选　第七条　市人民代表大会及其常务委员会应当坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_76a43f957cc2_7 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_76a43f957cc2_7 : Cases norm_76a43f957cc2_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　常务委员会应当建立立法项目课题研究、论证评估等制度，科学确定立法项目，合理安排审议项目、调研项目。 -/
def norm_76a43f957cc2_12 : Norm := ⟨"常务委员会", "建立立法项目课题研究、论证评估等制度，科学确定立法项目，合理安排审议项目、调研项目", .require⟩
theorem cases_76a43f957cc2_12 : Cases norm_76a43f957cc2_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　常务委员会应当向市人民代表大会报告实施立法规划和立法计划的情况。 -/
def norm_76a43f957cc2_15 : Norm := ⟨"常务委员会", "向市人民代表大会报告实施立法规划和立法计划的情况", .require⟩
theorem cases_76a43f957cc2_15 : Cases norm_76a43f957cc2_15 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　常务委员会应当加强立法宣传工作，通过召开新闻发布会、法规实施座谈会等多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_76a43f957cc2_64 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过召开新闻发布会、法规实施座谈会等多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_76a43f957cc2_64 : Cases norm_76a43f957cc2_64 .aligned .opposed := obligation _ _

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
-/
/- 原文节选　第十八条　公安机关应当建立养犬管理信息系统，与城市管理执法、农业农村、住房和城市更新、市场监督管理、卫生健康等部门实行防疫、登记、监管等信息共享，开展便民服务，逐步实现养犬登记网上办理。 -/
def norm_7050ce6b1e91_18 : Norm := ⟨"公安机关", "建立养犬管理信息系统，与城市管理执法、农业农村、住房和城市更新、市场监督管理、卫生健康等部门实行防疫、登记、监管等信息共享，开展便民服务，逐步实现养犬登记网上办理", .require⟩
theorem cases_7050ce6b1e91_18 : Cases norm_7050ce6b1e91_18 .aligned .opposed := obligation _ _

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
-/
/- 原文节选　第九条　建设单位应当在施工合同中明确施工单位扬尘污染防治责任，并将扬尘污染防治费用作为不可竞争费用列入工程造价，专项用于扬尘污染防治。 -/
def norm_7c25b2964ba1_9 : Norm := ⟨"建设单位", "在施工合同中明确施工单位扬尘污染防治责任，并将扬尘污染防治费用作为不可竞争费用列入工程造价，专项用于扬尘污染防治", .require⟩
theorem cases_7c25b2964ba1_9 : Cases norm_7c25b2964ba1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　施工单位应当制定扬尘污染防治方案，依法向相应的扬尘污染防治监督管理部门备案，并落实防治措施。 -/
def norm_7c25b2964ba1_10 : Norm := ⟨"施工单位", "制定扬尘污染防治方案，依法向相应的扬尘污染防治监督管理部门备案，并落实防治措施", .require⟩
theorem cases_7c25b2964ba1_10 : Cases norm_7c25b2964ba1_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　物业服务企业应当对居民房屋建设、装饰装修中的扬尘污染防治进行管理，没有物业服务企业的由房屋所属管理单位或者村（居）民委员会进行管理。 -/
def norm_7c25b2964ba1_21 : Norm := ⟨"物业服务企业", "对居民房屋建设、装饰装修中的扬尘污染防治进行管理，没有物业服务企业的由房屋所属管理单位或者村（居）民委员会进行管理", .require⟩
theorem cases_7c25b2964ba1_21 : Cases norm_7c25b2964ba1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　扬尘污染防治监督管理部门应当制定扬尘污染防治规范，并监督实施。 -/
def norm_7c25b2964ba1_23 : Norm := ⟨"扬尘污染防治监督管理部门", "制定扬尘污染防治规范，并监督实施", .require⟩
theorem cases_7c25b2964ba1_23 : Cases norm_7c25b2964ba1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生态环境部门应当建立扬尘污染防治监测网络，整合相关部门扬尘污染防治监管信息，实现信息共享。 -/
def norm_7c25b2964ba1_24 : Norm := ⟨"生态环境部门", "建立扬尘污染防治监测网络，整合相关部门扬尘污染防治监管信息，实现信息共享", .require⟩
theorem cases_7c25b2964ba1_24 : Cases norm_7c25b2964ba1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　被列为重点扬尘污染源的单位应当按照国家和省规定以及监测规范设置自动监控设备及其配套设施，并保证其正常运行。 -/
def norm_7c25b2964ba1_25 : Norm := ⟨"被列为重点扬尘污染源的单位", "按照国家和省规定以及监测规范设置自动监控设备及其配套设施，并保证其正常运行", .require⟩
theorem cases_7c25b2964ba1_25 : Cases norm_7c25b2964ba1_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　生态环境部门应当建立扬尘污染防治举报工作制度，公布举报电话、网络平台、电子邮箱、信箱等，方便公众举报。 -/
def norm_7c25b2964ba1_26 : Norm := ⟨"生态环境部门", "建立扬尘污染防治举报工作制度，公布举报电话、网络平台、电子邮箱、信箱等，方便公众举报", .require⟩
theorem cases_7c25b2964ba1_26 : Cases norm_7c25b2964ba1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　扬尘污染防治监督管理部门应当将产生扬尘污染的单位和个人的相关违法信息录入社会信用信息服务平台，并依法及时向社会公布。 -/
def norm_7c25b2964ba1_27 : Norm := ⟨"扬尘污染防治监督管理部门", "将产生扬尘污染的单位和个人的相关违法信息录入社会信用信息服务平台，并依法及时向社会公布", .require⟩
theorem cases_7c25b2964ba1_27 : Cases norm_7c25b2964ba1_27 .aligned .opposed := obligation _ _

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
-/
/- 原文节选　第五条　公民应当爱国、敬业、诚信、友善，遵守文明行为规范。 -/
def norm_de46115e1705_5 : Norm := ⟨"公民", "爱国、敬业、诚信、友善，遵守文明行为规范", .require⟩
theorem cases_de46115e1705_5 : Cases norm_de46115e1705_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当厉行节约，不铺张浪费，合理使用水、电、气、燃油等公共资源。 -/
def norm_de46115e1705_10 : Norm := ⟨"公民", "厉行节约，不铺张浪费，合理使用水、电、气、燃油等公共资源", .require⟩
theorem cases_de46115e1705_10 : Cases norm_de46115e1705_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当移风易俗，不搞封建迷信活动，文明祭扫。 -/
def norm_de46115e1705_11 : Norm := ⟨"公民", "移风易俗，不搞封建迷信活动，文明祭扫", .require⟩
theorem cases_de46115e1705_11 : Cases norm_de46115e1705_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公安机关应当加强社会治安和交通安全管理，依法制止扰乱公共场所秩序、破坏交通秩序的不文明行为。 -/
def norm_de46115e1705_20 : Norm := ⟨"公安机关", "加强社会治安和交通安全管理，依法制止扰乱公共场所秩序、破坏交通秩序的不文明行为", .require⟩
theorem cases_de46115e1705_20 : Cases norm_de46115e1705_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市管理部门应当加强市容市貌管理，依法制止破坏公共环境卫生和公共设施等不文明行为。 -/
def norm_de46115e1705_21 : Norm := ⟨"城市管理部门", "加强市容市貌管理，依法制止破坏公共环境卫生和公共设施等不文明行为", .require⟩
theorem cases_de46115e1705_21 : Cases norm_de46115e1705_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　网络信息管理部门应当加强互联网管理，对网络不文明行为进行严格监管。 -/
def norm_de46115e1705_22 : Norm := ⟨"网络信息管理部门", "加强互联网管理，对网络不文明行为进行严格监管", .require⟩
theorem cases_de46115e1705_22 : Cases norm_de46115e1705_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　教育部门和学校应当推进文明校园建设，建立校园文明行为规范，将文明行为教育纳入课程体系和学生综合素质评价体系。 -/
def norm_de46115e1705_23 : Norm := ⟨"教育部门和学校", "推进文明校园建设，建立校园文明行为规范，将文明行为教育纳入课程体系和学生综合素质评价体系", .require⟩
theorem cases_de46115e1705_23 : Cases norm_de46115e1705_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　民政部门应当加强社会组织管理，充分发挥社会组织在文明行为促进中的作用。 -/
def norm_de46115e1705_24 : Norm := ⟨"民政部门", "加强社会组织管理，充分发挥社会组织在文明行为促进中的作用", .require⟩
theorem cases_de46115e1705_24 : Cases norm_de46115e1705_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公民应当参与对不文明行为的监督，有权对不文明行为进行劝阻和举报。 -/
def norm_de46115e1705_29 : Norm := ⟨"公民", "参与对不文明行为的监督，有权对不文明行为进行劝阻和举报", .require⟩
theorem cases_de46115e1705_29 : Cases norm_de46115e1705_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当建立健全道德模范等文明行为先进人物的激励制度。 -/
def norm_de46115e1705_30 : Norm := ⟨"各级人民政府", "建立健全道德模范等文明行为先进人物的激励制度", .require⟩
theorem cases_de46115e1705_30 : Cases norm_de46115e1705_30 .aligned .opposed := obligation _ _

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
-/
/- 原文节选　第七条　各级人民政府应当按照相关规划的要求，优化产业布局，推动传统产业转型，发展循环经济，推行绿色低碳生产生活方式，推进沮漳河流域绿色发展。 -/
def norm_eec162da5149_7 : Norm := ⟨"各级人民政府", "按照相关规划的要求，优化产业布局，推动传统产业转型，发展循环经济，推行绿色低碳生产生活方式，推进沮漳河流域绿色发展", .require⟩
theorem cases_eec162da5149_7 : Cases norm_eec162da5149_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及其有关部门应当加强沮漳河流域保护的宣传教育，增强公众保护意识。 -/
def norm_eec162da5149_8 : Norm := ⟨"各级人民政府及其有关部门", "加强沮漳河流域保护的宣传教育，增强公众保护意识", .require⟩
theorem cases_eec162da5149_8 : Cases norm_eec162da5149_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当根据沮漳河流域的生态环境和资源利用状况，依法制定生态环境分区管控方案和生态环境准入清单，并向社会公布。 -/
def norm_eec162da5149_11 : Norm := ⟨"市人民政府", "根据沮漳河流域的生态环境和资源利用状况，依法制定生态环境分区管控方案和生态环境准入清单，并向社会公布", .require⟩
theorem cases_eec162da5149_11 : Cases norm_eec162da5149_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当建立与经济社会发展相适应的沮漳河流域防洪减灾工程和非工程体系，提升洪涝灾害防御工程标准，开展病险水库除险加固，推进河道治理工程、堤防和蓄滞洪区建设，加强水工程联合调度和信息共享，提高水旱灾害防治能力。 -/
def norm_eec162da5149_18 : Norm := ⟨"各级人民政府", "建立与经济社会发展相适应的沮漳河流域防洪减灾工程和非工程体系，提升洪涝灾害防御工程标准，开展病险水库除险加固，推进河道治理工程、堤防和蓄滞洪区建设，加强水工程联合调度和信息共享，提高水旱灾害防治能力", .require⟩
theorem cases_eec162da5149_18 : Cases norm_eec162da5149_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当与沮漳河流域同级人民政府，协商建立沮漳河流域联席会议机制，协调解决沮漳河流域保护中的重大问题，预防和应对水污染事件，共同做好沮漳河流域保护和发展工作。 -/
def norm_eec162da5149_42 : Norm := ⟨"市人民政府", "与沮漳河流域同级人民政府，协商建立沮漳河流域联席会议机制，协调解决沮漳河流域保护中的重大问题，预防和应对水污染事件，共同做好沮漳河流域保护和发展工作", .require⟩
theorem cases_eec162da5149_42 : Cases norm_eec162da5149_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府及其有关部门应当与沮漳河流域同级人民政府及其有关部门，建立健全沮漳河流域水环境、水资源、水文、气象、自然灾害等监测网络体系，实现信息共享。 -/
def norm_eec162da5149_43 : Norm := ⟨"市人民政府及其有关部门", "与沮漳河流域同级人民政府及其有关部门，建立健全沮漳河流域水环境、水资源、水文、气象、自然灾害等监测网络体系，实现信息共享", .require⟩
theorem cases_eec162da5149_43 : Cases norm_eec162da5149_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府及其有关部门应当与沮漳河流域同级人民政府及其有关部门，建立沮漳河流域协同执法机制，统一执法程序、裁量基准和处罚标准，协商确定执法计划，组织联合调查、协同执法。 -/
def norm_eec162da5149_45 : Norm := ⟨"市人民政府及其有关部门", "与沮漳河流域同级人民政府及其有关部门，建立沮漳河流域协同执法机制，统一执法程序、裁量基准和处罚标准，协商确定执法计划，组织联合调查、协同执法", .require⟩
theorem cases_eec162da5149_45 : Cases norm_eec162da5149_45 .aligned .opposed := obligation _ _

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
-/
/- 原文节选　第七条　市人民政府应当设立革命遗存保护利用专家委员会。 -/
def norm_cf7f1cc76ff7_7 : Norm := ⟨"市人民政府", "设立革命遗存保护利用专家委员会", .require⟩
theorem cases_cf7f1cc76ff7_7 : Cases norm_cf7f1cc76ff7_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当编制本市行政区域内湘鄂西苏区革命遗存保护利用专项规划，并与国土空间规划、历史文化名城保护规划等相衔接。 -/
def norm_cf7f1cc76ff7_10 : Norm := ⟨"市人民政府", "编制本市行政区域内湘鄂西苏区革命遗存保护利用专项规划，并与国土空间规划、历史文化名城保护规划等相衔接", .require⟩
theorem cases_cf7f1cc76ff7_10 : Cases norm_cf7f1cc76ff7_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级文化和旅游部门应当建立革命遗存保护管理制度，与革命遗存保护管理责任人签订革命遗存保护协议，并加强监督管理。 -/
def norm_cf7f1cc76ff7_20 : Norm := ⟨"县级文化和旅游部门", "建立革命遗存保护管理制度，与革命遗存保护管理责任人签订革命遗存保护协议，并加强监督管理", .require⟩
theorem cases_cf7f1cc76ff7_20 : Cases norm_cf7f1cc76ff7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当利用革命遗存开展爱国主义和革命传统教育。 -/
def norm_cf7f1cc76ff7_25 : Norm := ⟨"各级人民政府", "利用革命遗存开展爱国主义和革命传统教育", .require⟩
theorem cases_cf7f1cc76ff7_25 : Cases norm_cf7f1cc76ff7_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当在保证革命遗存安全和不破坏历史风貌的前提下，充分利用革命遗存资源，打造红色旅游品牌，开发、推广红色文化旅游线路、产品和服务。 -/
def norm_cf7f1cc76ff7_26 : Norm := ⟨"各级人民政府", "在保证革命遗存安全和不破坏历史风貌的前提下，充分利用革命遗存资源，打造红色旅游品牌，开发、推广红色文化旅游线路、产品和服务", .require⟩
theorem cases_cf7f1cc76ff7_26 : Cases norm_cf7f1cc76ff7_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当加大革命遗存的宣传推介力度，丰富教育传播方式，利用陈列展览、影像宣传、历史情景再现等方式和现代科技手段，展示革命遗存风貌，增强革命文化传播的互动性和体验性。 -/
def norm_cf7f1cc76ff7_27 : Norm := ⟨"各级人民政府", "加大革命遗存的宣传推介力度，丰富教育传播方式，利用陈列展览、影像宣传、历史情景再现等方式和现代科技手段，展示革命遗存风貌，增强革命文化传播的互动性和体验性", .require⟩
theorem cases_cf7f1cc76ff7_27 : Cases norm_cf7f1cc76ff7_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当加强对革命遗存的研究，收集、梳理、编纂和出版革命遗存相关资料。 -/
def norm_cf7f1cc76ff7_29 : Norm := ⟨"各级人民政府", "加强对革命遗存的研究，收集、梳理、编纂和出版革命遗存相关资料", .require⟩
theorem cases_cf7f1cc76ff7_29 : Cases norm_cf7f1cc76ff7_29 .aligned .opposed := obligation _ _

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
-/
/- 原文节选　第五条　县级以上人民政府应当加强对本行政区域内电动自行车管理工作的领导，建立工作协调机制，保障工作经费，督促有关部门依法履行职责。 -/
def norm_158a42322335_5 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内电动自行车管理工作的领导，建立工作协调机制，保障工作经费，督促有关部门依法履行职责", .require⟩
theorem cases_158a42322335_5 : Cases norm_158a42322335_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　电动自行车行业协会应当加强行业自律，指导、督促会员依法生产经营，协助相关部门做好电动自行车的管理工作。 -/
def norm_158a42322335_7 : Norm := ⟨"电动自行车行业协会", "加强行业自律，指导、督促会员依法生产经营，协助相关部门做好电动自行车的管理工作", .require⟩
theorem cases_158a42322335_7 : Cases norm_158a42322335_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市管理执法部门应当会同有关部门，根据本地实际情况，制定互联网租赁电动自行车调控政策，明确允许投放的区域、投放总量、车辆停放地点以及相关管理要求。 -/
def norm_158a42322335_21 : Norm := ⟨"城市管理执法部门", "会同有关部门，根据本地实际情况，制定互联网租赁电动自行车调控政策，明确允许投放的区域、投放总量、车辆停放地点以及相关管理要求", .require⟩
theorem cases_158a42322335_21 : Cases norm_158a42322335_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及相关部门应当科学规划建设电动自行车停放场地和充电设施。 -/
def norm_158a42322335_23 : Norm := ⟨"县级以上人民政府及相关部门", "科学规划建设电动自行车停放场地和充电设施", .require⟩
theorem cases_158a42322335_23 : Cases norm_158a42322335_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市管理执法部门应当会同公安机关交通管理部门，合理设置电动自行车停放区域，划定停车标志、标线。 -/
def norm_158a42322335_24 : Norm := ⟨"城市管理执法部门", "会同公安机关交通管理部门，合理设置电动自行车停放区域，划定停车标志、标线", .require⟩
theorem cases_158a42322335_24 : Cases norm_158a42322335_24 .aligned .opposed := obligation _ _

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
-/
/- 原文节选　第四条　市人民政府应当加强对长湖流域保护和发展工作的领导，将其纳入国民经济和社会发展规划，所需经费列入财政预算，建立长湖流域保护和发展协调机制，协调解决长湖流域保护和发展中的重大问题。 -/
def norm_da85bf6c716e_4 : Norm := ⟨"市人民政府", "加强对长湖流域保护和发展工作的领导，将其纳入国民经济和社会发展规划，所需经费列入财政预算，建立长湖流域保护和发展协调机制，协调解决长湖流域保护和发展中的重大问题", .require⟩
theorem cases_da85bf6c716e_4 : Cases norm_da85bf6c716e_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当完善长湖流域生态保护补偿机制，依法制定生态保护补偿办法，对按照规定或者约定开展生态环境保护的地区、单位和个人予以补偿。 -/
def norm_da85bf6c716e_7 : Norm := ⟨"市人民政府", "完善长湖流域生态保护补偿机制，依法制定生态保护补偿办法，对按照规定或者约定开展生态环境保护的地区、单位和个人予以补偿", .require⟩
theorem cases_da85bf6c716e_7 : Cases norm_da85bf6c716e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市发展改革主管部门应当会同水行政、生态环境等相关主管部门，编制长湖流域保护和发展规划，报市人民政府批准后实施。 -/
def norm_da85bf6c716e_11 : Norm := ⟨"市发展改革主管部门", "会同水行政、生态环境等相关主管部门，编制长湖流域保护和发展规划，报市人民政府批准后实施", .require⟩
theorem cases_da85bf6c716e_11 : Cases norm_da85bf6c716e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市水行政主管部门应当会同发展改革、交通运输等主管部门编制长湖及其主要入湖河道的岸线保护规划，实行岸线分区管理，强化岸线用途管制和节约集约利用，清除违章建筑，取缔非法码头、水上餐饮船舶等设施，保持长湖及其主要入湖河道岸线自然形态。 -/
def norm_da85bf6c716e_13 : Norm := ⟨"市水行政主管部门", "会同发展改革、交通运输等主管部门编制长湖及其主要入湖河道的岸线保护规划，实行岸线分区管理，强化岸线用途管制和节约集约利用，清除违章建筑，取缔非法码头、水上餐饮船舶等设施，保持长湖及其主要入湖河道岸线自然形态", .require⟩
theorem cases_da85bf6c716e_13 : Cases norm_da85bf6c716e_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市生态环境主管部门应当在长湖流域县级行政区域交界处、主要入湖口设置地表水环境质量监测断面，定期监测并发布监测信息。 -/
def norm_da85bf6c716e_21 : Norm := ⟨"市生态环境主管部门", "在长湖流域县级行政区域交界处、主要入湖口设置地表水环境质量监测断面，定期监测并发布监测信息", .require⟩
theorem cases_da85bf6c716e_21 : Cases norm_da85bf6c716e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当制定农药、化肥等农业投入品减量计划和农业废弃物资源化利用目标，分解至区人民政府和纪南生态文化旅游区管理委员会。 -/
def norm_da85bf6c716e_25 : Norm := ⟨"市人民政府", "制定农药、化肥等农业投入品减量计划和农业废弃物资源化利用目标，分解至区人民政府和纪南生态文化旅游区管理委员会", .require⟩
theorem cases_da85bf6c716e_25 : Cases norm_da85bf6c716e_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市长湖生态管理机构应当根据长湖水环境质量保护目标和长湖流域保护专项规划，建立入湖机动船舶准入和总量控制制度。 -/
def norm_da85bf6c716e_28 : Norm := ⟨"市长湖生态管理机构", "根据长湖水环境质量保护目标和长湖流域保护专项规划，建立入湖机动船舶准入和总量控制制度", .require⟩
theorem cases_da85bf6c716e_28 : Cases norm_da85bf6c716e_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当与长湖流域相邻地区人民政府，协商建立长湖流域联席会议机制，协调解决长湖流域自然资源保护和利用、防汛抗旱、水资源调度和配置、项目工程建设、生态保护补偿等重大问题，预防和应对水污染事件，共同做好长湖流域保护和发展工作。 -/
def norm_da85bf6c716e_36 : Norm := ⟨"市人民政府", "与长湖流域相邻地区人民政府，协商建立长湖流域联席会议机制，协调解决长湖流域自然资源保护和利用、防汛抗旱、水资源调度和配置、项目工程建设、生态保护补偿等重大问题，预防和应对水污染事件，共同做好长湖流域保护和发展工作", .require⟩
theorem cases_da85bf6c716e_36 : Cases norm_da85bf6c716e_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府及其有关主管部门应当与长湖流域相邻地区人民政府及其有关主管部门，建立健全长湖流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测，提高监测预警能力，实现信息共享。 -/
def norm_da85bf6c716e_38 : Norm := ⟨"市人民政府及其有关主管部门", "与长湖流域相邻地区人民政府及其有关主管部门，建立健全长湖流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测，提高监测预警能力，实现信息共享", .require⟩
theorem cases_da85bf6c716e_38 : Cases norm_da85bf6c716e_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府及其有关主管部门应当与长湖流域相邻地区人民政府及其有关主管部门，建立长湖流域协同执法机制，统一执法程序、裁量基准和处罚标准，协商确定执法计划，组织联合调查、协同执法。 -/
def norm_da85bf6c716e_39 : Norm := ⟨"市人民政府及其有关主管部门", "与长湖流域相邻地区人民政府及其有关主管部门，建立长湖流域协同执法机制，统一执法程序、裁量基准和处罚标准，协商确定执法计划，组织联合调查、协同执法", .require⟩
theorem cases_da85bf6c716e_39 : Cases norm_da85bf6c716e_39 .aligned .opposed := obligation _ _

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
-/
/- 原文节选　第六条　餐饮服务业行业协会应当充分发挥行业自律、引导、服务的作用，积极宣传餐饮服务业油烟污染防治法律、法规，推广餐饮服务业油烟污染防治先进技术和方法，推动餐饮服务业经营者规范油烟排放行为。 -/
def norm_de020c3de45f_6 : Norm := ⟨"餐饮服务业行业协会", "充分发挥行业自律、引导、服务的作用，积极宣传餐饮服务业油烟污染防治法律、法规，推广餐饮服务业油烟污染防治先进技术和方法，推动餐饮服务业经营者规范油烟排放行为", .require⟩
theorem cases_de020c3de45f_6 : Cases norm_de020c3de45f_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　自然资源和规划主管部门应当在规划审查中落实涉及餐饮服务业油烟污染防治相关管控要求，对新建、改建、扩建具有餐饮服务功能的商业楼、商住综合楼要求建设单位配套设立专用烟道。 -/
def norm_de020c3de45f_9 : Norm := ⟨"自然资源和规划主管部门", "在规划审查中落实涉及餐饮服务业油烟污染防治相关管控要求，对新建、改建、扩建具有餐饮服务功能的商业楼、商住综合楼要求建设单位配套设立专用烟道", .require⟩
theorem cases_de020c3de45f_9 : Cases norm_de020c3de45f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　住房和城乡建设主管部门应当将设立有专用烟道的商业楼、商住综合楼点位信息向社会公布，并向市场监督管理部门共享。 -/
def norm_de020c3de45f_10 : Norm := ⟨"住房和城乡建设主管部门", "将设立有专用烟道的商业楼、商住综合楼点位信息向社会公布，并向市场监督管理部门共享", .require⟩
theorem cases_de020c3de45f_10 : Cases norm_de020c3de45f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　排放油烟的餐饮服务业经营者应当安装与其经营规模、烹制工艺相匹配的油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_de020c3de45f_12 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装与其经营规模、烹制工艺相匹配的油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_de020c3de45f_12 : Cases norm_de020c3de45f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　餐饮服务业经营者应当及时清洗、维护油烟净化设施，如实记录清洗、维护信息，信息保存期限不少于一年。 -/
def norm_de020c3de45f_13 : Norm := ⟨"餐饮服务业经营者", "及时清洗、维护油烟净化设施，如实记录清洗、维护信息，信息保存期限不少于一年", .require⟩
theorem cases_de020c3de45f_13 : Cases norm_de020c3de45f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生态环境主管部门应当建立餐饮服务业油烟在线监测系统，对重点管理区域内的餐饮服务业经营者和重点管理区域外的大、中型餐饮服务业经营者的油烟净化设施安装油烟在线监测设施，实时监督管理其油烟净化设施运行、油烟排放情况，并将监测数据向城市管理部门共享。 -/
def norm_de020c3de45f_15 : Norm := ⟨"生态环境主管部门", "建立餐饮服务业油烟在线监测系统，对重点管理区域内的餐饮服务业经营者和重点管理区域外的大、中型餐饮服务业经营者的油烟净化设施安装油烟在线监测设施，实时监督管理其油烟净化设施运行、油烟排放情况，并将监测数据向城市管理部门共享", .require⟩
theorem cases_de020c3de45f_15 : Cases norm_de020c3de45f_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty

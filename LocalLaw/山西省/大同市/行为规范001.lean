import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
-/
/- 原文节选　第十六条　代表应当围绕本乡、镇政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，对乡、镇人民代表大会、乡、镇人民政府和其他机关和组织的工作提出建议、批评和意见。 -/
def norm_5b8472ceeae1_16 : Norm := ⟨"代表", "围绕本乡、镇政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，对乡、镇人民代表大会、乡、镇人民政府和其他机关和组织的工作提出建议、批评和意见", .require⟩
theorem cases_5b8472ceeae1_16 : Cases norm_5b8472ceeae1_16 .aligned .opposed := obligation _ _

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
-/
/- 原文节选　第二条　市人民代表大会常务委员会（以下简称市人大常委会）任免国家机关工作人员应当坚持中国共产党的领导，充分发扬民主，严格依法办事。 -/
def norm_9fe493ce44e8_2 : Norm := ⟨"市人民代表大会常务委员会（以下简称市人大常委会）任免国家机关工作人员", "坚持中国共产党的领导，充分发扬民主，严格依法办事", .require⟩
theorem cases_9fe493ce44e8_2 : Cases norm_9fe493ce44e8_2 .aligned .opposed := obligation _ _

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
-/
/- 原文节选　第六十二条　调查委员会应当向代表大会提出调查报告。 -/
def norm_c1021ec9d121_62 : Norm := ⟨"调查委员会", "向代表大会提出调查报告", .require⟩
theorem cases_c1021ec9d121_62 : Cases norm_c1021ec9d121_62 .aligned .opposed := obligation _ _

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
-/
/- 原文节选　第十四条　排水与污水处理主管部门应当对排水户排放的污水水质、水量进行监测，并建立排水监测档案。 -/
def norm_81893798a640_14 : Norm := ⟨"排水与污水处理主管部门", "对排水户排放的污水水质、水量进行监测，并建立排水监测档案", .require⟩
theorem cases_81893798a640_14 : Cases norm_81893798a640_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生态环境部门应当依法对污水处理设施的出水水质和水量进行监督检查。 -/
def norm_81893798a640_20 : Norm := ⟨"生态环境部门", "依法对污水处理设施的出水水质和水量进行监督检查", .require⟩
theorem cases_81893798a640_20 : Cases norm_81893798a640_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　运营单位不得擅自停止设施运行。 -/
def norm_81893798a640_22 : Norm := ⟨"运营单位", "擅自停止设施运行", .forbid⟩
theorem cases_81893798a640_22 : Cases norm_81893798a640_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　运营单位应当制定本单位的应急预案，配备必要的抢险装备、器材，并定期组织演练。 -/
def norm_81893798a640_23 : Norm := ⟨"运营单位", "制定本单位的应急预案，配备必要的抢险装备、器材，并定期组织演练", .require⟩
theorem cases_81893798a640_23 : Cases norm_81893798a640_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　排水户和个人应当按照国家有关规定缴纳污水处理费。 -/
def norm_81893798a640_24 : Norm := ⟨"排水户和个人", "按照国家有关规定缴纳污水处理费", .require⟩
theorem cases_81893798a640_24 : Cases norm_81893798a640_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　排水与污水处理设施的维护运营单位应当制定相应的管理、维修、养护和疏浚制度，按照相关技术规程定期进行维护，保障排水设施的完好、畅通和安全运行。 -/
def norm_81893798a640_30 : Norm := ⟨"排水与污水处理设施的维护运营单位", "制定相应的管理、维修、养护和疏浚制度，按照相关技术规程定期进行维护，保障排水设施的完好、畅通和安全运行", .require⟩
theorem cases_81893798a640_30 : Cases norm_81893798a640_30 .aligned .opposed := obligation _ _

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
-/
/- 原文节选　第七条　市人民政府应当制定大气污染防治科学技术推广政策，鼓励企业与高校、研究机构加强合作，促进大气污染防治技术成果转化。 -/
def norm_6937638dab03_7 : Norm := ⟨"市人民政府", "制定大气污染防治科学技术推广政策，鼓励企业与高校、研究机构加强合作，促进大气污染防治技术成果转化", .require⟩
theorem cases_6937638dab03_7 : Cases norm_6937638dab03_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当根据国家和地方大气环境质量标准、大气污染物排放标准和重点大气污染物排放总量控制指标的要求，研究分析本市大气污染来源及其变化趋势，编制并动态更新大气污染防治规划并组织实施。 -/
def norm_6937638dab03_9 : Norm := ⟨"市人民政府", "根据国家和地方大气环境质量标准、大气污染物排放标准和重点大气污染物排放总量控制指标的要求，研究分析本市大气污染来源及其变化趋势，编制并动态更新大气污染防治规划并组织实施", .require⟩
theorem cases_6937638dab03_9 : Cases norm_6937638dab03_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当根据发展需要保障并适度扩大绿化覆盖率，通过加强生态防护林建设、植被保护、园林绿地建设等多种手段，遏制沙尘天气并实现空气净化。 -/
def norm_6937638dab03_22 : Norm := ⟨"市人民政府", "根据发展需要保障并适度扩大绿化覆盖率，通过加强生态防护林建设、植被保护、园林绿地建设等多种手段，遏制沙尘天气并实现空气净化", .require⟩
theorem cases_6937638dab03_22 : Cases norm_6937638dab03_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　工程建设单位应当将扬尘污染防治费用列入工程造价，制定并公示扬尘污染防治方案，委托监理单位。 -/
def norm_6937638dab03_25 : Norm := ⟨"工程建设单位", "将扬尘污染防治费用列入工程造价，制定并公示扬尘污染防治方案，委托监理单位", .require⟩
theorem cases_6937638dab03_25 : Cases norm_6937638dab03_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市生态环境主管部门应当会同气象主管机构等有关部门，建立重污染天气监测预警机制。 -/
def norm_6937638dab03_29 : Norm := ⟨"市生态环境主管部门", "会同气象主管机构等有关部门，建立重污染天气监测预警机制", .require⟩
theorem cases_6937638dab03_29 : Cases norm_6937638dab03_29 .aligned .opposed := obligation _ _

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
-/
/- 原文节选　第二十条　公安机关应当在依法打击违法犯罪、开展治安防范、处置矛盾纠纷的过程中，加强法治教育和道德教育，维护社会和谐稳定。 -/
def norm_bfb042dda410_20 : Norm := ⟨"公安机关", "在依法打击违法犯罪、开展治安防范、处置矛盾纠纷的过程中，加强法治教育和道德教育，维护社会和谐稳定", .require⟩
theorem cases_bfb042dda410_20 : Cases norm_bfb042dda410_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　卫生主管部门和医疗卫生机构应当加强文明行医、文明就医宣传，加强医务人员职业道德建设，优化服务流程，改善医疗服务，加强医患沟通，维护公平有序的就医环境。 -/
def norm_bfb042dda410_22 : Norm := ⟨"卫生主管部门和医疗卫生机构", "加强文明行医、文明就医宣传，加强医务人员职业道德建设，优化服务流程，改善医疗服务，加强医患沟通，维护公平有序的就医环境", .require⟩
theorem cases_bfb042dda410_22 : Cases norm_bfb042dda410_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　教育部门和各类教育机构应当将文明行为纳入教育、教学内容和学业质量标准，结合自身特点，开展文明校园创建和文明教育实践活动。 -/
def norm_bfb042dda410_24 : Norm := ⟨"教育部门和各类教育机构", "将文明行为纳入教育、教学内容和学业质量标准，结合自身特点，开展文明校园创建和文明教育实践活动", .require⟩
theorem cases_bfb042dda410_24 : Cases norm_bfb042dda410_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　网信主管部门应当加强网络空间治理，净化网络环境，倡导文明上网，推动网络文明建设。 -/
def norm_bfb042dda410_25 : Norm := ⟨"网信主管部门", "加强网络空间治理，净化网络环境，倡导文明上网，推动网络文明建设", .require⟩
theorem cases_bfb042dda410_25 : Cases norm_bfb042dda410_25 .aligned .opposed := obligation _ _

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
-/
/- 原文节选　第三十四条　市人民政府应当依托大同大数据产业园，引进大企业建设大数据创客基地、软件研发基地，支持智慧经济示范企业、示范基地建设，鼓励智慧产业集聚化、规模化发展，引领互联网+新业态融合创新。 -/
def norm_e5835f755be7_34 : Norm := ⟨"市人民政府", "依托大同大数据产业园，引进大企业建设大数据创客基地、软件研发基地，支持智慧经济示范企业、示范基地建设，鼓励智慧产业集聚化、规模化发展，引领互联网+新业态融合创新", .require⟩
theorem cases_e5835f755be7_34 : Cases norm_e5835f755be7_34 .aligned .opposed := obligation _ _

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
-/
/- 原文节选　第十一条　村民委员会应当认真落实村民会议或者村民代表会议作出的决定、决议，并将落实情况报告下次村民会议。 -/
def norm_4fa1d4f2493f_11 : Norm := ⟨"村民委员会", "认真落实村民会议或者村民代表会议作出的决定、决议，并将落实情况报告下次村民会议", .require⟩
theorem cases_4fa1d4f2493f_11 : Cases norm_4fa1d4f2493f_11 .aligned .opposed := obligation _ _

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
-/
/- 原文节选　第十一条　实行排污许可管理的企业事业单位和其他生产经营者应当按照有关规定和监测规范对本单位排污情况自行监测，建立监测数据档案，保存原始监测记录，对监测数据的真实性和准确性负责，并向社会公开。 -/
def norm_e3b261dde8e6_11 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照有关规定和监测规范对本单位排污情况自行监测，建立监测数据档案，保存原始监测记录，对监测数据的真实性和准确性负责，并向社会公开", .require⟩
theorem cases_e3b261dde8e6_11 : Cases norm_e3b261dde8e6_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县（区）人民政府应当划定畜禽养殖的禁养区、限养区和适养区。 -/
def norm_e3b261dde8e6_30 : Norm := ⟨"县（区）人民政府", "划定畜禽养殖的禁养区、限养区和适养区", .require⟩
theorem cases_e3b261dde8e6_30 : Cases norm_e3b261dde8e6_30 .aligned .opposed := obligation _ _

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
-/
/- 原文节选　第七条　各级人民政府应当加强对预防和制止家庭暴力工作的组织领导，并在工作经费上予以保障。 -/
def norm_2efcf87bd8c9_7 : Norm := ⟨"各级人民政府", "加强对预防和制止家庭暴力工作的组织领导，并在工作经费上予以保障", .require⟩
theorem cases_2efcf87bd8c9_7 : Cases norm_2efcf87bd8c9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　司法行政部门应当监督、指导法律援助机构、法律服务机构及其从业人员，为符合条件的家庭暴力受害人提供法律援助和法律服务。 -/
def norm_2efcf87bd8c9_18 : Norm := ⟨"司法行政部门", "监督、指导法律援助机构、法律服务机构及其从业人员，为符合条件的家庭暴力受害人提供法律援助和法律服务", .require⟩
theorem cases_2efcf87bd8c9_18 : Cases norm_2efcf87bd8c9_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　民政部门应当建立或者指定救助场所，为家庭暴力受害人提供临时紧急救助。 -/
def norm_2efcf87bd8c9_19 : Norm := ⟨"民政部门", "建立或者指定救助场所，为家庭暴力受害人提供临时紧急救助", .require⟩
theorem cases_2efcf87bd8c9_19 : Cases norm_2efcf87bd8c9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当对在预防和制止家庭暴力工作中做出显著成绩的单位和个人给予表彰、奖励。 -/
def norm_2efcf87bd8c9_26 : Norm := ⟨"各级人民政府", "对在预防和制止家庭暴力工作中做出显著成绩的单位和个人给予表彰、奖励", .require⟩
theorem cases_2efcf87bd8c9_26 : Cases norm_2efcf87bd8c9_26 .aligned .opposed := obligation _ _

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
-/
/- 原文节选　第四条　市人民政府应当加强对云冈石窟保护工作的领导，将云冈石窟保护纳入本级国民经济和社会发展规划，将所需经费纳入财政预算，强化保护机构和人才队伍建设。 -/
def norm_200a2db448db_4 : Norm := ⟨"市人民政府", "加强对云冈石窟保护工作的领导，将云冈石窟保护纳入本级国民经济和社会发展规划，将所需经费纳入财政预算，强化保护机构和人才队伍建设", .require⟩
theorem cases_200a2db448db_4 : Cases norm_200a2db448db_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　云冈石窟保护管理机构应当根据《云冈石窟保护总体规划》制定年度保护计划并组织实施，同时报省、市文物主管部门备案。 -/
def norm_200a2db448db_7 : Norm := ⟨"云冈石窟保护管理机构", "根据《云冈石窟保护总体规划》制定年度保护计划并组织实施，同时报省、市文物主管部门备案", .require⟩
theorem cases_200a2db448db_7 : Cases norm_200a2db448db_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当在保护范围内设置世界文化遗产、全国重点文物保护单位等保护标志和保护范围界碑。 -/
def norm_200a2db448db_12 : Norm := ⟨"市人民政府", "在保护范围内设置世界文化遗产、全国重点文物保护单位等保护标志和保护范围界碑", .require⟩
theorem cases_200a2db448db_12 : Cases norm_200a2db448db_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　云冈石窟保护管理机构应当加强云冈石窟日常保养维护以及馆藏文物的修复工作。 -/
def norm_200a2db448db_17 : Norm := ⟨"云冈石窟保护管理机构", "加强云冈石窟日常保养维护以及馆藏文物的修复工作", .require⟩
theorem cases_200a2db448db_17 : Cases norm_200a2db448db_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　云冈石窟保护管理机构应当制定安全管理制度，配备防火、防盗、防破坏、防雷击、防汛以及反恐等器材和设施。 -/
def norm_200a2db448db_20 : Norm := ⟨"云冈石窟保护管理机构", "制定安全管理制度，配备防火、防盗、防破坏、防雷击、防汛以及反恐等器材和设施", .require⟩
theorem cases_200a2db448db_20 : Cases norm_200a2db448db_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　云冈石窟保护管理机构应当对云冈石窟保护范围内的山形水系、林木植被等进行数字信息记录，并采取有效措施保持和改善生态。 -/
def norm_200a2db448db_21 : Norm := ⟨"云冈石窟保护管理机构", "对云冈石窟保护范围内的山形水系、林木植被等进行数字信息记录，并采取有效措施保持和改善生态", .require⟩
theorem cases_200a2db448db_21 : Cases norm_200a2db448db_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　云冈石窟保护管理机构应当加强云冈石窟历史、艺术、科学、社会、文化价值的研究和宣传，推动云冈学构建。 -/
def norm_200a2db448db_25 : Norm := ⟨"云冈石窟保护管理机构", "加强云冈石窟历史、艺术、科学、社会、文化价值的研究和宣传，推动云冈学构建", .require⟩
theorem cases_200a2db448db_25 : Cases norm_200a2db448db_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　云冈石窟保护管理机构应当加强同国内外有关科研单位交流与合作，开展石窟水害、风化、裂隙等病害防治项目的科学研究。 -/
def norm_200a2db448db_26 : Norm := ⟨"云冈石窟保护管理机构", "加强同国内外有关科研单位交流与合作，开展石窟水害、风化、裂隙等病害防治项目的科学研究", .require⟩
theorem cases_200a2db448db_26 : Cases norm_200a2db448db_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　云冈石窟保护管理机构应当加强文物展陈工作，丰富展陈手段，提高展陈水平、效果和社会影响力，弘扬云冈文化艺术。 -/
def norm_200a2db448db_29 : Norm := ⟨"云冈石窟保护管理机构", "加强文物展陈工作，丰富展陈手段，提高展陈水平、效果和社会影响力，弘扬云冈文化艺术", .require⟩
theorem cases_200a2db448db_29 : Cases norm_200a2db448db_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　云冈石窟保护管理机构应当根据云冈石窟保护的需要，科学核定和控制游客承载量，确保文物和参观者的安全。 -/
def norm_200a2db448db_30 : Norm := ⟨"云冈石窟保护管理机构", "根据云冈石窟保护的需要，科学核定和控制游客承载量，确保文物和参观者的安全", .require⟩
theorem cases_200a2db448db_30 : Cases norm_200a2db448db_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　云冈石窟保护管理机构应当加强对专职讲解人员的培训，为游客提供优质服务。 -/
def norm_200a2db448db_31 : Norm := ⟨"云冈石窟保护管理机构", "加强对专职讲解人员的培训，为游客提供优质服务", .require⟩
theorem cases_200a2db448db_31 : Cases norm_200a2db448db_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　云冈石窟保护管理机构应当在公安机关交通管理部门的指导下，对云冈石窟景区内道路交通进行管理。 -/
def norm_200a2db448db_35 : Norm := ⟨"云冈石窟保护管理机构", "在公安机关交通管理部门的指导下，对云冈石窟景区内道路交通进行管理", .require⟩
theorem cases_200a2db448db_35 : Cases norm_200a2db448db_35 .aligned .opposed := obligation _ _

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
-/
/- 原文节选　第五条　市人民政府及其有关部门应当加强对大同土林保护和利用的监督指导。 -/
def norm_441f4910760c_5 : Norm := ⟨"市人民政府及其有关部门", "加强对大同土林保护和利用的监督指导", .require⟩
theorem cases_441f4910760c_5 : Cases norm_441f4910760c_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　云州区人民政府应当将大同土林保护和利用纳入国民经济和社会发展规划，统筹协调大同土林的规划、保护、科研、利用等工作，所需经费列入本级财政预算。 -/
def norm_441f4910760c_6 : Norm := ⟨"云州区人民政府", "将大同土林保护和利用纳入国民经济和社会发展规划，统筹协调大同土林的规划、保护、科研、利用等工作，所需经费列入本级财政预算", .require⟩
theorem cases_441f4910760c_6 : Cases norm_441f4910760c_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　云州区人民政府应当制定大同土林保护规划和发展规划，确定大同土林保护范围，划定重点保护区和一般保护区，设立碑石、界标，并加强基础设施建设，完善公共服务设施，引导、扶持周边居民发展经济，增加收入。 -/
def norm_441f4910760c_8 : Norm := ⟨"云州区人民政府", "制定大同土林保护规划和发展规划，确定大同土林保护范围，划定重点保护区和一般保护区，设立碑石、界标，并加强基础设施建设，完善公共服务设施，引导、扶持周边居民发展经济，增加收入", .require⟩
theorem cases_441f4910760c_8 : Cases norm_441f4910760c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　云州区人民政府应当加强石板河流域生态治理，采取增加林地、草地和湿地面积等综合措施，标本兼治，提高流域生态环境承载能力，防止因水土流失造成大同土林地貌景观的破坏。 -/
def norm_441f4910760c_16 : Norm := ⟨"云州区人民政府", "加强石板河流域生态治理，采取增加林地、草地和湿地面积等综合措施，标本兼治，提高流域生态环境承载能力，防止因水土流失造成大同土林地貌景观的破坏", .require⟩
theorem cases_441f4910760c_16 : Cases norm_441f4910760c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　大同土林管理机构应当建立健全安全管理、监测、预警制度，制定自然灾害等突发事件的应急预案，制定疏导游客的具体方案，并按规定组织演练。 -/
def norm_441f4910760c_17 : Norm := ⟨"大同土林管理机构", "建立健全安全管理、监测、预警制度，制定自然灾害等突发事件的应急预案，制定疏导游客的具体方案，并按规定组织演练", .require⟩
theorem cases_441f4910760c_17 : Cases norm_441f4910760c_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　大同土林管理机构应当合理划定游览区域，科学确定游客容量和游览路线，设置路标路牌、公共服务、地质科普和安全警示等标志。 -/
def norm_441f4910760c_18 : Norm := ⟨"大同土林管理机构", "合理划定游览区域，科学确定游客容量和游览路线，设置路标路牌、公共服务、地质科普和安全警示等标志", .require⟩
theorem cases_441f4910760c_18 : Cases norm_441f4910760c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　云州区人民政府应当组织有关部门，加强对大同土林保护范围内的公共卫生、安全生产、服务质量和环境保护等工作的监督、检查。 -/
def norm_441f4910760c_22 : Norm := ⟨"云州区人民政府", "组织有关部门，加强对大同土林保护范围内的公共卫生、安全生产、服务质量和环境保护等工作的监督、检查", .require⟩
theorem cases_441f4910760c_22 : Cases norm_441f4910760c_22 .aligned .opposed := obligation _ _

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
-/
/- 原文节选　第二十条　市人民政府应当于每年6月，将上一年度的本级决算草案提请市人民代表大会常务委员会审查和批准。 -/
def norm_d204bd00ac2f_20 : Norm := ⟨"市人民政府", "于每年6月，将上一年度的本级决算草案提请市人民代表大会常务委员会审查和批准", .require⟩
theorem cases_d204bd00ac2f_20 : Cases norm_d204bd00ac2f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当在每年8月，向市人民代表大会常务委员会报告本年度上半年国民经济和社会发展计划、预算的执行情况。 -/
def norm_d204bd00ac2f_21 : Norm := ⟨"市人民政府", "在每年8月，向市人民代表大会常务委员会报告本年度上半年国民经济和社会发展计划、预算的执行情况", .require⟩
theorem cases_d204bd00ac2f_21 : Cases norm_d204bd00ac2f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当在市人民代表大会常务委员会审议的二十日前，向市人民代表大会常务委员会提交计划调整方案和关于计划调整方案的报告。 -/
def norm_d204bd00ac2f_23 : Norm := ⟨"市人民政府", "在市人民代表大会常务委员会审议的二十日前，向市人民代表大会常务委员会提交计划调整方案和关于计划调整方案的报告", .require⟩
theorem cases_d204bd00ac2f_23 : Cases norm_d204bd00ac2f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当在市人民代表大会常务委员会审议的二十日前，向市人民代表大会常务委员会提交预算部分变更方案和关于预算部分变更方案的报告，包括对市本级预算的调整、重要支出科目的调减、超收收入的安排等。 -/
def norm_d204bd00ac2f_24 : Norm := ⟨"市人民政府", "在市人民代表大会常务委员会审议的二十日前，向市人民代表大会常务委员会提交预算部分变更方案和关于预算部分变更方案的报告，包括对市本级预算的调整、重要支出科目的调减、超收收入的安排等", .require⟩
theorem cases_d204bd00ac2f_24 : Cases norm_d204bd00ac2f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当严格执行市人民代表大会批准的预算，严格控制不同科目之间的资金调剂。 -/
def norm_d204bd00ac2f_25 : Norm := ⟨"市人民政府", "严格执行市人民代表大会批准的预算，严格控制不同科目之间的资金调剂", .require⟩
theorem cases_d204bd00ac2f_25 : Cases norm_d204bd00ac2f_25 .aligned .opposed := obligation _ _

/- 原文节选　第八十一条　市人民代表大会常务委员会应当将公开的监督信息，通过报刊、广播、电视以及相关网站等便于公众知晓的方式公开。 -/
def norm_d204bd00ac2f_81 : Norm := ⟨"市人民代表大会常务委员会", "将公开的监督信息，通过报刊、广播、电视以及相关网站等便于公众知晓的方式公开", .require⟩
theorem cases_d204bd00ac2f_81 : Cases norm_d204bd00ac2f_81 .aligned .opposed := obligation _ _

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
-/
/- 原文节选　第三十七条　出席会议的常务委员会组成人员应当参加表决。 -/
def norm_37b178b023ed_37 : Norm := ⟨"出席会议的常务委员会组成人员", "参加表决", .require⟩
theorem cases_37b178b023ed_37 : Cases norm_37b178b023ed_37 .aligned .opposed := obligation _ _

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
-/
/- 原文节选　第三条　代表应当深入实际，调查研究，广泛征求各方面的意见，在认真准备并充分酝酿的基础上提出代表议案，质询案，建议、批评和意见。 -/
def norm_d7a4c312e6e7_3 : Norm := ⟨"代表", "深入实际，调查研究，广泛征求各方面的意见，在认真准备并充分酝酿的基础上提出代表议案，质询案，建议、批评和意见", .require⟩
theorem cases_d7a4c312e6e7_3 : Cases norm_d7a4c312e6e7_3 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　代表应当围绕本市改革发展稳定的大局，政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，对市人民代表大会及其常务委员会、市人民政府及其部门、市中级人民法院、市人民检察院和其他机关、组织的工作提出建议、批评和意见。 -/
def norm_d7a4c312e6e7_31 : Norm := ⟨"代表", "围绕本市改革发展稳定的大局，政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，对市人民代表大会及其常务委员会、市人民政府及其部门、市中级人民法院、市人民检察院和其他机关、组织的工作提出建议、批评和意见", .require⟩
theorem cases_d7a4c312e6e7_31 : Cases norm_d7a4c312e6e7_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　代表应当通过视察、专题调研和代表小组活动等，加强与人民群众的联系，听取和反映人民群众的意愿和要求，在深入调查研究的基础上，依法提出建议、批评和意见。 -/
def norm_d7a4c312e6e7_32 : Norm := ⟨"代表", "通过视察、专题调研和代表小组活动等，加强与人民群众的联系，听取和反映人民群众的意愿和要求，在深入调查研究的基础上，依法提出建议、批评和意见", .require⟩
theorem cases_d7a4c312e6e7_32 : Cases norm_d7a4c312e6e7_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民代表常务委员会有关工作机构应当加强与承办单位和相关代表联系，督促代表建议、批评和意见办理工作的落实。 -/
def norm_d7a4c312e6e7_43 : Norm := ⟨"市人民代表常务委员会有关工作机构", "加强与承办单位和相关代表联系，督促代表建议、批评和意见办理工作的落实", .require⟩
theorem cases_d7a4c312e6e7_43 : Cases norm_d7a4c312e6e7_43 .aligned .opposed := obligation _ _

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
-/
/- 原文节选　第十条　协商代表应当真实反映本方意愿，维护本方合法权益，接受本方人员的询问和监督。 -/
def norm_2c095083ca06_10 : Norm := ⟨"协商代表", "真实反映本方意愿，维护本方合法权益，接受本方人员的询问和监督", .require⟩
theorem cases_2c095083ca06_10 : Cases norm_2c095083ca06_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　企业应当保证协商代表履行职责的必要条件，协商代表因履行代表职责而占用工作时间，其工资和其他待遇不受影响。 -/
def norm_2c095083ca06_11 : Norm := ⟨"企业", "保证协商代表履行职责的必要条件，协商代表因履行代表职责而占用工作时间，其工资和其他待遇不受影响", .require⟩
theorem cases_2c095083ca06_11 : Cases norm_2c095083ca06_11 .aligned .opposed := obligation _ _

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
-/
/- 原文节选　第二十八条　市人民政府文物主管部门应当促进博物馆行业组织建设，指导监督行业组织开展活动。 -/
def norm_40e50f5f2d1b_28 : Norm := ⟨"市人民政府文物主管部门", "促进博物馆行业组织建设，指导监督行业组织开展活动", .require⟩
theorem cases_40e50f5f2d1b_28 : Cases norm_40e50f5f2d1b_28 .aligned .opposed := obligation _ _

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
-/
/- 原文节选　第二十条　市城市管理部门应当会同市商务、公安等部门制定《市政公用废旧金属物资目录》，确定本市市政公用废旧金属物资的种类，并向社会公布。 -/
def norm_b32ac3500a45_20 : Norm := ⟨"市城市管理部门", "会同市商务、公安等部门制定《市政公用废旧金属物资目录》，确定本市市政公用废旧金属物资的种类，并向社会公布", .require⟩
theorem cases_b32ac3500a45_20 : Cases norm_b32ac3500a45_20 .aligned .opposed := obligation _ _

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
-/
/- 原文节选　第十一条　乡（镇）人民政府应当确定一名负责人具体负责本行政区域内的乡、村公路养护管理工作。 -/
def norm_fdc9dd0261d6_11 : Norm := ⟨"乡（镇）人民政府", "确定一名负责人具体负责本行政区域内的乡、村公路养护管理工作", .require⟩
theorem cases_fdc9dd0261d6_11 : Cases norm_fdc9dd0261d6_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　乡（镇）人民政府和村民委员会应当将农村公路养护资金使用情况，向公路沿线乡（镇）、村定期进行公示，加强资金使用的社会监督。 -/
def norm_fdc9dd0261d6_22 : Norm := ⟨"乡（镇）人民政府和村民委员会", "将农村公路养护资金使用情况，向公路沿线乡（镇）、村定期进行公示，加强资金使用的社会监督", .require⟩
theorem cases_fdc9dd0261d6_22 : Cases norm_fdc9dd0261d6_22 .aligned .opposed := obligation _ _

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
-/
/- 原文节选　第十六条　市人民政府住房和城乡建设主管部门应当加强全市农村自建房屋建设技术指导。 -/
def norm_ffef50bce652_16 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "加强全市农村自建房屋建设技术指导", .require⟩
theorem cases_ffef50bce652_16 : Cases norm_ffef50bce652_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县（区）人民政府住房和城乡建设主管部门应当免费对建筑工匠进行技能和安全生产培训，发放培训合格证书，并建立农村建筑工匠名录。 -/
def norm_ffef50bce652_18 : Norm := ⟨"县（区）人民政府住房和城乡建设主管部门", "免费对建筑工匠进行技能和安全生产培训，发放培训合格证书，并建立农村建筑工匠名录", .require⟩
theorem cases_ffef50bce652_18 : Cases norm_ffef50bce652_18 .aligned .opposed := obligation _ _

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
-/
/- 原文节选　第五条　市人民政府应当加强对地下空间规划管理工作的领导，建立综合协调机制，协调解决地下空间规划管理中的重大事项。 -/
def norm_d8950c058a24_5 : Norm := ⟨"市人民政府", "加强对地下空间规划管理工作的领导，建立综合协调机制，协调解决地下空间规划管理中的重大事项", .require⟩
theorem cases_d8950c058a24_5 : Cases norm_d8950c058a24_5 .aligned .opposed := obligation _ _

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
-/
/- 原文节选　第四十八条　市人民代表大会常务委员会应当在每届常务委员会任期第一年的六个月内制定本届五年立法规划，在每年的第四季度制定下年度立法计划。 -/
def norm_96651660d287_48 : Norm := ⟨"市人民代表大会常务委员会", "在每届常务委员会任期第一年的六个月内制定本届五年立法规划，在每年的第四季度制定下年度立法计划", .require⟩
theorem cases_96651660d287_48 : Cases norm_96651660d287_48 .aligned .opposed := obligation _ _

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
-/
/- 原文节选　第二十四条　各级人民政府应当根据本地经济社会发展水平，资源环境状况，尊重群众意愿，有计划、分步骤地组织实施城乡规划。 -/
def norm_f61218c63b89_24 : Norm := ⟨"各级人民政府", "根据本地经济社会发展水平，资源环境状况，尊重群众意愿，有计划、分步骤地组织实施城乡规划", .require⟩
theorem cases_f61218c63b89_24 : Cases norm_f61218c63b89_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　城乡规划主管部门应当参与建设项目前期有关可行性论证和审查工作，提供规划意见。 -/
def norm_f61218c63b89_41 : Norm := ⟨"城乡规划主管部门", "参与建设项目前期有关可行性论证和审查工作，提供规划意见", .require⟩
theorem cases_f61218c63b89_41 : Cases norm_f61218c63b89_41 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　各级人民政府应当定期向本级人民代表大会常务委员会或者镇、乡人民代表大会报告城乡规划的实施情况，并接受监督。 -/
def norm_f61218c63b89_70 : Norm := ⟨"各级人民政府", "定期向本级人民代表大会常务委员会或者镇、乡人民代表大会报告城乡规划的实施情况，并接受监督", .require⟩
theorem cases_f61218c63b89_70 : Cases norm_f61218c63b89_70 .aligned .opposed := obligation _ _

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
-/
/- 原文节选　第十九条　二次供水设施的产权人应当与城市自来水供水企业或者自建设施供水企业签订合同，明确双方的权利和义务。 -/
def norm_5134dad0058b_19 : Norm := ⟨"二次供水设施的产权人", "与城市自来水供水企业或者自建设施供水企业签订合同，明确双方的权利和义务", .require⟩
theorem cases_5134dad0058b_19 : Cases norm_5134dad0058b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市供水企业应当向最终用户收费。 -/
def norm_5134dad0058b_26 : Norm := ⟨"城市供水企业", "向最终用户收费", .require⟩
theorem cases_5134dad0058b_26 : Cases norm_5134dad0058b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市供水企业应当按照价格主管部门确定的水价标准收费，使用统一的收费凭证。 -/
def norm_5134dad0058b_27 : Norm := ⟨"城市供水企业", "按照价格主管部门确定的水价标准收费，使用统一的收费凭证", .require⟩
theorem cases_5134dad0058b_27 : Cases norm_5134dad0058b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　用水单位和个人应当依照计量指数和水价标准按月缴纳水费。 -/
def norm_5134dad0058b_28 : Norm := ⟨"用水单位和个人", "依照计量指数和水价标准按月缴纳水费", .require⟩
theorem cases_5134dad0058b_28 : Cases norm_5134dad0058b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市自来水供水企业和自建设施供水的企业应当定期检查维修其管理的取水口、泵站、井群、输配水管网及附属设施、净配水厂、加压设备、结算水表等公共供水设施，确保安全运行。 -/
def norm_5134dad0058b_35 : Norm := ⟨"城市自来水供水企业和自建设施供水的企业", "定期检查维修其管理的取水口、泵站、井群、输配水管网及附属设施、净配水厂、加压设备、结算水表等公共供水设施，确保安全运行", .require⟩
theorem cases_5134dad0058b_35 : Cases norm_5134dad0058b_35 .aligned .opposed := obligation _ _

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
-/
/- 原文节选　第十八条　热源单位应当与供热单位签订供用热合同。 -/
def norm_972a537b5bc5_18 : Norm := ⟨"热源单位", "与供热单位签订供用热合同", .require⟩
theorem cases_972a537b5bc5_18 : Cases norm_972a537b5bc5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　供热单位应当建立用户室温抽测制度，定期对用热建筑进行室内测温。 -/
def norm_972a537b5bc5_23 : Norm := ⟨"供热单位", "建立用户室温抽测制度，定期对用热建筑进行室内测温", .require⟩
theorem cases_972a537b5bc5_23 : Cases norm_972a537b5bc5_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供热单位应当建立服务承诺制度，向社会公开服务电话，实行二十四小时值班制度，及时处理和回复用户反映的问题。 -/
def norm_972a537b5bc5_31 : Norm := ⟨"供热单位", "建立服务承诺制度，向社会公开服务电话，实行二十四小时值班制度，及时处理和回复用户反映的问题", .require⟩
theorem cases_972a537b5bc5_31 : Cases norm_972a537b5bc5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　供热单位应当按照市价格主管部门公布的标准收取热费，并出具税务部门统一监制的票据。 -/
def norm_972a537b5bc5_37 : Norm := ⟨"供热单位", "按照市价格主管部门公布的标准收取热费，并出具税务部门统一监制的票据", .require⟩
theorem cases_972a537b5bc5_37 : Cases norm_972a537b5bc5_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　任何单位和个人不得盗窃、损毁或者擅自改装、拆除、移动供热管线、标志、井盖、阀门和仪表等供热设施。 -/
def norm_972a537b5bc5_47 : Norm := ⟨"任何单位和个人", "盗窃、损毁或者擅自改装、拆除、移动供热管线、标志、井盖、阀门和仪表等供热设施", .forbid⟩
theorem cases_972a537b5bc5_47 : Cases norm_972a537b5bc5_47 .opposed .aligned := prohibition _ _

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
-/
/- 原文节选　第八条　市城市管理部门应当建立养犬管理信息系统，并会同公安、农业农村等有关部门，适时向社会公开养犬登记条件、动物诊疗机构、犬只收容留检机构和民间犬只救助机构等信息。 -/
def norm_5432534a8641_8 : Norm := ⟨"市城市管理部门", "建立养犬管理信息系统，并会同公安、农业农村等有关部门，适时向社会公开养犬登记条件、动物诊疗机构、犬只收容留检机构和民间犬只救助机构等信息", .require⟩
theorem cases_5432534a8641_8 : Cases norm_5432534a8641_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　申请养犬登记的个人应当是完全民事行为能力人，在本市有固定住所且是独户居住，每户限养一只。 -/
def norm_5432534a8641_14 : Norm := ⟨"申请养犬登记的个人", "是完全民事行为能力人，在本市有固定住所且是独户居住，每户限养一只", .require⟩
theorem cases_5432534a8641_14 : Cases norm_5432534a8641_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　接收临时寄养犬只的个人应当符合本条例规定的养犬条件，并且寄养的犬只具有养犬登记证。 -/
def norm_5432534a8641_32 : Norm := ⟨"接收临时寄养犬只的个人", "符合本条例规定的养犬条件，并且寄养的犬只具有养犬登记证", .require⟩
theorem cases_5432534a8641_32 : Cases norm_5432534a8641_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　犬只收容留检机构应当建立犬只收容留检档案，记录犬只品种、收容时间、去向等信息，对收容犬只的身份进行查验。 -/
def norm_5432534a8641_39 : Norm := ⟨"犬只收容留检机构", "建立犬只收容留检档案，记录犬只品种、收容时间、去向等信息，对收容犬只的身份进行查验", .require⟩
theorem cases_5432534a8641_39 : Cases norm_5432534a8641_39 .aligned .opposed := obligation _ _

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
-/
/- 原文节选　第十一条　公安机关交通管理部门应当会同城市市容和环境卫生主管部门、住房和城乡建设、交通运输部门，在城市道路两侧和其他公共区域合理划定机动车、非机动车停放泊位。 -/
def norm_c4f271ab3711_11 : Norm := ⟨"公安机关交通管理部门", "会同城市市容和环境卫生主管部门、住房和城乡建设、交通运输部门，在城市道路两侧和其他公共区域合理划定机动车、非机动车停放泊位", .require⟩
theorem cases_c4f271ab3711_11 : Cases norm_c4f271ab3711_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　临街单位应当认真落实责任区域门前五包责任制，实行“包净化、包绿化、包亮化、包美化、包秩序”。 -/
def norm_c4f271ab3711_23 : Norm := ⟨"临街单位", "认真落实责任区域门前五包责任制，实行“包净化、包绿化、包亮化、包美化、包秩序”", .require⟩
theorem cases_c4f271ab3711_23 : Cases norm_c4f271ab3711_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自运输、倾倒和处理生活垃圾、建筑垃圾。 -/
def norm_c4f271ab3711_26 : Norm := ⟨"任何单位和个人", "擅自运输、倾倒和处理生活垃圾、建筑垃圾", .forbid⟩
theorem cases_c4f271ab3711_26 : Cases norm_c4f271ab3711_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　城市工程建设单位应当在开工前，向城市市容和环境卫生主管部门申报建筑垃圾处置计划，交纳建筑垃圾处置费，在指定地点倾倒建筑垃圾。 -/
def norm_c4f271ab3711_27 : Norm := ⟨"城市工程建设单位", "在开工前，向城市市容和环境卫生主管部门申报建筑垃圾处置计划，交纳建筑垃圾处置费，在指定地点倾倒建筑垃圾", .require⟩
theorem cases_c4f271ab3711_27 : Cases norm_c4f271ab3711_27 .aligned .opposed := obligation _ _

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
-/
/- 原文节选　第四条　市人民政府应当把城市绿化作为城市建设的重要组成部分，纳入城市国民经济和社会发展规划，将城市绿化经费列入本级财政预算。 -/
def norm_5b060620975d_4 : Norm := ⟨"市人民政府", "把城市绿化作为城市建设的重要组成部分，纳入城市国民经济和社会发展规划，将城市绿化经费列入本级财政预算", .require⟩
theorem cases_5b060620975d_4 : Cases norm_5b060620975d_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织规划和自然资源、城市绿化主管部门，依据国土空间总体规划编制城市绿化规划。 -/
def norm_5b060620975d_9 : Norm := ⟨"市人民政府", "组织规划和自然资源、城市绿化主管部门，依据国土空间总体规划编制城市绿化规划", .require⟩
theorem cases_5b060620975d_9 : Cases norm_5b060620975d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自改变绿化规划、绿地性质和划定的绿线，或者改变、破坏绿化规划用地的地形、地貌、水体和植被。 -/
def norm_5b060620975d_18 : Norm := ⟨"任何单位和个人", "擅自改变绿化规划、绿地性质和划定的绿线，或者改变、破坏绿化规划用地的地形、地貌、水体和植被", .forbid⟩
theorem cases_5b060620975d_18 : Cases norm_5b060620975d_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　市人民政府城市绿化主管部门应当建立健全植物疫情监测预警预防控制体系，编制绿化防灾应急预案，加强绿化植物的病虫害防控。 -/
def norm_5b060620975d_19 : Norm := ⟨"市人民政府城市绿化主管部门", "建立健全植物疫情监测预警预防控制体系，编制绿化防灾应急预案，加强绿化植物的病虫害防控", .require⟩
theorem cases_5b060620975d_19 : Cases norm_5b060620975d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市绿化主管部门应当对城市的古树名木建立档案，设立标志，加强监管，进行重点保护。 -/
def norm_5b060620975d_23 : Norm := ⟨"城市绿化主管部门", "对城市的古树名木建立档案，设立标志，加强监管，进行重点保护", .require⟩
theorem cases_5b060620975d_23 : Cases norm_5b060620975d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自砍伐、移植、非正常修剪城市树木。 -/
def norm_5b060620975d_24 : Norm := ⟨"任何单位和个人", "擅自砍伐、移植、非正常修剪城市树木", .forbid⟩
theorem cases_5b060620975d_24 : Cases norm_5b060620975d_24 .opposed .aligned := prohibition _ _

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
-/
/- 原文节选　第四条　各级人民政府应当加强对城市节约用水工作的领导，把城市节约用水纳入国民经济和社会发展计划。 -/
def norm_f0669015943f_4 : Norm := ⟨"各级人民政府", "加强对城市节约用水工作的领导，把城市节约用水纳入国民经济和社会发展计划", .require⟩
theorem cases_f0669015943f_4 : Cases norm_f0669015943f_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市城市节约用水行政主管部门应当依据省政府公布的行业综合用水定额，结合本市实际，加强对行业综合用水定额和单项用水定额的管理。 -/
def norm_f0669015943f_11 : Norm := ⟨"市城市节约用水行政主管部门", "依据省政府公布的行业综合用水定额，结合本市实际，加强对行业综合用水定额和单项用水定额的管理", .require⟩
theorem cases_f0669015943f_11 : Cases norm_f0669015943f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　用水单位应当向市城市节约用水行政主管部门申请办理用水计划。 -/
def norm_f0669015943f_13 : Norm := ⟨"用水单位", "向市城市节约用水行政主管部门申请办理用水计划", .require⟩
theorem cases_f0669015943f_13 : Cases norm_f0669015943f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　有关行业行政主管部门和用水单位应当制定本行业和本单位的节约用水发展规划和节约用水年度计划，经市城市节约用水行政主管部门审定后组织实施。 -/
def norm_f0669015943f_19 : Norm := ⟨"有关行业行政主管部门和用水单位", "制定本行业和本单位的节约用水发展规划和节约用水年度计划，经市城市节约用水行政主管部门审定后组织实施", .require⟩
theorem cases_f0669015943f_19 : Cases norm_f0669015943f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　用水单位应当加强本单位的节约用水管理工作，确定专门机构或者人员具体负责本单位的节约用水工作。 -/
def norm_f0669015943f_20 : Norm := ⟨"用水单位", "加强本单位的节约用水管理工作，确定专门机构或者人员具体负责本单位的节约用水工作", .require⟩
theorem cases_f0669015943f_20 : Cases norm_f0669015943f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　用水单位应当按照规定使用、维护、更新改造节约用水设施，保证节约用水设施的正常运行。 -/
def norm_f0669015943f_21 : Norm := ⟨"用水单位", "按照规定使用、维护、更新改造节约用水设施，保证节约用水设施的正常运行", .require⟩
theorem cases_f0669015943f_21 : Cases norm_f0669015943f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　用水单位和个人应当安装使用质量合格的节水型用水设备和器具。 -/
def norm_f0669015943f_22 : Norm := ⟨"用水单位和个人", "安装使用质量合格的节水型用水设备和器具", .require⟩
theorem cases_f0669015943f_22 : Cases norm_f0669015943f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市供水企业和用水单位应当做好供水设施的养护、维修、管理工作，减少水的漏损量。 -/
def norm_f0669015943f_29 : Norm := ⟨"城市供水企业和用水单位", "做好供水设施的养护、维修、管理工作，减少水的漏损量", .require⟩
theorem cases_f0669015943f_29 : Cases norm_f0669015943f_29 .aligned .opposed := obligation _ _

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
-/
/- 原文节选　第三条　各级人民政府应当加强学校环境保护的领导工作，加强对学校环境的综合治理，创建优美、安全、文明、整洁的教学环境。 -/
def norm_ad8cd816021b_3 : Norm := ⟨"各级人民政府", "加强学校环境保护的领导工作，加强对学校环境的综合治理，创建优美、安全、文明、整洁的教学环境", .require⟩
theorem cases_ad8cd816021b_3 : Cases norm_ad8cd816021b_3 .aligned .opposed := obligation _ _

/- 原文节选　第十条　学校应当建立健全安全工作责任制，加强安全知识教育。 -/
def norm_ad8cd816021b_10 : Norm := ⟨"学校", "建立健全安全工作责任制，加强安全知识教育", .require⟩
theorem cases_ad8cd816021b_10 : Cases norm_ad8cd816021b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　学校应当建立健全公共卫生管理制度，加强学生常见病、传染病的防治和食堂、食品卫生管理工作。 -/
def norm_ad8cd816021b_12 : Norm := ⟨"学校", "建立健全公共卫生管理制度，加强学生常见病、传染病的防治和食堂、食品卫生管理工作", .require⟩
theorem cases_ad8cd816021b_12 : Cases norm_ad8cd816021b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得侵占、破坏学校的校舍和场地、设备及其他财产。 -/
def norm_ad8cd816021b_13 : Norm := ⟨"任何单位和个人", "侵占、破坏学校的校舍和场地、设备及其他财产", .forbid⟩
theorem cases_ad8cd816021b_13 : Cases norm_ad8cd816021b_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　学校应当建立安全保卫制度，制定安全防范措施，配备保卫人员，购置消防设备和必要的防护设施。 -/
def norm_ad8cd816021b_18 : Norm := ⟨"学校", "建立安全保卫制度，制定安全防范措施，配备保卫人员，购置消防设备和必要的防护设施", .require⟩
theorem cases_ad8cd816021b_18 : Cases norm_ad8cd816021b_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当加强学校周边环境的建设和治理。 -/
def norm_ad8cd816021b_25 : Norm := ⟨"各级人民政府", "加强学校周边环境的建设和治理", .require⟩
theorem cases_ad8cd816021b_25 : Cases norm_ad8cd816021b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关应当建立学校周边环境治安责任制，加强对学校周边的巡逻，建立与学校经常性的联系制度。 -/
def norm_ad8cd816021b_26 : Norm := ⟨"公安机关", "建立学校周边环境治安责任制，加强对学校周边的巡逻，建立与学校经常性的联系制度", .require⟩
theorem cases_ad8cd816021b_26 : Cases norm_ad8cd816021b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何单位和个人不得依靠学校围墙或其他建筑物进行施工和搭建建筑物、构筑物。 -/
def norm_ad8cd816021b_28 : Norm := ⟨"任何单位和个人", "依靠学校围墙或其他建筑物进行施工和搭建建筑物、构筑物", .forbid⟩
theorem cases_ad8cd816021b_28 : Cases norm_ad8cd816021b_28 .opposed .aligned := prohibition _ _

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
-/
/- 原文节选　第三十七条　市政设施主管部门应当加强城市公共停车信息系统建设，推进停车管理的信息化和智能化。 -/
def norm_945a181b61ed_37 : Norm := ⟨"市政设施主管部门", "加强城市公共停车信息系统建设，推进停车管理的信息化和智能化", .require⟩
theorem cases_945a181b61ed_37 : Cases norm_945a181b61ed_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市政设施主管部门应当定期巡查、排查故障隐患，及时维修、更换照明设施，清理或者拆除废弃的照明设施，定期对照明灯具进行清洁，改善照明效果。 -/
def norm_945a181b61ed_43 : Norm := ⟨"市政设施主管部门", "定期巡查、排查故障隐患，及时维修、更换照明设施，清理或者拆除废弃的照明设施，定期对照明灯具进行清洁，改善照明效果", .require⟩
theorem cases_945a181b61ed_43 : Cases norm_945a181b61ed_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　任何单位和个人不得擅自占用、拆除、改动、迁移城市照明设施。 -/
def norm_945a181b61ed_44 : Norm := ⟨"任何单位和个人", "擅自占用、拆除、改动、迁移城市照明设施", .forbid⟩
theorem cases_945a181b61ed_44 : Cases norm_945a181b61ed_44 .opposed .aligned := prohibition _ _

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
-/
/- 原文节选　第十二条　建筑施工企业应当建立健全安全生产责任制度。 -/
def norm_163982b22200_12 : Norm := ⟨"建筑施工企业", "建立健全安全生产责任制度", .require⟩
theorem cases_163982b22200_12 : Cases norm_163982b22200_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建筑施工企业应当根据工程的特点编制施工组织设计，制定施工安全技术措施。 -/
def norm_163982b22200_13 : Norm := ⟨"建筑施工企业", "根据工程的特点编制施工组织设计，制定施工安全技术措施", .require⟩
theorem cases_163982b22200_13 : Cases norm_163982b22200_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建筑施工企业必须严格遵守建筑安全生产标准和规范，采取有效措施，配备必要的应急救援器材、设备，并进行经常性维护、保养，保证正常运转，防止安全生产事故的发生。 -/
def norm_163982b22200_14 : Norm := ⟨"建筑施工企业", "严格遵守建筑安全生产标准和规范，采取有效措施，配备必要的应急救援器材、设备，并进行经常性维护、保养，保证正常运转，防止安全生产事故的发生", .require⟩
theorem cases_163982b22200_14 : Cases norm_163982b22200_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建筑施工企业应当建立健全职工安全生产教育培训制度，保证作业人员具备必要的安全生产知识，熟悉有关的安全生产规章制度和安全操作规程，掌握本岗位的安全操作技能。 -/
def norm_163982b22200_17 : Norm := ⟨"建筑施工企业", "建立健全职工安全生产教育培训制度，保证作业人员具备必要的安全生产知识，熟悉有关的安全生产规章制度和安全操作规程，掌握本岗位的安全操作技能", .require⟩
theorem cases_163982b22200_17 : Cases norm_163982b22200_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　建筑施工企业不得以任何形式与作业人员订立协议，免除或者减轻其对作业人员安全事故伤亡依法应承担的责任。 -/
def norm_163982b22200_21 : Norm := ⟨"建筑施工企业", "以任何形式与作业人员订立协议，免除或者减轻其对作业人员安全事故伤亡依法应承担的责任", .forbid⟩
theorem cases_163982b22200_21 : Cases norm_163982b22200_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　建筑安全生产监督管理人员应当忠于职守，坚持原则，秉公执法。 -/
def norm_163982b22200_31 : Norm := ⟨"建筑安全生产监督管理人员", "忠于职守，坚持原则，秉公执法", .require⟩
theorem cases_163982b22200_31 : Cases norm_163982b22200_31 .aligned .opposed := obligation _ _

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
-/
/- 原文节选　第六条　住房城乡建设主管部门应当提供与建筑节能相关的技术、信息、培训等服务。 -/
def norm_f8c9cf8043e2_6 : Norm := ⟨"住房城乡建设主管部门", "提供与建筑节能相关的技术、信息、培训等服务", .require⟩
theorem cases_f8c9cf8043e2_6 : Cases norm_f8c9cf8043e2_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　设计单位应当按照建筑节能强制性标准进行设计。 -/
def norm_f8c9cf8043e2_17 : Norm := ⟨"设计单位", "按照建筑节能强制性标准进行设计", .require⟩
theorem cases_f8c9cf8043e2_17 : Cases norm_f8c9cf8043e2_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　建设单位应当按照建筑节能强制性标准委托建设项目的设计。 -/
def norm_f8c9cf8043e2_19 : Norm := ⟨"建设单位", "按照建筑节能强制性标准委托建设项目的设计", .require⟩
theorem cases_f8c9cf8043e2_19 : Cases norm_f8c9cf8043e2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　建设工程质量监督机构应当将建筑节能纳入建筑工程质量监管的重要内容，加强对建筑节能工程施工过程的监督检查。 -/
def norm_f8c9cf8043e2_22 : Norm := ⟨"建设工程质量监督机构", "将建筑节能纳入建筑工程质量监管的重要内容，加强对建筑节能工程施工过程的监督检查", .require⟩
theorem cases_f8c9cf8043e2_22 : Cases norm_f8c9cf8043e2_22 .aligned .opposed := obligation _ _

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
-/
/- 原文节选　第七条　市人民政府应当建立健全御河流域生态保护补偿机制，对生态保护、园林绿化、污水和垃圾治理、自然资源征收、移民搬迁、农业清洁生产等事项，制定具体补偿办法。 -/
def norm_d55b51104188_7 : Norm := ⟨"市人民政府", "建立健全御河流域生态保护补偿机制，对生态保护、园林绿化、污水和垃圾治理、自然资源征收、移民搬迁、农业清洁生产等事项，制定具体补偿办法", .require⟩
theorem cases_d55b51104188_7 : Cases norm_d55b51104188_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当对御河干流流经城市中心城区的河段制定专项保护规划，实施重点保护。 -/
def norm_d55b51104188_28 : Norm := ⟨"市人民政府", "对御河干流流经城市中心城区的河段制定专项保护规划，实施重点保护", .require⟩
theorem cases_d55b51104188_28 : Cases norm_d55b51104188_28 .aligned .opposed := obligation _ _

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
-/
/- 原文节选　第十九条　任何单位和个人不得擅自占用、拆除、遮盖或损坏经批准设置的有效期内的户外广告及其附属设施和公共广告栏。 -/
def norm_bb825c5980f3_19 : Norm := ⟨"任何单位和个人", "擅自占用、拆除、遮盖或损坏经批准设置的有效期内的户外广告及其附属设施和公共广告栏", .forbid⟩
theorem cases_bb825c5980f3_19 : Cases norm_bb825c5980f3_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　户外广告管理人员应当遵纪守法，秉公执法。 -/
def norm_bb825c5980f3_25 : Norm := ⟨"户外广告管理人员", "遵纪守法，秉公执法", .require⟩
theorem cases_bb825c5980f3_25 : Cases norm_bb825c5980f3_25 .aligned .opposed := obligation _ _

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
-/
/- 原文节选　第三条　市人民政府应当加强对发展散装水泥和预拌混凝土工作的领导，将发展散装水泥和预拌混凝土纳入本地区国民经济和社会发展计划。 -/
def norm_7eb7bb3d4109_3 : Norm := ⟨"市人民政府", "加强对发展散装水泥和预拌混凝土工作的领导，将发展散装水泥和预拌混凝土纳入本地区国民经济和社会发展计划", .require⟩
theorem cases_7eb7bb3d4109_3 : Cases norm_7eb7bb3d4109_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　散装水泥和预拌混凝土生产企业应当依法取得生产许可证和企业资质证书，并按照核定的经营范围和资质等级从事生产经营活动。 -/
def norm_7eb7bb3d4109_7 : Norm := ⟨"散装水泥和预拌混凝土生产企业", "依法取得生产许可证和企业资质证书，并按照核定的经营范围和资质等级从事生产经营活动", .require⟩
theorem cases_7eb7bb3d4109_7 : Cases norm_7eb7bb3d4109_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　预拌混凝土生产企业和水泥制品生产企业应当全部使用散装水泥。 -/
def norm_7eb7bb3d4109_12 : Norm := ⟨"预拌混凝土生产企业和水泥制品生产企业", "全部使用散装水泥", .require⟩
theorem cases_7eb7bb3d4109_12 : Cases norm_7eb7bb3d4109_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　预拌混凝土使用单位应当使用具有合法资质企业生产的质量合格的预拌混凝土。 -/
def norm_7eb7bb3d4109_15 : Norm := ⟨"预拌混凝土使用单位", "使用具有合法资质企业生产的质量合格的预拌混凝土", .require⟩
theorem cases_7eb7bb3d4109_15 : Cases norm_7eb7bb3d4109_15 .aligned .opposed := obligation _ _

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
-/
/- 原文节选　第四条　市人民政府应当将文瀛湖的保护和管理纳入国民经济和社会发展规划，加强基础设施和文化旅游设施建设，建立保护投入和生态补偿的长效机制，保障经费投入，完善保护和管理。 -/
def norm_49f911ba85e6_4 : Norm := ⟨"市人民政府", "将文瀛湖的保护和管理纳入国民经济和社会发展规划，加强基础设施和文化旅游设施建设，建立保护投入和生态补偿的长效机制，保障经费投入，完善保护和管理", .require⟩
theorem cases_49f911ba85e6_4 : Cases norm_49f911ba85e6_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当组织有关部门编制文瀛湖保护规划和景区规划并组织实施。 -/
def norm_49f911ba85e6_6 : Norm := ⟨"市人民政府", "组织有关部门编制文瀛湖保护规划和景区规划并组织实施", .require⟩
theorem cases_49f911ba85e6_6 : Cases norm_49f911ba85e6_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　文瀛湖景区管理机构应当对景区用于游览观光和服务保障的船舶、车辆实行总量控制。 -/
def norm_49f911ba85e6_18 : Norm := ⟨"文瀛湖景区管理机构", "对景区用于游览观光和服务保障的船舶、车辆实行总量控制", .require⟩
theorem cases_49f911ba85e6_18 : Cases norm_49f911ba85e6_18 .aligned .opposed := obligation _ _

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
-/
/- 原文节选　第六条　旅游行业组织应当完善行业自律制度，发挥服务、监督作用，依法维护旅游者、旅游经营者的合法权益和行业公平竞争秩序。 -/
def norm_6749ea80942f_6 : Norm := ⟨"旅游行业组织", "完善行业自律制度，发挥服务、监督作用，依法维护旅游者、旅游经营者的合法权益和行业公平竞争秩序", .require⟩
theorem cases_6749ea80942f_6 : Cases norm_6749ea80942f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当根据区域性中心城市战略定位、国民经济和社会发展规划，组织编制全市旅游发展规划。 -/
def norm_6749ea80942f_7 : Norm := ⟨"市人民政府", "根据区域性中心城市战略定位、国民经济和社会发展规划，组织编制全市旅游发展规划", .require⟩
theorem cases_6749ea80942f_7 : Cases norm_6749ea80942f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旅游经营者应当对其从业人员进行旅游法律法规教育、职业道德教育、安全教育和业务技能培训。 -/
def norm_6749ea80942f_18 : Norm := ⟨"旅游经营者", "对其从业人员进行旅游法律法规教育、职业道德教育、安全教育和业务技能培训", .require⟩
theorem cases_6749ea80942f_18 : Cases norm_6749ea80942f_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府旅游主管部门应当加强全市旅游业诚信体系建设，建立全市统一的旅游信用信息平台，统一归集旅游经营者的基本信息、警示信息、良好信息和违法信息等信用信息，并向社会公开。 -/
def norm_6749ea80942f_44 : Norm := ⟨"市人民政府旅游主管部门", "加强全市旅游业诚信体系建设，建立全市统一的旅游信用信息平台，统一归集旅游经营者的基本信息、警示信息、良好信息和违法信息等信用信息，并向社会公开", .require⟩
theorem cases_6749ea80942f_44 : Cases norm_6749ea80942f_44 .aligned .opposed := obligation _ _

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
-/
/- 原文节选　第五条　公安机关交通管理部门应当协助生态环境主管部门对机动车排气污染进行监督管理，将有关机动车排气检验结果纳入机动车交通管理的内容。 -/
def norm_cdff58aa8f4d_5 : Norm := ⟨"公安机关交通管理部门", "协助生态环境主管部门对机动车排气污染进行监督管理，将有关机动车排气检验结果纳入机动车交通管理的内容", .require⟩
theorem cases_cdff58aa8f4d_5 : Cases norm_cdff58aa8f4d_5 .aligned .opposed := obligation _ _

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
-/
/- 原文节选　第十二条　村民委员会应当通过召集村民会议，或者村民代表会议、村办媒体等形式，公布村务。 -/
def norm_6b9f14cb7402_12 : Norm := ⟨"村民委员会", "通过召集村民会议，或者村民代表会议、村办媒体等形式，公布村务", .require⟩
theorem cases_6b9f14cb7402_12 : Cases norm_6b9f14cb7402_12 .aligned .opposed := obligation _ _

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
-/
/- 原文节选　第七条　气象主管机构应当会同规划和自然资源等有关部门编制气象设施和探测环境保护专项规划，报本级人民政府批准后依法纳入城乡规划和土地利用总体规划，并组织实施。 -/
def norm_1559e72d6e75_7 : Norm := ⟨"气象主管机构", "会同规划和自然资源等有关部门编制气象设施和探测环境保护专项规划，报本级人民政府批准后依法纳入城乡规划和土地利用总体规划，并组织实施", .require⟩
theorem cases_1559e72d6e75_7 : Cases norm_1559e72d6e75_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　气象主管机构应当在气象设施附近显著位置设立保护标志，标明保护范围和保护要求。 -/
def norm_1559e72d6e75_18 : Norm := ⟨"气象主管机构", "在气象设施附近显著位置设立保护标志，标明保护范围和保护要求", .require⟩
theorem cases_1559e72d6e75_18 : Cases norm_1559e72d6e75_18 .aligned .opposed := obligation _ _

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
-/
/- 原文节选　第六条　市人民政府水行政主管部门应当根据省人民政府批准发布的泉域范围以及重点保护区范围，组织测绘成图，并设立保护标志、建立档案资料。 -/
def norm_0d75c8bb2881_6 : Norm := ⟨"市人民政府水行政主管部门", "根据省人民政府批准发布的泉域范围以及重点保护区范围，组织测绘成图，并设立保护标志、建立档案资料", .require⟩
theorem cases_0d75c8bb2881_6 : Cases norm_0d75c8bb2881_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　水行政主管部门应当会同自然资源、生态环境、住房和城乡建设等有关部门，建立泉域地下水观测网络，开展水位和水质监测工作。 -/
def norm_0d75c8bb2881_17 : Norm := ⟨"水行政主管部门", "会同自然资源、生态环境、住房和城乡建设等有关部门，建立泉域地下水观测网络，开展水位和水质监测工作", .require⟩
theorem cases_0d75c8bb2881_17 : Cases norm_0d75c8bb2881_17 .aligned .opposed := obligation _ _

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
-/
/- 原文节选　第十一条　建设单位应当组织勘察、设计、施工、监理等相关单位，全面落实海绵城市建设技术规范和标准，保障建设工程质量。 -/
def norm_f1fbfd5b9a98_11 : Norm := ⟨"建设单位", "组织勘察、设计、施工、监理等相关单位，全面落实海绵城市建设技术规范和标准，保障建设工程质量", .require⟩
theorem cases_f1fbfd5b9a98_11 : Cases norm_f1fbfd5b9a98_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　施工单位应当遵守海绵城市建设技术规范和标准，对使用的建筑材料、建筑构配件和设备进行检验，确保工程质量。 -/
def norm_f1fbfd5b9a98_13 : Norm := ⟨"施工单位", "遵守海绵城市建设技术规范和标准，对使用的建筑材料、建筑构配件和设备进行检验，确保工程质量", .require⟩
theorem cases_f1fbfd5b9a98_13 : Cases norm_f1fbfd5b9a98_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　监理单位应当依照相关法律法规、海绵城市技术规范和标准、设计文件等实施监理，承担监理责任。 -/
def norm_f1fbfd5b9a98_14 : Norm := ⟨"监理单位", "依照相关法律法规、海绵城市技术规范和标准、设计文件等实施监理，承担监理责任", .require⟩
theorem cases_f1fbfd5b9a98_14 : Cases norm_f1fbfd5b9a98_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　运行维护单位应当建立海绵城市设施维护管理制度和操作规程，对海绵城市设施进行登记，加强日常巡查、维修和养护，利用数字化和信息化监测手段，确保海绵城市设施正常运行。 -/
def norm_f1fbfd5b9a98_20 : Norm := ⟨"运行维护单位", "建立海绵城市设施维护管理制度和操作规程，对海绵城市设施进行登记，加强日常巡查、维修和养护，利用数字化和信息化监测手段，确保海绵城市设施正常运行", .require⟩
theorem cases_f1fbfd5b9a98_20 : Cases norm_f1fbfd5b9a98_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　运行维护单位应当在城市雨水行泄通道、易发生内涝的路段、地下通道等区域设置必要的警示标识、预警系统，制定应急处置措施。 -/
def norm_f1fbfd5b9a98_21 : Norm := ⟨"运行维护单位", "在城市雨水行泄通道、易发生内涝的路段、地下通道等区域设置必要的警示标识、预警系统，制定应急处置措施", .require⟩
theorem cases_f1fbfd5b9a98_21 : Cases norm_f1fbfd5b9a98_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府住房和城乡建设主管部门应当组织建立海绵城市建设专家库，通过购买社会服务方式，开展海绵城市建设技术规范和标准制定、科学研究、专业指导、行业交流培训以及有关技术评审、论证、评估等工作。 -/
def norm_f1fbfd5b9a98_25 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "组织建立海绵城市建设专家库，通过购买社会服务方式，开展海绵城市建设技术规范和标准制定、科学研究、专业指导、行业交流培训以及有关技术评审、论证、评估等工作", .require⟩
theorem cases_f1fbfd5b9a98_25 : Cases norm_f1fbfd5b9a98_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当制定海绵城市建设绩效评价与考核办法，对海绵城市建设效果进行评价与考核。 -/
def norm_f1fbfd5b9a98_26 : Norm := ⟨"市人民政府", "制定海绵城市建设绩效评价与考核办法，对海绵城市建设效果进行评价与考核", .require⟩
theorem cases_f1fbfd5b9a98_26 : Cases norm_f1fbfd5b9a98_26 .aligned .opposed := obligation _ _

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
-/
/- 原文节选　第二十八条　消防救援机构应当对机关、团体、企业、事业等单位履行消防安全职责情况进行监督抽查。 -/
def norm_117594f21418_28 : Norm := ⟨"消防救援机构", "对机关、团体、企业、事业等单位履行消防安全职责情况进行监督抽查", .require⟩
theorem cases_117594f21418_28 : Cases norm_117594f21418_28 .aligned .opposed := obligation _ _

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
-/
/- 原文节选　第十六条　煤炭矿山企业应当在不超过核定生产能力的前提下，根据市场需求调整特殊、稀缺煤种和配焦煤、优质动力煤的产量，保障优煤优价。 -/
def norm_a58592d3c24a_16 : Norm := ⟨"煤炭矿山企业", "在不超过核定生产能力的前提下，根据市场需求调整特殊、稀缺煤种和配焦煤、优质动力煤的产量，保障优煤优价", .require⟩
theorem cases_a58592d3c24a_16 : Cases norm_a58592d3c24a_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　煤炭矿山企业应当逐月或者逐季度对工作面和采区回采率进行自检，每年1月底前向市、县（区）规划和自然资源主管部门报送上年度的自检结果。 -/
def norm_a58592d3c24a_24 : Norm := ⟨"煤炭矿山企业", "逐月或者逐季度对工作面和采区回采率进行自检，每年1月底前向市、县（区）规划和自然资源主管部门报送上年度的自检结果", .require⟩
theorem cases_a58592d3c24a_24 : Cases norm_a58592d3c24a_24 .aligned .opposed := obligation _ _

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
-/
/- 原文节选　第九条　煤炭开采企业应当在规定时间内建设配套的煤炭洗选设施，使煤炭的硫分、灰分含量达到规定标准。 -/
def norm_712ad7bfcee8_9 : Norm := ⟨"煤炭开采企业", "在规定时间内建设配套的煤炭洗选设施，使煤炭的硫分、灰分含量达到规定标准", .require⟩
theorem cases_712ad7bfcee8_9 : Cases norm_712ad7bfcee8_9 .aligned .opposed := obligation _ _

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
-/
/- 原文节选　第三十五条　业主应当根据物业服务合同的约定向物业服务企业交纳物业服务费用。 -/
def norm_e3545483c009_35 : Norm := ⟨"业主", "根据物业服务合同的约定向物业服务企业交纳物业服务费用", .require⟩
theorem cases_e3545483c009_35 : Cases norm_e3545483c009_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　任何单位和个人不得擅自占用物业管理区域内的道路、场地和绿地。 -/
def norm_e3545483c009_43 : Norm := ⟨"任何单位和个人", "擅自占用物业管理区域内的道路、场地和绿地", .forbid⟩
theorem cases_e3545483c009_43 : Cases norm_e3545483c009_43 .opposed .aligned := prohibition _ _

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
-/
/- 原文节选　第七条　县（区）人民政府应当结合经济社会发展实际情况和自然条件，确定农村生活垃圾分类管理模式，按照有关标准科学合理地规划、建设和配置相关设施设备，推进农村生活垃圾就地分类减量和资源回收利用。 -/
def norm_08e395906c66_7 : Norm := ⟨"县（区）人民政府", "结合经济社会发展实际情况和自然条件，确定农村生活垃圾分类管理模式，按照有关标准科学合理地规划、建设和配置相关设施设备，推进农村生活垃圾就地分类减量和资源回收利用", .require⟩
theorem cases_08e395906c66_7 : Cases norm_08e395906c66_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府市容环境卫生主管部门应当会同有关部门，根据国家和省有关规定，按照便民、环保、经济、高效等原则，组织制定建设工程配套生活垃圾分类设施建设规范。 -/
def norm_08e395906c66_15 : Norm := ⟨"市人民政府市容环境卫生主管部门", "会同有关部门，根据国家和省有关规定，按照便民、环保、经济、高效等原则，组织制定建设工程配套生活垃圾分类设施建设规范", .require⟩
theorem cases_08e395906c66_15 : Cases norm_08e395906c66_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得擅自拆除、迁移、改建、停用生活垃圾集中收集、转运、处理设施、场所或者改变其用途。 -/
def norm_08e395906c66_17 : Norm := ⟨"任何单位和个人", "擅自拆除、迁移、改建、停用生活垃圾集中收集、转运、处理设施、场所或者改变其用途", .forbid⟩
theorem cases_08e395906c66_17 : Cases norm_08e395906c66_17 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　县（区）人民政府应当按照区域统筹、共建共享的原则，建立生活垃圾跨区域处理补偿机制和应急联动机制。 -/
def norm_08e395906c66_31 : Norm := ⟨"县（区）人民政府", "按照区域统筹、共建共享的原则，建立生活垃圾跨区域处理补偿机制和应急联动机制", .require⟩
theorem cases_08e395906c66_31 : Cases norm_08e395906c66_31 .aligned .opposed := obligation _ _

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
-/
/- 原文节选　第十四条　公安机关交通管理部门应当合理设置电动车牌证办理网点，将办理时间、地点、条件、程序等事项向社会公布。 -/
def norm_e5991f501558_14 : Norm := ⟨"公安机关交通管理部门", "合理设置电动车牌证办理网点，将办理时间、地点、条件、程序等事项向社会公布", .require⟩
theorem cases_e5991f501558_14 : Cases norm_e5991f501558_14 .aligned .opposed := obligation _ _

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
-/
/- 原文节选　第七条　电梯制造单位应当保证电梯的质量、安全性能和能效指标符合安全技术规范的要求，并对其生产的电梯安全性能负责。 -/
def norm_939d1fcd30ea_7 : Norm := ⟨"电梯制造单位", "保证电梯的质量、安全性能和能效指标符合安全技术规范的要求，并对其生产的电梯安全性能负责", .require⟩
theorem cases_939d1fcd30ea_7 : Cases norm_939d1fcd30ea_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　电梯使用单位应当配备安全管理负责人和电梯安全管理员。 -/
def norm_939d1fcd30ea_17 : Norm := ⟨"电梯使用单位", "配备安全管理负责人和电梯安全管理员", .require⟩
theorem cases_939d1fcd30ea_17 : Cases norm_939d1fcd30ea_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　特种设备安全监督管理部门应当放开检验检测市场准入，允许有资质的电梯检验机构依法从事电梯检验活动。 -/
def norm_939d1fcd30ea_26 : Norm := ⟨"特种设备安全监督管理部门", "放开检验检测市场准入，允许有资质的电梯检验机构依法从事电梯检验活动", .require⟩
theorem cases_939d1fcd30ea_26 : Cases norm_939d1fcd30ea_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　电梯检验机构应当在出具检验报告十个工作日内，将检验结果书面告知特种设备安全监督管理部门。 -/
def norm_939d1fcd30ea_28 : Norm := ⟨"电梯检验机构", "在出具检验报告十个工作日内，将检验结果书面告知特种设备安全监督管理部门", .require⟩
theorem cases_939d1fcd30ea_28 : Cases norm_939d1fcd30ea_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　特种设备安全监督管理部门应当构建电梯运行信息监管平台和网络体系，并与制造单位、维保单位的远程监测系统联网，对电梯运行情况实时监控，实现智慧化管理。 -/
def norm_939d1fcd30ea_34 : Norm := ⟨"特种设备安全监督管理部门", "构建电梯运行信息监管平台和网络体系，并与制造单位、维保单位的远程监测系统联网，对电梯运行情况实时监控，实现智慧化管理", .require⟩
theorem cases_939d1fcd30ea_34 : Cases norm_939d1fcd30ea_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　特种设备安全监督管理部门应当按照法律法规和本条例的规定，对电梯制造单位，电梯安装、改造、修理单位，电梯经营、使用单位和特种设备检验机构实施监督检查。 -/
def norm_939d1fcd30ea_36 : Norm := ⟨"特种设备安全监督管理部门", "按照法律法规和本条例的规定，对电梯制造单位，电梯安装、改造、修理单位，电梯经营、使用单位和特种设备检验机构实施监督检查", .require⟩
theorem cases_939d1fcd30ea_36 : Cases norm_939d1fcd30ea_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　特种设备安全监督管理部门及其他有关部门应当建立电梯安全投诉和举报制度，公布举报电话。 -/
def norm_939d1fcd30ea_38 : Norm := ⟨"特种设备安全监督管理部门及其他有关部门", "建立电梯安全投诉和举报制度，公布举报电话", .require⟩
theorem cases_939d1fcd30ea_38 : Cases norm_939d1fcd30ea_38 .aligned .opposed := obligation _ _

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
-/
/- 原文节选　第九条　行政执法人员应当按照有关法律、行政法规和《山西省行政执法条例》的规定取得执法证件后，方可从事行政执法活动。 -/
def norm_5fe93e8bc769_9 : Norm := ⟨"行政执法人员", "按照有关法律、行政法规和《山西省行政执法条例》的规定取得执法证件后，方可从事行政执法活动", .require⟩
theorem cases_5fe93e8bc769_9 : Cases norm_5fe93e8bc769_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　行政执法机关应当建立法律知识学习考核制度，提高执法人员依法决策、依法办事、依法办案的能力和水平。 -/
def norm_5fe93e8bc769_10 : Norm := ⟨"行政执法机关", "建立法律知识学习考核制度，提高执法人员依法决策、依法办事、依法办案的能力和水平", .require⟩
theorem cases_5fe93e8bc769_10 : Cases norm_5fe93e8bc769_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　行政执法机关应当建立法律知识普及宣传制度，宣传相关的法律知识。 -/
def norm_5fe93e8bc769_11 : Norm := ⟨"行政执法机关", "建立法律知识普及宣传制度，宣传相关的法律知识", .require⟩
theorem cases_5fe93e8bc769_11 : Cases norm_5fe93e8bc769_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　行政执法机关应当建立执法过错责任追究制度，明确追究的范围、责任的划分、责任承担的形式和追究的程序。 -/
def norm_5fe93e8bc769_14 : Norm := ⟨"行政执法机关", "建立执法过错责任追究制度，明确追究的范围、责任的划分、责任承担的形式和追究的程序", .require⟩
theorem cases_5fe93e8bc769_14 : Cases norm_5fe93e8bc769_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　行政执法机关应当建立执法情况向同级人大常委会报告制度。 -/
def norm_5fe93e8bc769_16 : Norm := ⟨"行政执法机关", "建立执法情况向同级人大常委会报告制度", .require⟩
theorem cases_5fe93e8bc769_16 : Cases norm_5fe93e8bc769_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　行政执法机关应当建立行政诉讼案件行政执法机关的主要负责人出庭应诉制度。 -/
def norm_5fe93e8bc769_18 : Norm := ⟨"行政执法机关", "建立行政诉讼案件行政执法机关的主要负责人出庭应诉制度", .require⟩
theorem cases_5fe93e8bc769_18 : Cases norm_5fe93e8bc769_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　行政执法机关应当依法建立规范性文件的备案制度。 -/
def norm_5fe93e8bc769_19 : Norm := ⟨"行政执法机关", "依法建立规范性文件的备案制度", .require⟩
theorem cases_5fe93e8bc769_19 : Cases norm_5fe93e8bc769_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　行政执法机关应当根据法定职责，明确执法岗位和执法人员的执法责任，正确履行执法职责。 -/
def norm_5fe93e8bc769_20 : Norm := ⟨"行政执法机关", "根据法定职责，明确执法岗位和执法人员的执法责任，正确履行执法职责", .require⟩
theorem cases_5fe93e8bc769_20 : Cases norm_5fe93e8bc769_20 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府应当将行政执法责任制的建立与落实情况列入全年工作目标的考核之中。 -/
def norm_5fe93e8bc769_40 : Norm := ⟨"各级人民政府", "将行政执法责任制的建立与落实情况列入全年工作目标的考核之中", .require⟩
theorem cases_5fe93e8bc769_40 : Cases norm_5fe93e8bc769_40 .aligned .opposed := obligation _ _

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
-/
/- 原文节选　第六条　市城市管理部门应当会同相关部门编制全市环境卫生专项规划，统筹安排餐厨废弃物收集、运输和处置设施的布局、用地和规模。 -/
def norm_484ceb686cc5_6 : Norm := ⟨"市城市管理部门", "会同相关部门编制全市环境卫生专项规划，统筹安排餐厨废弃物收集、运输和处置设施的布局、用地和规模", .require⟩
theorem cases_484ceb686cc5_6 : Cases norm_484ceb686cc5_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当制定相关政策，建立激励机制，拓宽投融资渠道，鼓励和支持社会资金投向餐厨废弃物资源化利用和无害化处理项目建设。 -/
def norm_484ceb686cc5_7 : Norm := ⟨"市人民政府", "制定相关政策，建立激励机制，拓宽投融资渠道，鼓励和支持社会资金投向餐厨废弃物资源化利用和无害化处理项目建设", .require⟩
theorem cases_484ceb686cc5_7 : Cases norm_484ceb686cc5_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市城市管理部门应当通过招投标等公平竞争方式确定餐厨废弃物处置企业，并与其签订餐厨废弃物处置合同。 -/
def norm_484ceb686cc5_18 : Norm := ⟨"市城市管理部门", "通过招投标等公平竞争方式确定餐厨废弃物处置企业，并与其签订餐厨废弃物处置合同", .require⟩
theorem cases_484ceb686cc5_18 : Cases norm_484ceb686cc5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市城市管理部门应当建立健全管理制度，对全市餐厨废弃物产生、收集、运输、处置进行指导、协调和监督。 -/
def norm_484ceb686cc5_21 : Norm := ⟨"市城市管理部门", "建立健全管理制度，对全市餐厨废弃物产生、收集、运输、处置进行指导、协调和监督", .require⟩
theorem cases_484ceb686cc5_21 : Cases norm_484ceb686cc5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市场监督管理部门应当加强对餐饮服务食品安全进行监测，及时发现、纠正违法和不当行为。 -/
def norm_484ceb686cc5_22 : Norm := ⟨"市场监督管理部门", "加强对餐饮服务食品安全进行监测，及时发现、纠正违法和不当行为", .require⟩
theorem cases_484ceb686cc5_22 : Cases norm_484ceb686cc5_22 .aligned .opposed := obligation _ _

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
-/
/- 原文节选　第二十一条　生态环境主管部门应当会同有关部门编制饮用水水源污染事故专项应急预案，报本级人民政府批准后发布。 -/
def norm_c27d2bfe9133_21 : Norm := ⟨"生态环境主管部门", "会同有关部门编制饮用水水源污染事故专项应急预案，报本级人民政府批准后发布", .require⟩
theorem cases_c27d2bfe9133_21 : Cases norm_c27d2bfe9133_21 .aligned .opposed := obligation _ _

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
-/
/- 原文节选　第二十五条　恒山风景名胜区管理机构应当建立健全防火组织，完善防火设施，做好建筑防火和森林防火的各项工作。 -/
def norm_3c85cd6c83a1_25 : Norm := ⟨"恒山风景名胜区管理机构", "建立健全防火组织，完善防火设施，做好建筑防火和森林防火的各项工作", .require⟩
theorem cases_3c85cd6c83a1_25 : Cases norm_3c85cd6c83a1_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　恒山风景名胜区管理机构应当科学合理地确定游客容量和游览线路，在景区、景点设置游览标识，在险要部位设置安全设施和警示标志，经常对交通、游览设施进行检查和维护，确保游客安全。 -/
def norm_3c85cd6c83a1_26 : Norm := ⟨"恒山风景名胜区管理机构", "科学合理地确定游客容量和游览线路，在景区、景点设置游览标识，在险要部位设置安全设施和警示标志，经常对交通、游览设施进行检查和维护，确保游客安全", .require⟩
theorem cases_3c85cd6c83a1_26 : Cases norm_3c85cd6c83a1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　恒山风景名胜区管理机构应当协助公安机关加强景区内的治安管理，保障景区资源和财产的安全，保障游客人身和财产安全。 -/
def norm_3c85cd6c83a1_28 : Norm := ⟨"恒山风景名胜区管理机构", "协助公安机关加强景区内的治安管理，保障景区资源和财产的安全，保障游客人身和财产安全", .require⟩
theorem cases_3c85cd6c83a1_28 : Cases norm_3c85cd6c83a1_28 .aligned .opposed := obligation _ _

end LocalLaw.Duty

import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
-/
/- 原文节选　第七条　物业服务行业协会应当加强行业自律管理，依法制定和组织实施自律性规范。 -/
def norm_59faf37ad97a_7 : Norm := ⟨"物业服务行业协会", "加强行业自律管理，依法制定和组织实施自律性规范", .require⟩
theorem cases_59faf37ad97a_7 : Cases norm_59faf37ad97a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　住宅小区建设项目的建设单位应当在取得房屋预售许可证前，通过招投标方式选聘物业服务企业实施前期物业管理，并与选聘的物业服务企业签订书面的前期物业服务合同。 -/
def norm_59faf37ad97a_10 : Norm := ⟨"住宅小区建设项目的建设单位", "在取得房屋预售许可证前，通过招投标方式选聘物业服务企业实施前期物业管理，并与选聘的物业服务企业签订书面的前期物业服务合同", .require⟩
theorem cases_59faf37ad97a_10 : Cases norm_59faf37ad97a_10 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　物业服务企业应当制定物业管理区域内应急防范预案。 -/
def norm_59faf37ad97a_45 : Norm := ⟨"物业服务企业", "制定物业管理区域内应急防范预案", .require⟩
theorem cases_59faf37ad97a_45 : Cases norm_59faf37ad97a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府住房和城乡建设主管部门应当制定物业服务等级标准，并会同价格主管部门制定与物业服务等级相对应的收费参考价格。 -/
def norm_59faf37ad97a_47 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "制定物业服务等级标准，并会同价格主管部门制定与物业服务等级相对应的收费参考价格", .require⟩
theorem cases_59faf37ad97a_47 : Cases norm_59faf37ad97a_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　物业服务企业应当加强对业主的消防安全宣传教育，按照规定定期对物业管理区域开展消防安全巡查工作，消除火灾隐患。 -/
def norm_59faf37ad97a_58 : Norm := ⟨"物业服务企业", "加强对业主的消防安全宣传教育，按照规定定期对物业管理区域开展消防安全巡查工作，消除火灾隐患", .require⟩
theorem cases_59faf37ad97a_58 : Cases norm_59faf37ad97a_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　建设单位应当按照规划要求配建电动汽车、电动自行车的停车场所和充电设施。 -/
def norm_59faf37ad97a_60 : Norm := ⟨"建设单位", "按照规划要求配建电动汽车、电动自行车的停车场所和充电设施", .require⟩
theorem cases_59faf37ad97a_60 : Cases norm_59faf37ad97a_60 .aligned .opposed := obligation _ _

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
-/
/- 原文节选　第三条　各级人民政府应当加强对公共体育设施规划、建设和管理工作的领导，统筹资金，将公共体育设施建设、维修、管理资金列入本级财政预算。 -/
def norm_1d4c3836d242_3 : Norm := ⟨"各级人民政府", "加强对公共体育设施规划、建设和管理工作的领导，统筹资金，将公共体育设施建设、维修、管理资金列入本级财政预算", .require⟩
theorem cases_1d4c3836d242_3 : Cases norm_1d4c3836d242_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当按照国家和省有关规定，将公共体育设施建设纳入国土空间规划。 -/
def norm_1d4c3836d242_6 : Norm := ⟨"各级人民政府", "按照国家和省有关规定，将公共体育设施建设纳入国土空间规划", .require⟩
theorem cases_1d4c3836d242_6 : Cases norm_1d4c3836d242_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当利用公园、广场、河湖沿岸和绿地、城市道路周边等区域，因地制宜建设公共体育设施，并根据农村特点和需求，合理布局，加强农村公共体育设施建设。 -/
def norm_1d4c3836d242_7 : Norm := ⟨"各级人民政府", "利用公园、广场、河湖沿岸和绿地、城市道路周边等区域，因地制宜建设公共体育设施，并根据农村特点和需求，合理布局，加强农村公共体育设施建设", .require⟩
theorem cases_1d4c3836d242_7 : Cases norm_1d4c3836d242_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公共体育设施管理单位应当建立健全安全管理制度，在醒目位置标明设施、设备的使用方法、注意事项以及安全警示标志，并定期检查、维护，保证设施、设备的完好，确保公众安全。 -/
def norm_1d4c3836d242_11 : Norm := ⟨"公共体育设施管理单位", "建立健全安全管理制度，在醒目位置标明设施、设备的使用方法、注意事项以及安全警示标志，并定期检查、维护，保证设施、设备的完好，确保公众安全", .require⟩
theorem cases_1d4c3836d242_11 : Cases norm_1d4c3836d242_11 .aligned .opposed := obligation _ _

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
-/
/- 原文节选　第五条　县级以上人民政府应当建立历史建筑保护协调机制，负责统筹、协调历史建筑保护工作。 -/
def norm_1df13cb0f7ea_5 : Norm := ⟨"县级以上人民政府", "建立历史建筑保护协调机制，负责统筹、协调历史建筑保护工作", .require⟩
theorem cases_1df13cb0f7ea_5 : Cases norm_1df13cb0f7ea_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当通过报刊、广播、电视、网络等媒体加强历史建筑保护的宣传教育工作，增强公众的历史建筑保护意识。 -/
def norm_1df13cb0f7ea_7 : Norm := ⟨"县级以上人民政府", "通过报刊、广播、电视、网络等媒体加强历史建筑保护的宣传教育工作，增强公众的历史建筑保护意识", .require⟩
theorem cases_1df13cb0f7ea_7 : Cases norm_1df13cb0f7ea_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府住房和城乡建设主管部门应当定期开展历史建筑普查工作。 -/
def norm_1df13cb0f7ea_12 : Norm := ⟨"县级以上人民政府住房和城乡建设主管部门", "定期开展历史建筑普查工作", .require⟩
theorem cases_1df13cb0f7ea_12 : Cases norm_1df13cb0f7ea_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级人民政府住房和城乡建设主管部门应当组织专家对申报的建筑物、构筑物进行评估认定，经县级人民政府确定后予以公布，并报市人民政府备案。 -/
def norm_1df13cb0f7ea_14 : Norm := ⟨"县级人民政府住房和城乡建设主管部门", "组织专家对申报的建筑物、构筑物进行评估认定，经县级人民政府确定后予以公布，并报市人民政府备案", .require⟩
theorem cases_1df13cb0f7ea_14 : Cases norm_1df13cb0f7ea_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级人民政府住房和城乡建设主管部门应当编制包含历史建筑基本信息、保护范围和使用要求的历史建筑保护图则，经本级人民政府批准并予以公布。 -/
def norm_1df13cb0f7ea_16 : Norm := ⟨"县级人民政府住房和城乡建设主管部门", "编制包含历史建筑基本信息、保护范围和使用要求的历史建筑保护图则，经本级人民政府批准并予以公布", .require⟩
theorem cases_1df13cb0f7ea_16 : Cases norm_1df13cb0f7ea_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级人民政府住房和城乡建设主管部门应当建立历史建筑档案。 -/
def norm_1df13cb0f7ea_17 : Norm := ⟨"县级人民政府住房和城乡建设主管部门", "建立历史建筑档案", .require⟩
theorem cases_1df13cb0f7ea_17 : Cases norm_1df13cb0f7ea_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级人民政府住房和城乡建设主管部门应当对历史建筑设立保护标志。 -/
def norm_1df13cb0f7ea_18 : Norm := ⟨"县级人民政府住房和城乡建设主管部门", "对历史建筑设立保护标志", .require⟩
theorem cases_1df13cb0f7ea_18 : Cases norm_1df13cb0f7ea_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级人民政府住房和城乡建设主管部门应当与历史建筑保护管理责任人签订保护责任书。 -/
def norm_1df13cb0f7ea_20 : Norm := ⟨"县级人民政府住房和城乡建设主管部门", "与历史建筑保护管理责任人签订保护责任书", .require⟩
theorem cases_1df13cb0f7ea_20 : Cases norm_1df13cb0f7ea_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府住房和城乡建设主管部门应当加强对历史建筑的白蚁、粉蠹、黑蜂等虫害的防治。 -/
def norm_1df13cb0f7ea_32 : Norm := ⟨"县级以上人民政府住房和城乡建设主管部门", "加强对历史建筑的白蚁、粉蠹、黑蜂等虫害的防治", .require⟩
theorem cases_1df13cb0f7ea_32 : Cases norm_1df13cb0f7ea_32 .aligned .opposed := obligation _ _

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
-/
/- 原文节选　第五条　各级人民政府及其有关部门应当加强噪声污染防治法律法规和知识的宣传教育普及工作，增强公众噪声污染防治意识，引导公众依法参与噪声污染防治工作。 -/
def norm_8a2ee72a6d2a_5 : Norm := ⟨"各级人民政府及其有关部门", "加强噪声污染防治法律法规和知识的宣传教育普及工作，增强公众噪声污染防治意识，引导公众依法参与噪声污染防治工作", .require⟩
theorem cases_8a2ee72a6d2a_5 : Cases norm_8a2ee72a6d2a_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生态环境主管部门应当会同有关部门按照规定设置声环境质量监测站（点），组织开展本行政区域声环境质量监测，并定期向社会公布声环境质量状况信息。 -/
def norm_8a2ee72a6d2a_21 : Norm := ⟨"生态环境主管部门", "会同有关部门按照规定设置声环境质量监测站（点），组织开展本行政区域声环境质量监测，并定期向社会公布声环境质量状况信息", .require⟩
theorem cases_8a2ee72a6d2a_21 : Cases norm_8a2ee72a6d2a_21 .aligned .opposed := obligation _ _

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
-/
/- 原文节选　第六条　县级以上人民政府应当将城市管理经费列入本级财政预算，并与城市发展速度和规模相适应。 -/
def norm_b173d151d448_6 : Norm := ⟨"县级以上人民政府", "将城市管理经费列入本级财政预算，并与城市发展速度和规模相适应", .require⟩
theorem cases_b173d151d448_6 : Cases norm_b173d151d448_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当建立智慧城市管理平台，加强智慧城市建设。 -/
def norm_b173d151d448_7 : Norm := ⟨"县级以上人民政府", "建立智慧城市管理平台，加强智慧城市建设", .require⟩
theorem cases_b173d151d448_7 : Cases norm_b173d151d448_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府及有关部门应当利用报纸、电视、广播、网络等媒体广泛宣传城市管理法律法规，增强公众守法意识。 -/
def norm_b173d151d448_10 : Norm := ⟨"各级人民政府及有关部门", "利用报纸、电视、广播、网络等媒体广泛宣传城市管理法律法规，增强公众守法意识", .require⟩
theorem cases_b173d151d448_10 : Cases norm_b173d151d448_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府城市管理主管部门应当会同有关部门，根据城市总体规划，结合实际，编制城市管理发展规划和有关专项规划，制定相应的城市管理规范。 -/
def norm_b173d151d448_16 : Norm := ⟨"县级以上人民政府城市管理主管部门", "会同有关部门，根据城市总体规划，结合实际，编制城市管理发展规划和有关专项规划，制定相应的城市管理规范", .require⟩
theorem cases_b173d151d448_16 : Cases norm_b173d151d448_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当建立城市水域信息检测系统和水体污染预警机制，及时组织清除河道、堤岸和水面垃圾杂物。 -/
def norm_b173d151d448_32 : Norm := ⟨"县级以上人民政府", "建立城市水域信息检测系统和水体污染预警机制，及时组织清除河道、堤岸和水面垃圾杂物", .require⟩
theorem cases_b173d151d448_32 : Cases norm_b173d151d448_32 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当倡导绿色出行理念，大力发展公共交通，加强城市步道、自行车道、盲道、无障碍通道、新能源充电设施建设。 -/
def norm_b173d151d448_50 : Norm := ⟨"县级以上人民政府", "倡导绿色出行理念，大力发展公共交通，加强城市步道、自行车道、盲道、无障碍通道、新能源充电设施建设", .require⟩
theorem cases_b173d151d448_50 : Cases norm_b173d151d448_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当建立犬只登记、检疫、免疫、收容、捕杀制度，规范犬只管理。 -/
def norm_b173d151d448_51 : Norm := ⟨"县级以上人民政府", "建立犬只登记、检疫、免疫、收容、捕杀制度，规范犬只管理", .require⟩
theorem cases_b173d151d448_51 : Cases norm_b173d151d448_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当规范住宅小区物业管理，建立物业矛盾纠纷处理机制、物业服务缴费诚信机制和物业服务企业考核淘汰机制。 -/
def norm_b173d151d448_52 : Norm := ⟨"县级以上人民政府", "规范住宅小区物业管理，建立物业矛盾纠纷处理机制、物业服务缴费诚信机制和物业服务企业考核淘汰机制", .require⟩
theorem cases_b173d151d448_52 : Cases norm_b173d151d448_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府有关部门应当建立供水供气安全监督管理制度，对二次供水设施安全和供水供气企业的经营活动、服务情况进行监督检查。 -/
def norm_b173d151d448_55 : Norm := ⟨"县级以上人民政府有关部门", "建立供水供气安全监督管理制度，对二次供水设施安全和供水供气企业的经营活动、服务情况进行监督检查", .require⟩
theorem cases_b173d151d448_55 : Cases norm_b173d151d448_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级以上人民政府应当合理配备城市管理行政执法人员，建立和完善符合职业特点的录用、考核、培训、晋升、交流与回避等制度，建立优秀协管人员考试录用激励机制，加强队伍建设。 -/
def norm_b173d151d448_63 : Norm := ⟨"县级以上人民政府", "合理配备城市管理行政执法人员，建立和完善符合职业特点的录用、考核、培训、晋升、交流与回避等制度，建立优秀协管人员考试录用激励机制，加强队伍建设", .require⟩
theorem cases_b173d151d448_63 : Cases norm_b173d151d448_63 .aligned .opposed := obligation _ _

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
-/
/- 原文节选　第七条　县人民政府应当建立婺源传统风貌专家咨询机制，为婺源传统风貌保护和传承提供咨询、评估、论证等服务。 -/
def norm_fb85eb19f931_7 : Norm := ⟨"县人民政府", "建立婺源传统风貌专家咨询机制，为婺源传统风貌保护和传承提供咨询、评估、论证等服务", .require⟩
theorem cases_fb85eb19f931_7 : Cases norm_fb85eb19f931_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县人民政府应当根据本地实际组织编制婺源传统风貌保护和传承规划（以下简称保护规划），经市人民政府批准后实施。 -/
def norm_fb85eb19f931_9 : Norm := ⟨"县人民政府", "根据本地实际组织编制婺源传统风貌保护和传承规划（以下简称保护规划），经市人民政府批准后实施", .require⟩
theorem cases_fb85eb19f931_9 : Cases norm_fb85eb19f931_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县人民政府应当加强对山、水、林、田、湖等自然风貌的保护，维护婺源山清水秀的自然风光。 -/
def norm_fb85eb19f931_11 : Norm := ⟨"县人民政府", "加强对山、水、林、田、湖等自然风貌的保护，维护婺源山清水秀的自然风光", .require⟩
theorem cases_fb85eb19f931_11 : Cases norm_fb85eb19f931_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县人民政府应当加强山体保护工作。 -/
def norm_fb85eb19f931_12 : Norm := ⟨"县人民政府", "加强山体保护工作", .require⟩
theorem cases_fb85eb19f931_12 : Cases norm_fb85eb19f931_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县人民政府应当加强植树造林、封山育林工作，挂牌保护古树名木。 -/
def norm_fb85eb19f931_13 : Norm := ⟨"县人民政府", "加强植树造林、封山育林工作，挂牌保护古树名木", .require⟩
theorem cases_fb85eb19f931_13 : Cases norm_fb85eb19f931_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县人民政府应当加强河湖水系的保护，合理布置岸线的生态绿化、人文景观、休闲游乐等设施，完善污水收集和处理系统，加固和保养河堤，清淤疏浚，保持河道清洁。 -/
def norm_fb85eb19f931_14 : Norm := ⟨"县人民政府", "加强河湖水系的保护，合理布置岸线的生态绿化、人文景观、休闲游乐等设施，完善污水收集和处理系统，加固和保养河堤，清淤疏浚，保持河道清洁", .require⟩
theorem cases_fb85eb19f931_14 : Cases norm_fb85eb19f931_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县人民政府应当加强对婺源城市设计的控制，实施对村庄格局、传统建筑、传统习俗等关键要素的整体保护，延续村落与山水田园的共生关系，体现婺源地域特色、文化传统和审美情趣。 -/
def norm_fb85eb19f931_15 : Norm := ⟨"县人民政府", "加强对婺源城市设计的控制，实施对村庄格局、传统建筑、传统习俗等关键要素的整体保护，延续村落与山水田园的共生关系，体现婺源地域特色、文化传统和审美情趣", .require⟩
theorem cases_fb85eb19f931_15 : Cases norm_fb85eb19f931_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县人民政府应当加强线性文化遗产保护，对古驿道、乡间古道和溪流沿线的茶亭、码头、庙宇等文化遗产所形成的线性廊道进行保护，有效传承其承载的文化遗产。 -/
def norm_fb85eb19f931_17 : Norm := ⟨"县人民政府", "加强线性文化遗产保护，对古驿道、乡间古道和溪流沿线的茶亭、码头、庙宇等文化遗产所形成的线性廊道进行保护，有效传承其承载的文化遗产", .require⟩
theorem cases_fb85eb19f931_17 : Cases norm_fb85eb19f931_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县人民政府应当加强对村庄水口、牌坊、桥梁、廊棚、驳岸、水埠、古井、石堨和具有本土特色的植物群落等乡村环境要素的保护，传承乡村传统风貌。 -/
def norm_fb85eb19f931_18 : Norm := ⟨"县人民政府", "加强对村庄水口、牌坊、桥梁、廊棚、驳岸、水埠、古井、石堨和具有本土特色的植物群落等乡村环境要素的保护，传承乡村传统风貌", .require⟩
theorem cases_fb85eb19f931_18 : Cases norm_fb85eb19f931_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县人民政府应当加强文物保护，维护文物的真实性和完整性。 -/
def norm_fb85eb19f931_19 : Norm := ⟨"县人民政府", "加强文物保护，维护文物的真实性和完整性", .require⟩
theorem cases_fb85eb19f931_19 : Cases norm_fb85eb19f931_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县人民政府应当加强婺源绿茶制作技艺、婺源歙砚制作技艺、婺源三雕等非物质文化遗产的保护和传承，对婺源历史沿革、思想学说、民间文学、传统技艺、民风民俗、传统医药等历史文化资源进行搜集、整理和研究。 -/
def norm_fb85eb19f931_20 : Norm := ⟨"县人民政府", "加强婺源绿茶制作技艺、婺源歙砚制作技艺、婺源三雕等非物质文化遗产的保护和传承，对婺源历史沿革、思想学说、民间文学、传统技艺、民风民俗、传统医药等历史文化资源进行搜集、整理和研究", .require⟩
theorem cases_fb85eb19f931_20 : Cases norm_fb85eb19f931_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县人民政府应当加强传统农耕文化保护，支持发展茶叶、油菜、中华荷包红鲤鱼等特色种植养殖，促进村落原有生态的延续传承。 -/
def norm_fb85eb19f931_21 : Norm := ⟨"县人民政府", "加强传统农耕文化保护，支持发展茶叶、油菜、中华荷包红鲤鱼等特色种植养殖，促进村落原有生态的延续传承", .require⟩
theorem cases_fb85eb19f931_21 : Cases norm_fb85eb19f931_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县人民政府应当建立婺源传统风貌日常巡查管理制度。 -/
def norm_fb85eb19f931_24 : Norm := ⟨"县人民政府", "建立婺源传统风貌日常巡查管理制度", .require⟩
theorem cases_fb85eb19f931_24 : Cases norm_fb85eb19f931_24 .aligned .opposed := obligation _ _

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
-/
/- 原文节选　第九条　弋阳县人民政府文化主管部门应当制定弋阳腔人才发展规划，报本级人民政府批准后实施。 -/
def norm_40f0c8934f18_9 : Norm := ⟨"弋阳县人民政府文化主管部门", "制定弋阳腔人才发展规划，报本级人民政府批准后实施", .require⟩
theorem cases_40f0c8934f18_9 : Cases norm_40f0c8934f18_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府教育主管部门应当支持中小学校成立弋阳腔学生社团，开设弋阳腔兴趣班。 -/
def norm_40f0c8934f18_10 : Norm := ⟨"市人民政府教育主管部门", "支持中小学校成立弋阳腔学生社团，开设弋阳腔兴趣班", .require⟩
theorem cases_40f0c8934f18_10 : Cases norm_40f0c8934f18_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府文化主管部门应当会同同级人力资源和社会保障主管部门完善弋阳腔专业人才引进机制。 -/
def norm_40f0c8934f18_11 : Norm := ⟨"市人民政府文化主管部门", "会同同级人力资源和社会保障主管部门完善弋阳腔专业人才引进机制", .require⟩
theorem cases_40f0c8934f18_11 : Cases norm_40f0c8934f18_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府人力资源和社会保障主管部门应当结合本地实际和弋阳腔行业特点，对弋阳腔专业技术人员职称评聘予以倾斜。 -/
def norm_40f0c8934f18_13 : Norm := ⟨"市人民政府人力资源和社会保障主管部门", "结合本地实际和弋阳腔行业特点，对弋阳腔专业技术人员职称评聘予以倾斜", .require⟩
theorem cases_40f0c8934f18_13 : Cases norm_40f0c8934f18_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当在本级财政预算中设立弋阳腔专项资金，用于支持弋阳腔保护、传承和发展。 -/
def norm_40f0c8934f18_15 : Norm := ⟨"市人民政府", "在本级财政预算中设立弋阳腔专项资金，用于支持弋阳腔保护、传承和发展", .require⟩
theorem cases_40f0c8934f18_15 : Cases norm_40f0c8934f18_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　弋阳腔保护传承机构应当制定实施弋阳腔保护传承计划，开展技艺传授、艺术创作、戏剧表演、学术研究等活动。 -/
def norm_40f0c8934f18_18 : Norm := ⟨"弋阳腔保护传承机构", "制定实施弋阳腔保护传承计划，开展技艺传授、艺术创作、戏剧表演、学术研究等活动", .require⟩
theorem cases_40f0c8934f18_18 : Cases norm_40f0c8934f18_18 .aligned .opposed := obligation _ _

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
-/
/- 原文节选　第六条　燃气经营者应当建立和完善安全管理制度，加强对燃气使用安全的服务指导和技术保障，对燃气供气安全负责。 -/
def norm_b5f1390bb0a3_6 : Norm := ⟨"燃气经营者", "建立和完善安全管理制度，加强对燃气使用安全的服务指导和技术保障，对燃气供气安全负责", .require⟩
theorem cases_b5f1390bb0a3_6 : Cases norm_b5f1390bb0a3_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　管道燃气经营者应当每半年对餐饮行业的非居民用户进行不少于一次安全检查，每年对其他非居民用户进行不少于一次安全检查，每两年对居民用户进行不少于一次安全检查，做好安全检查记录，并将检查结果告知燃气用户。 -/
def norm_b5f1390bb0a3_20 : Norm := ⟨"管道燃气经营者", "每半年对餐饮行业的非居民用户进行不少于一次安全检查，每年对其他非居民用户进行不少于一次安全检查，每两年对居民用户进行不少于一次安全检查，做好安全检查记录，并将检查结果告知燃气用户", .require⟩
theorem cases_b5f1390bb0a3_20 : Cases norm_b5f1390bb0a3_20 .aligned .opposed := obligation _ _

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
-/
/- 原文节选　第九条　采矿权人应当按照经批准的矿区生态修复方案，结合矿区生产实际，制定矿区生态修复年度计划，并报送矿区所在地县（市、区）人民政府自然资源主管部门。 -/
def norm_b3860ac16f17_9 : Norm := ⟨"采矿权人", "按照经批准的矿区生态修复方案，结合矿区生产实际，制定矿区生态修复年度计划，并报送矿区所在地县（市、区）人民政府自然资源主管部门", .require⟩
theorem cases_b3860ac16f17_9 : Cases norm_b3860ac16f17_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　采矿权人应当按照经批准的矿区生态修复方案，执行矿区生态修复年度计划，按照国家和省有关规定进行矿区生态修复。 -/
def norm_b3860ac16f17_10 : Norm := ⟨"采矿权人", "按照经批准的矿区生态修复方案，执行矿区生态修复年度计划，按照国家和省有关规定进行矿区生态修复", .require⟩
theorem cases_b3860ac16f17_10 : Cases norm_b3860ac16f17_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　采矿权人应当按照国家规定计提矿区生态修复费用，专门用于矿区生态修复。 -/
def norm_b3860ac16f17_17 : Norm := ⟨"采矿权人", "按照国家规定计提矿区生态修复费用，专门用于矿区生态修复", .require⟩
theorem cases_b3860ac16f17_17 : Cases norm_b3860ac16f17_17 .aligned .opposed := obligation _ _

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_fd807b6b9127_4 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_fd807b6b9127_4 : Cases norm_fd807b6b9127_4 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民代表大会常务委员会应当拓宽公民有序参与立法的途径，建立基层立法联系点，发挥基层单位在立法中的作用。 -/
def norm_fd807b6b9127_44 : Norm := ⟨"市人民代表大会常务委员会", "拓宽公民有序参与立法的途径，建立基层立法联系点，发挥基层单位在立法中的作用", .require⟩
theorem cases_fd807b6b9127_44 : Cases norm_fd807b6b9127_44 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　市人民代表大会常务委员会法制工作机构应当定期将已公布施行的法规汇编成册。 -/
def norm_fd807b6b9127_68 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "定期将已公布施行的法规汇编成册", .require⟩
theorem cases_fd807b6b9127_68 : Cases norm_fd807b6b9127_68 .aligned .opposed := obligation _ _

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
-/
/- 原文节选　第七条　各级人民政府应当经常开展道路交通安全宣传教育，倡导绿色、安全、文明出行，提高公众的交通安全意识和交通文明素质。 -/
def norm_5d7f81370d13_7 : Norm := ⟨"各级人民政府", "经常开展道路交通安全宣传教育，倡导绿色、安全、文明出行，提高公众的交通安全意识和交通文明素质", .require⟩
theorem cases_5d7f81370d13_7 : Cases norm_5d7f81370d13_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自设置、移动、占用、损毁交通信号灯、交通标志、交通标线等交通安全设施。 -/
def norm_5d7f81370d13_26 : Norm := ⟨"任何单位和个人", "擅自设置、移动、占用、损毁交通信号灯、交通标志、交通标线等交通安全设施", .forbid⟩
theorem cases_5d7f81370d13_26 : Cases norm_5d7f81370d13_26 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　卫生健康主管部门应当依法建立和完善交通事故医疗救治快速反应机制，加强交通事故医疗救治工作的组织管理。 -/
def norm_5d7f81370d13_42 : Norm := ⟨"卫生健康主管部门", "依法建立和完善交通事故医疗救治快速反应机制，加强交通事故医疗救治工作的组织管理", .require⟩
theorem cases_5d7f81370d13_42 : Cases norm_5d7f81370d13_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　公安机关交通管理部门应当建立道路交通通行状况实时监测机制，通过广播、互联网、路面引导标志等方式，及时发布路况信息、交通事故情况和道路交通拥堵预警，引导交通出行，疏解交通拥堵。 -/
def norm_5d7f81370d13_45 : Norm := ⟨"公安机关交通管理部门", "建立道路交通通行状况实时监测机制，通过广播、互联网、路面引导标志等方式，及时发布路况信息、交通事故情况和道路交通拥堵预警，引导交通出行，疏解交通拥堵", .require⟩
theorem cases_5d7f81370d13_45 : Cases norm_5d7f81370d13_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　公安机关交通管理部门应当公正、严格、文明、高效执法，公开办事制度和办事程序，建立交通安全管理执法质量考核评议、执法过错追究和投诉举报制度，加强对交通警察执法活动的监督，防止和纠正道路交通安全执法中的违法行为。 -/
def norm_5d7f81370d13_50 : Norm := ⟨"公安机关交通管理部门", "公正、严格、文明、高效执法，公开办事制度和办事程序，建立交通安全管理执法质量考核评议、执法过错追究和投诉举报制度，加强对交通警察执法活动的监督，防止和纠正道路交通安全执法中的违法行为", .require⟩
theorem cases_5d7f81370d13_50 : Cases norm_5d7f81370d13_50 .aligned .opposed := obligation _ _

end LocalLaw.Duty

import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
-/
/- 原文节选　第八条　市和旗县区人民政府应当将义务植树工作纳入国民经济和社会发展计划，加强对义务植树工作的组织领导和宣传动员。 -/
def norm_f22c9cd98c73_8 : Norm := ⟨"市和旗县区人民政府", "将义务植树工作纳入国民经济和社会发展计划，加强对义务植树工作的组织领导和宣传动员", .require⟩
theorem cases_f22c9cd98c73_8 : Cases norm_f22c9cd98c73_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和旗县区人民政府林业和草原行政主管部门应当将全民义务植树工作纳入林业和草原发展规划，并组织实施。 -/
def norm_f22c9cd98c73_9 : Norm := ⟨"市和旗县区人民政府林业和草原行政主管部门", "将全民义务植树工作纳入林业和草原发展规划，并组织实施", .require⟩
theorem cases_f22c9cd98c73_9 : Cases norm_f22c9cd98c73_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　旗县区人民政府林业和草原行政主管部门应当将义务植树任务，分解到苏木乡镇人民政府、街道办事处以及其他义务植树责任单位。 -/
def norm_f22c9cd98c73_11 : Norm := ⟨"旗县区人民政府林业和草原行政主管部门", "将义务植树任务，分解到苏木乡镇人民政府、街道办事处以及其他义务植树责任单位", .require⟩
theorem cases_f22c9cd98c73_11 : Cases norm_f22c9cd98c73_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　旗县级以下人民政府应当为义务植树提供植树用地、林业和草原行政主管部门提供种苗供应，并保证种苗质量。 -/
def norm_f22c9cd98c73_14 : Norm := ⟨"旗县级以下人民政府", "为义务植树提供植树用地、林业和草原行政主管部门提供种苗供应，并保证种苗质量", .require⟩
theorem cases_f22c9cd98c73_14 : Cases norm_f22c9cd98c73_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旗县区人民政府林业和草原行政主管部门应当组织相关单位和专业技术人员，对参加义务植树的单位和个人进行技术指导。 -/
def norm_f22c9cd98c73_18 : Norm := ⟨"旗县区人民政府林业和草原行政主管部门", "组织相关单位和专业技术人员，对参加义务植树的单位和个人进行技术指导", .require⟩
theorem cases_f22c9cd98c73_18 : Cases norm_f22c9cd98c73_18 .aligned .opposed := obligation _ _

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
-/
/- 原文节选　第十三条　市人民代表大会常务委员会应当在市人民代表大会会议举行的一个月前，将开会的日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的议案和地方性法规草案印发代表。 -/
def norm_d46332588422_13 : Norm := ⟨"市人民代表大会常务委员会", "在市人民代表大会会议举行的一个月前，将开会的日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的议案和地方性法规草案印发代表", .require⟩
theorem cases_d46332588422_13 : Cases norm_d46332588422_13 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_d46332588422_73 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_d46332588422_73 : Cases norm_d46332588422_73 .aligned .opposed := obligation _ _

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
-/
/- 原文节选　第七条　市人民政府及其湿地保护区所在地人民政府应当鼓励支持单位或者个人采取多种出资形式保护湿地。 -/
def norm_f60b14a063bb_7 : Norm := ⟨"市人民政府及其湿地保护区所在地人民政府", "鼓励支持单位或者个人采取多种出资形式保护湿地", .require⟩
theorem cases_f60b14a063bb_7 : Cases norm_f60b14a063bb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　南海子湿地保护区管理机构不得擅自引入建设和游乐项目。 -/
def norm_f60b14a063bb_15 : Norm := ⟨"南海子湿地保护区管理机构", "擅自引入建设和游乐项目", .forbid⟩
theorem cases_f60b14a063bb_15 : Cases norm_f60b14a063bb_15 .opposed .aligned := prohibition _ _

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
-/
/- 原文节选　第十六条　市和各旗县区人民政府应当建立城镇开发边界外已建成的集中开发建设项目逐步退出机制，引导城镇开发边界外已建成的集中开发建设项目用地有序退出。 -/
def norm_6b6085fcc2d8_16 : Norm := ⟨"市和各旗县区人民政府", "建立城镇开发边界外已建成的集中开发建设项目逐步退出机制，引导城镇开发边界外已建成的集中开发建设项目用地有序退出", .require⟩
theorem cases_6b6085fcc2d8_16 : Cases norm_6b6085fcc2d8_16 .aligned .opposed := obligation _ _

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
-/
/- 原文节选　第八条　市人民政府应当完善大气污染监测、分析体系。 -/
def norm_c5a1cc5473a8_8 : Norm := ⟨"市人民政府", "完善大气污染监测、分析体系", .require⟩
theorem cases_c5a1cc5473a8_8 : Cases norm_c5a1cc5473a8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市和旗县区人民政府应当在本行政区域内建立和完善大气污染防治网格化监督管理体系，科学划分网格单元，明确网格管理的对象、标准、责任人及责任追究制度。 -/
def norm_c5a1cc5473a8_11 : Norm := ⟨"市和旗县区人民政府", "在本行政区域内建立和完善大气污染防治网格化监督管理体系，科学划分网格单元，明确网格管理的对象、标准、责任人及责任追究制度", .require⟩
theorem cases_c5a1cc5473a8_11 : Cases norm_c5a1cc5473a8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　排污单位应当配合生态环境主管部门开展大气污染物排放监测，按照规定设置监测点位和采样监测平台，并保证正常使用。 -/
def norm_c5a1cc5473a8_15 : Norm := ⟨"排污单位", "配合生态环境主管部门开展大气污染物排放监测，按照规定设置监测点位和采样监测平台，并保证正常使用", .require⟩
theorem cases_c5a1cc5473a8_15 : Cases norm_c5a1cc5473a8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　实行排污许可管理的企业事业单位和其他生产经营者应当按照规定向社会公开污染物排放种类、排放浓度和排放量，以及污染防治设施的建设运行情况、自行监测数据等污染物排放信息，接受社会监督。 -/
def norm_c5a1cc5473a8_16 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照规定向社会公开污染物排放种类、排放浓度和排放量，以及污染防治设施的建设运行情况、自行监测数据等污染物排放信息，接受社会监督", .require⟩
theorem cases_c5a1cc5473a8_16 : Cases norm_c5a1cc5473a8_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生态环境主管部门和其他负有大气污染防治监督管理职责的部门应当加强大气污染防治的信息化建设，实现信息数据共享。 -/
def norm_c5a1cc5473a8_17 : Norm := ⟨"生态环境主管部门和其他负有大气污染防治监督管理职责的部门", "加强大气污染防治的信息化建设，实现信息数据共享", .require⟩
theorem cases_c5a1cc5473a8_17 : Cases norm_c5a1cc5473a8_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市和旗县区人民政府应当将重污染天气应对纳入突发事件应急管理体系，制定和完善重污染天气、突发大气污染事件应急预案，并向社会公布。 -/
def norm_c5a1cc5473a8_18 : Norm := ⟨"市和旗县区人民政府", "将重污染天气应对纳入突发事件应急管理体系，制定和完善重污染天气、突发大气污染事件应急预案，并向社会公布", .require⟩
theorem cases_c5a1cc5473a8_18 : Cases norm_c5a1cc5473a8_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当优化完善能源消耗总量和强度调控政策，重点控制化石能源消费，推动能耗双控逐步转向碳排放双控。 -/
def norm_c5a1cc5473a8_19 : Norm := ⟨"市人民政府", "优化完善能源消耗总量和强度调控政策，重点控制化石能源消费，推动能耗双控逐步转向碳排放双控", .require⟩
theorem cases_c5a1cc5473a8_19 : Cases norm_c5a1cc5473a8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和旗县区人民政府应当推行集中供热，逐步提高集中供热比例，制定计划将分散燃煤锅炉供热区域的供热纳入集中供热。 -/
def norm_c5a1cc5473a8_20 : Norm := ⟨"市和旗县区人民政府", "推行集中供热，逐步提高集中供热比例，制定计划将分散燃煤锅炉供热区域的供热纳入集中供热", .require⟩
theorem cases_c5a1cc5473a8_20 : Cases norm_c5a1cc5473a8_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市和旗县区人民政府应当大力发展循环经济，开展工艺全流程清洁化、循环化、低碳化改造，推进传统行业高端化、智能化、绿色化转型升级。 -/
def norm_c5a1cc5473a8_22 : Norm := ⟨"市和旗县区人民政府", "大力发展循环经济，开展工艺全流程清洁化、循环化、低碳化改造，推进传统行业高端化、智能化、绿色化转型升级", .require⟩
theorem cases_c5a1cc5473a8_22 : Cases norm_c5a1cc5473a8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府生态环境主管部门应当通过互联网监控和现场检查排放检验过程、审查原始检验记录等方式，对机动车和非道路移动机械排放检验机构的排放检验情况进行监督管理。 -/
def norm_c5a1cc5473a8_25 : Norm := ⟨"市人民政府生态环境主管部门", "通过互联网监控和现场检查排放检验过程、审查原始检验记录等方式，对机动车和非道路移动机械排放检验机构的排放检验情况进行监督管理", .require⟩
theorem cases_c5a1cc5473a8_25 : Cases norm_c5a1cc5473a8_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市和旗县区人民政府应当在新规划建设的各类商业、民用和公共建筑设施配套建设充换电站（桩）等设施。 -/
def norm_c5a1cc5473a8_27 : Norm := ⟨"市和旗县区人民政府", "在新规划建设的各类商业、民用和公共建筑设施配套建设充换电站（桩）等设施", .require⟩
theorem cases_c5a1cc5473a8_27 : Cases norm_c5a1cc5473a8_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府生态环境主管部门应当会同公安、交通运输、住房城乡建设等部门建立机动车和非道路移动机械排放污染防治数据信息传输系统及动态共享数据库，共享机动车和非道路移动机械基本信息、机动车排放检验、排放达标维修、维修复检等数据信息。 -/
def norm_c5a1cc5473a8_28 : Norm := ⟨"市人民政府生态环境主管部门", "会同公安、交通运输、住房城乡建设等部门建立机动车和非道路移动机械排放污染防治数据信息传输系统及动态共享数据库，共享机动车和非道路移动机械基本信息、机动车排放检验、排放达标维修、维修复检等数据信息", .require⟩
theorem cases_c5a1cc5473a8_28 : Cases norm_c5a1cc5473a8_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市和旗县区人民政府农牧部门应当推广农业清洁生产技术，指导农业生产经营者科学合理使用农药、化肥，减少氨、挥发性有机物等大气污染物的排放。 -/
def norm_c5a1cc5473a8_34 : Norm := ⟨"市和旗县区人民政府农牧部门", "推广农业清洁生产技术，指导农业生产经营者科学合理使用农药、化肥，减少氨、挥发性有机物等大气污染物的排放", .require⟩
theorem cases_c5a1cc5473a8_34 : Cases norm_c5a1cc5473a8_34 .aligned .opposed := obligation _ _

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
-/
/- 原文节选　第六条　市和旗县区人民政府应当将残疾人事业纳入国民经济和社会发展规划，残疾人事业经费列入本级财政预算，并随着财政收入的增长逐步增加。 -/
def norm_b020486b7c59_6 : Norm := ⟨"市和旗县区人民政府", "将残疾人事业纳入国民经济和社会发展规划，残疾人事业经费列入本级财政预算，并随着财政收入的增长逐步增加", .require⟩
theorem cases_b020486b7c59_6 : Cases norm_b020486b7c59_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和旗县区人民政府应当组织民政、卫生、教育、财政和残疾人联合会等有关部门和组织为残疾人康复创造条件，建立和完善残疾人康复服务体系，并根据国家制定的康复计划采取帮助残疾人恢复或者补偿功能的措施，增强其参与社会生活能力。 -/
def norm_b020486b7c59_8 : Norm := ⟨"市和旗县区人民政府", "组织民政、卫生、教育、财政和残疾人联合会等有关部门和组织为残疾人康复创造条件，建立和完善残疾人康复服务体系，并根据国家制定的康复计划采取帮助残疾人恢复或者补偿功能的措施，增强其参与社会生活能力", .require⟩
theorem cases_b020486b7c59_8 : Cases norm_b020486b7c59_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和旗县区人民政府以及有关部门应当组织和扶持残疾人康复器械、辅助器具的研制、生产、供应和维修服务。 -/
def norm_b020486b7c59_9 : Norm := ⟨"市和旗县区人民政府以及有关部门", "组织和扶持残疾人康复器械、辅助器具的研制、生产、供应和维修服务", .require⟩
theorem cases_b020486b7c59_9 : Cases norm_b020486b7c59_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和旗县区人民政府应当加大对残疾人康复事业的投入，按照上一年度统计公报的总人口数每人每年不少于一元的标准作为残疾人康复事业的经费，并随着经济发展逐步提高。 -/
def norm_b020486b7c59_10 : Norm := ⟨"市和旗县区人民政府", "加大对残疾人康复事业的投入，按照上一年度统计公报的总人口数每人每年不少于一元的标准作为残疾人康复事业的经费，并随着经济发展逐步提高", .require⟩
theorem cases_b020486b7c59_10 : Cases norm_b020486b7c59_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和旗县区人民政府应当加大救助力度，保障残疾人享有基本医疗服务。 -/
def norm_b020486b7c59_12 : Norm := ⟨"市和旗县区人民政府", "加大救助力度，保障残疾人享有基本医疗服务", .require⟩
theorem cases_b020486b7c59_12 : Cases norm_b020486b7c59_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市和旗县区人民政府应当有计划地开展残疾预防工作，加强对残疾预防工作的领导、宣传，普及优生优育和残疾预防知识，建立健全出生缺陷预防和早期发现、早期治疗机制，针对遗传、疾病、药物、事故、灾害、环境污染和其他致残因素，组织和动员社会力量，采取措施，预防残疾的发生。 -/
def norm_b020486b7c59_13 : Norm := ⟨"市和旗县区人民政府", "有计划地开展残疾预防工作，加强对残疾预防工作的领导、宣传，普及优生优育和残疾预防知识，建立健全出生缺陷预防和早期发现、早期治疗机制，针对遗传、疾病、药物、事故、灾害、环境污染和其他致残因素，组织和动员社会力量，采取措施，预防残疾的发生", .require⟩
theorem cases_b020486b7c59_13 : Cases norm_b020486b7c59_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市和旗县区人民政府应当将残疾人教育作为国家教育事业的组成部分，统一规划，加强领导，为残疾人接受教育创造条件。 -/
def norm_b020486b7c59_14 : Norm := ⟨"市和旗县区人民政府", "将残疾人教育作为国家教育事业的组成部分，统一规划，加强领导，为残疾人接受教育创造条件", .require⟩
theorem cases_b020486b7c59_14 : Cases norm_b020486b7c59_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市和旗县区人民政府应当对无障碍环境建设进行统筹规划，综合协调，加强监督管理。 -/
def norm_b020486b7c59_26 : Norm := ⟨"市和旗县区人民政府", "对无障碍环境建设进行统筹规划，综合协调，加强监督管理", .require⟩
theorem cases_b020486b7c59_26 : Cases norm_b020486b7c59_26 .aligned .opposed := obligation _ _

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
-/
/- 原文节选　第十三条　旗县区人民政府应当划定永久基本农田储备区，经市人民政府自然资源部门会同农牧部门组织论证，报市人民政府批准。 -/
def norm_e86f86c458f6_13 : Norm := ⟨"旗县区人民政府", "划定永久基本农田储备区，经市人民政府自然资源部门会同农牧部门组织论证，报市人民政府批准", .require⟩
theorem cases_e86f86c458f6_13 : Cases norm_e86f86c458f6_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当组织自然资源、生态环境、水务、农牧等部门建立永久基本农田破坏鉴定机制，对永久基本农田破坏情况进行鉴定。 -/
def norm_e86f86c458f6_17 : Norm := ⟨"市人民政府", "组织自然资源、生态环境、水务、农牧等部门建立永久基本农田破坏鉴定机制，对永久基本农田破坏情况进行鉴定", .require⟩
theorem cases_e86f86c458f6_17 : Cases norm_e86f86c458f6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　嘎查村民委员会及其成员应当对违法占用或者破坏永久基本农田的行为进行制止，并向苏木乡镇人民政府、街道办事处或者旗县区人民政府自然资源、农牧部门报告。 -/
def norm_e86f86c458f6_19 : Norm := ⟨"嘎查村民委员会及其成员", "对违法占用或者破坏永久基本农田的行为进行制止，并向苏木乡镇人民政府、街道办事处或者旗县区人民政府自然资源、农牧部门报告", .require⟩
theorem cases_e86f86c458f6_19 : Cases norm_e86f86c458f6_19 .aligned .opposed := obligation _ _

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
-/
/- 原文节选　第四条　市和旗县区人民政府应当加强对禁牧、休牧工作的领导，将禁牧、休牧工作纳入国民经济和社会发展规划、领导干部自然资源资产离任审计，建立目标责任考核制度和责任追究制度。 -/
def norm_c10702ffd8f8_4 : Norm := ⟨"市和旗县区人民政府", "加强对禁牧、休牧工作的领导，将禁牧、休牧工作纳入国民经济和社会发展规划、领导干部自然资源资产离任审计，建立目标责任考核制度和责任追究制度", .require⟩
theorem cases_c10702ffd8f8_4 : Cases norm_c10702ffd8f8_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　旗县区人民政府应当按照管理职责，在禁牧、休牧区域设立禁牧、休牧标志和界桩等设施，公示禁牧、休牧要求。 -/
def norm_c10702ffd8f8_7 : Norm := ⟨"旗县区人民政府", "按照管理职责，在禁牧、休牧区域设立禁牧、休牧标志和界桩等设施，公示禁牧、休牧要求", .require⟩
theorem cases_c10702ffd8f8_7 : Cases norm_c10702ffd8f8_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和旗县区人民政府应当根据国家和自治区规定，建立禁牧、休牧生态补偿机制，并将禁牧、休牧生态补偿资金和管护资金列入本级财政预算。 -/
def norm_c10702ffd8f8_10 : Norm := ⟨"市和旗县区人民政府", "根据国家和自治区规定，建立禁牧、休牧生态补偿机制，并将禁牧、休牧生态补偿资金和管护资金列入本级财政预算", .require⟩
theorem cases_c10702ffd8f8_10 : Cases norm_c10702ffd8f8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市和旗县区人民政府应当加强禁牧、休牧区域内农村牧区产业结构调整，引导、扶持适宜当地发展的产业，促进农牧民增收。 -/
def norm_c10702ffd8f8_13 : Norm := ⟨"市和旗县区人民政府", "加强禁牧、休牧区域内农村牧区产业结构调整，引导、扶持适宜当地发展的产业，促进农牧民增收", .require⟩
theorem cases_c10702ffd8f8_13 : Cases norm_c10702ffd8f8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市和旗县区人民政府林业草原主管部门应当加强对禁牧、休牧区域内的草原、林地生态植被恢复效果的监测预报，并定期向本级人民政府报告监测结果。 -/
def norm_c10702ffd8f8_14 : Norm := ⟨"市和旗县区人民政府林业草原主管部门", "加强对禁牧、休牧区域内的草原、林地生态植被恢复效果的监测预报，并定期向本级人民政府报告监测结果", .require⟩
theorem cases_c10702ffd8f8_14 : Cases norm_c10702ffd8f8_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府林业草原主管部门应当对旗县区人民政府、苏木乡镇人民政府、街道办事处的禁牧、休牧工作进行监督检查和业务指导，对发现的问题，督促旗县区人民政府、苏木乡镇人民政府、街道办事处及时整改。 -/
def norm_c10702ffd8f8_15 : Norm := ⟨"市人民政府林业草原主管部门", "对旗县区人民政府、苏木乡镇人民政府、街道办事处的禁牧、休牧工作进行监督检查和业务指导，对发现的问题，督促旗县区人民政府、苏木乡镇人民政府、街道办事处及时整改", .require⟩
theorem cases_c10702ffd8f8_15 : Cases norm_c10702ffd8f8_15 .aligned .opposed := obligation _ _

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
-/
/- 原文节选　第六条　各级人民政府应当加强对科普工作的领导和管理，将其纳入国民经济和社会发展规划，为科普工作创造良好的条件和社会环境。 -/
def norm_db1eac3e8e24_6 : Norm := ⟨"各级人民政府", "加强对科普工作的领导和管理，将其纳入国民经济和社会发展规划，为科普工作创造良好的条件和社会环境", .require⟩
theorem cases_db1eac3e8e24_6 : Cases norm_db1eac3e8e24_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　教育行政部门应当把提高青少年的科学技术素质作为全面实施素质教育的重要内容，组织开展科普活动。 -/
def norm_db1eac3e8e24_9 : Norm := ⟨"教育行政部门", "把提高青少年的科学技术素质作为全面实施素质教育的重要内容，组织开展科普活动", .require⟩
theorem cases_db1eac3e8e24_9 : Cases norm_db1eac3e8e24_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　农村牧区基层组织应当根据当地经济与社会发展的需要，围绕科学生产、文明生活，开展科普工作。 -/
def norm_db1eac3e8e24_13 : Norm := ⟨"农村牧区基层组织", "根据当地经济与社会发展的需要，围绕科学生产、文明生活，开展科普工作", .require⟩
theorem cases_db1eac3e8e24_13 : Cases norm_db1eac3e8e24_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业应当结合技术改造、新产品开发，推广应用新技术、新工艺，组织职工开展技能培训、技术竞赛活动，普及科技知识，提高生产技能。 -/
def norm_db1eac3e8e24_14 : Norm := ⟨"企业", "结合技术改造、新产品开发，推广应用新技术、新工艺，组织职工开展技能培训、技术竞赛活动，普及科技知识，提高生产技能", .require⟩
theorem cases_db1eac3e8e24_14 : Cases norm_db1eac3e8e24_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当重点扶持农村牧区、边远贫困地区的科普工作。 -/
def norm_db1eac3e8e24_20 : Norm := ⟨"各级人民政府", "重点扶持农村牧区、边远贫困地区的科普工作", .require⟩
theorem cases_db1eac3e8e24_20 : Cases norm_db1eac3e8e24_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市和旗县区人民政府应当按照本辖区常住人口每人每年不低于0.5元的标准，将科普经费列入本级财政预算，专款专用，并随着财政收入的增长逐步增加。 -/
def norm_db1eac3e8e24_22 : Norm := ⟨"市和旗县区人民政府", "按照本辖区常住人口每人每年不低于0.5元的标准，将科普经费列入本级财政预算，专款专用，并随着财政收入的增长逐步增加", .require⟩
theorem cases_db1eac3e8e24_22 : Cases norm_db1eac3e8e24_22 .aligned .opposed := obligation _ _

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
-/
/- 原文节选　第九条　包头市人民政府应当将开发区的建设和发展纳入本市国民经济和社会发展规划，对开发区建设和发展给予积极支持，促进开发区的发展。 -/
def norm_5fef78e1f209_9 : Norm := ⟨"包头市人民政府", "将开发区的建设和发展纳入本市国民经济和社会发展规划，对开发区建设和发展给予积极支持，促进开发区的发展", .require⟩
theorem cases_5fef78e1f209_9 : Cases norm_5fef78e1f209_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　开发区内的高新技术企业应当接受开发区管委会的考核。 -/
def norm_5fef78e1f209_18 : Norm := ⟨"开发区内的高新技术企业", "接受开发区管委会的考核", .require⟩
theorem cases_5fef78e1f209_18 : Cases norm_5fef78e1f209_18 .aligned .opposed := obligation _ _

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
-/
/- 原文节选　第十九条　市和旗县区人民政府应当完善基本养老保险制度，保障老年人的基本生活。 -/
def norm_a54a85d9a01c_19 : Norm := ⟨"市和旗县区人民政府", "完善基本养老保险制度，保障老年人的基本生活", .require⟩
theorem cases_a54a85d9a01c_19 : Cases norm_a54a85d9a01c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和旗县区人民政府及有关部门应当完善基本医疗保险制度，制定基本医疗保险办法，对老年人给予照顾，保障老年人的基本医疗需要。 -/
def norm_a54a85d9a01c_20 : Norm := ⟨"市和旗县区人民政府及有关部门", "完善基本医疗保险制度，制定基本医疗保险办法，对老年人给予照顾，保障老年人的基本医疗需要", .require⟩
theorem cases_a54a85d9a01c_20 : Cases norm_a54a85d9a01c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市和旗县区人民政府应当建立和完善老年人福利制度，根据经济社会发展水平和老年人的实际需要，增加老年人的社会福利。 -/
def norm_a54a85d9a01c_22 : Norm := ⟨"市和旗县区人民政府", "建立和完善老年人福利制度，根据经济社会发展水平和老年人的实际需要，增加老年人的社会福利", .require⟩
theorem cases_a54a85d9a01c_22 : Cases norm_a54a85d9a01c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府及有关部门应当采取措施，发展城乡社区养老服务，鼓励、扶持专业服务机构及其他组织和个人为居家老年人提供生活照料、紧急救援、医疗护理、精神慰藉、心理疏导、家政服务等多种形式的服务。 -/
def norm_a54a85d9a01c_24 : Norm := ⟨"各级人民政府及有关部门", "采取措施，发展城乡社区养老服务，鼓励、扶持专业服务机构及其他组织和个人为居家老年人提供生活照料、紧急救援、医疗护理、精神慰藉、心理疏导、家政服务等多种形式的服务", .require⟩
theorem cases_a54a85d9a01c_24 : Cases norm_a54a85d9a01c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市和旗县区人民政府应当根据经济发展水平和老年人服务需求，逐步增加对养老服务的投入。 -/
def norm_a54a85d9a01c_27 : Norm := ⟨"市和旗县区人民政府", "根据经济发展水平和老年人服务需求，逐步增加对养老服务的投入", .require⟩
theorem cases_a54a85d9a01c_27 : Cases norm_a54a85d9a01c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市和旗县区人民政府及有关部门应当按照老年人口比例及分布情况，将养老服务设施建设纳入国土空间总体规划，按照人均用地不少于0.15平方米的标准，分区分级规划设置养老服务设施。 -/
def norm_a54a85d9a01c_28 : Norm := ⟨"市和旗县区人民政府及有关部门", "按照老年人口比例及分布情况，将养老服务设施建设纳入国土空间总体规划，按照人均用地不少于0.15平方米的标准，分区分级规划设置养老服务设施", .require⟩
theorem cases_a54a85d9a01c_28 : Cases norm_a54a85d9a01c_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市和旗县区人民政府及有关部门应当为老年人及时、便利地领取养老金、结算医疗费和享受其他物质帮助提供条件。 -/
def norm_a54a85d9a01c_36 : Norm := ⟨"市和旗县区人民政府及有关部门", "为老年人及时、便利地领取养老金、结算医疗费和享受其他物质帮助提供条件", .require⟩
theorem cases_a54a85d9a01c_36 : Cases norm_a54a85d9a01c_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　医疗机构应当为老年人就医提供方便，保障老年人优先就医。 -/
def norm_a54a85d9a01c_38 : Norm := ⟨"医疗机构", "为老年人就医提供方便，保障老年人优先就医", .require⟩
theorem cases_a54a85d9a01c_38 : Cases norm_a54a85d9a01c_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当为老年人参与社会发展创造条件。 -/
def norm_a54a85d9a01c_43 : Norm := ⟨"各级人民政府", "为老年人参与社会发展创造条件", .require⟩
theorem cases_a54a85d9a01c_43 : Cases norm_a54a85d9a01c_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市和旗县区人民政府应当保障老年人继续受教育的权利，对老年教育加强领导，统一规划，加大投入。 -/
def norm_a54a85d9a01c_45 : Norm := ⟨"市和旗县区人民政府", "保障老年人继续受教育的权利，对老年教育加强领导，统一规划，加大投入", .require⟩
theorem cases_a54a85d9a01c_45 : Cases norm_a54a85d9a01c_45 .aligned .opposed := obligation _ _

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
-/
/- 原文节选　第四条　市和长城所在地旗县区人民政府应当将长城保护经费纳入本级财政预算。 -/
def norm_ba4ec63e8bdc_4 : Norm := ⟨"市和长城所在地旗县区人民政府", "将长城保护经费纳入本级财政预算", .require⟩
theorem cases_ba4ec63e8bdc_4 : Cases norm_ba4ec63e8bdc_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市和长城所在地旗县区人民政府应当建立健全长城保护责任评估机制，每年对本行政区域内长城保存现状进行检查、评估，发现问题及时整改。 -/
def norm_ba4ec63e8bdc_5 : Norm := ⟨"市和长城所在地旗县区人民政府", "建立健全长城保护责任评估机制，每年对本行政区域内长城保存现状进行检查、评估，发现问题及时整改", .require⟩
theorem cases_ba4ec63e8bdc_5 : Cases norm_ba4ec63e8bdc_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和长城所在地旗县区人民政府及相关部门应当加强长城保护的宣传教育，普及长城保护的相关法律法规。 -/
def norm_ba4ec63e8bdc_9 : Norm := ⟨"市和长城所在地旗县区人民政府及相关部门", "加强长城保护的宣传教育，普及长城保护的相关法律法规", .require⟩
theorem cases_ba4ec63e8bdc_9 : Cases norm_ba4ec63e8bdc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和长城所在地旗县区人民政府文物主管部门应当设置长城违法行为举报平台。 -/
def norm_ba4ec63e8bdc_10 : Norm := ⟨"市和长城所在地旗县区人民政府文物主管部门", "设置长城违法行为举报平台", .require⟩
theorem cases_ba4ec63e8bdc_10 : Cases norm_ba4ec63e8bdc_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市和长城所在地旗县区人民政府文物主管部门应当建立长城执法巡查机制。 -/
def norm_ba4ec63e8bdc_17 : Norm := ⟨"市和长城所在地旗县区人民政府文物主管部门", "建立长城执法巡查机制", .require⟩
theorem cases_ba4ec63e8bdc_17 : Cases norm_ba4ec63e8bdc_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　长城所在地旗县区人民政府文物主管部门应当制定长城执法巡查计划和工作方案，实施定期执法巡查和专项执法巡查。 -/
def norm_ba4ec63e8bdc_18 : Norm := ⟨"长城所在地旗县区人民政府文物主管部门", "制定长城执法巡查计划和工作方案，实施定期执法巡查和专项执法巡查", .require⟩
theorem cases_ba4ec63e8bdc_18 : Cases norm_ba4ec63e8bdc_18 .aligned .opposed := obligation _ _

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
-/
/- 原文节选　第四条　市人民政府应当将专利工作纳入国民经济和社会发展规划。 -/
def norm_511dfeb2afa4_4 : Norm := ⟨"市人民政府", "将专利工作纳入国民经济和社会发展规划", .require⟩
theorem cases_511dfeb2afa4_4 : Cases norm_511dfeb2afa4_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当设立专利扶持资金，专项用于资助专利申请与保护、专利技术转化实施，奖励优秀专利项目。 -/
def norm_511dfeb2afa4_7 : Norm := ⟨"市人民政府", "设立专利扶持资金，专项用于资助专利申请与保护、专利技术转化实施，奖励优秀专利项目", .require⟩
theorem cases_511dfeb2afa4_7 : Cases norm_511dfeb2afa4_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市管理专利工作的部门应当支持企业、科研机构、高等院校制定专利战略，建立专利管理制度，培养专利管理人员。 -/
def norm_511dfeb2afa4_15 : Norm := ⟨"市管理专利工作的部门", "支持企业、科研机构、高等院校制定专利战略，建立专利管理制度，培养专利管理人员", .require⟩
theorem cases_511dfeb2afa4_15 : Cases norm_511dfeb2afa4_15 .aligned .opposed := obligation _ _

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
-/
/- 原文节选　第十四条　市人民政府应当组织相关部门对五当召保护范围和建设控制地带内的建筑物、构筑物的合法性进行定期的检查，危害五当召安全或者破坏其历史风貌的，要及时上报自治区人民政府处理。 -/
def norm_4028106d266e_14 : Norm := ⟨"市人民政府", "组织相关部门对五当召保护范围和建设控制地带内的建筑物、构筑物的合法性进行定期的检查，危害五当召安全或者破坏其历史风貌的，要及时上报自治区人民政府处理", .require⟩
theorem cases_4028106d266e_14 : Cases norm_4028106d266e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　五当召管理机构应当建立健全安全保卫和消防管理制度，制定火灾、水灾、地震等应急预案，配备符合消防安全要求的灭火器具以及专职或者兼职消防人员。 -/
def norm_4028106d266e_16 : Norm := ⟨"五当召管理机构", "建立健全安全保卫和消防管理制度，制定火灾、水灾、地震等应急预案，配备符合消防安全要求的灭火器具以及专职或者兼职消防人员", .require⟩
theorem cases_4028106d266e_16 : Cases norm_4028106d266e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　五当召管理机构应当区分文物等级，建立藏品档案和管理制度，并报市宗教事务部门和文物行政部门备案。 -/
def norm_4028106d266e_18 : Norm := ⟨"五当召管理机构", "区分文物等级，建立藏品档案和管理制度，并报市宗教事务部门和文物行政部门备案", .require⟩
theorem cases_4028106d266e_18 : Cases norm_4028106d266e_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　五当召管理机构应当设立五当召馆藏文物专库，并由专人负责保管。 -/
def norm_4028106d266e_19 : Norm := ⟨"五当召管理机构", "设立五当召馆藏文物专库，并由专人负责保管", .require⟩
theorem cases_4028106d266e_19 : Cases norm_4028106d266e_19 .aligned .opposed := obligation _ _

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
-/
/- 原文节选　第十条　公共职业介绍机构和职业中介机构应当在服务场所明示合法有效证照、服务项目、收费标准、监督机关名称和监督电话等，接受社会监督。 -/
def norm_114b03176ccc_10 : Norm := ⟨"公共职业介绍机构和职业中介机构", "在服务场所明示合法有效证照、服务项目、收费标准、监督机关名称和监督电话等，接受社会监督", .require⟩
theorem cases_114b03176ccc_10 : Cases norm_114b03176ccc_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旗县级以上人民政府应当支持和鼓励社会各方面开展多种类型的职业培训，提高劳动者职业技能和就业能力。 -/
def norm_114b03176ccc_18 : Norm := ⟨"旗县级以上人民政府", "支持和鼓励社会各方面开展多种类型的职业培训，提高劳动者职业技能和就业能力", .require⟩
theorem cases_114b03176ccc_18 : Cases norm_114b03176ccc_18 .aligned .opposed := obligation _ _

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_3cb1c0258161_6 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_3cb1c0258161_6 : Cases norm_3cb1c0258161_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。 -/
def norm_3cb1c0258161_7 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", .require⟩
theorem cases_3cb1c0258161_7 : Cases norm_3cb1c0258161_7 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　常务委员会应当健全地方性法规清理工作长效机制。 -/
def norm_3cb1c0258161_64 : Norm := ⟨"常务委员会", "健全地方性法规清理工作长效机制", .require⟩
theorem cases_3cb1c0258161_64 : Cases norm_3cb1c0258161_64 .aligned .opposed := obligation _ _

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
-/
/- 原文节选　第三十条　市人民政府及其有关部门应当统筹建设全市自然人、法人、电子证照、社会信用、自然资源和空间地理等基础数据库，建设完善宏观经济、健康医疗、社会保障、生态环保、应急管理、城市管理等专题数据库。 -/
def norm_bdab6769688f_30 : Norm := ⟨"市人民政府及其有关部门", "统筹建设全市自然人、法人、电子证照、社会信用、自然资源和空间地理等基础数据库，建设完善宏观经济、健康医疗、社会保障、生态环保、应急管理、城市管理等专题数据库", .require⟩
theorem cases_bdab6769688f_30 : Cases norm_bdab6769688f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当按照国家和自治区有关规定，编制并向社会公布工程建设项目分级分类审批事项清单和审批流程图，精简审批事项和环节，推行并联审批、多规合一、多图联审、多测合一、区域评估、联合竣工验收等方式，简化审批手续，提高审批效能。 -/
def norm_bdab6769688f_31 : Norm := ⟨"市人民政府", "按照国家和自治区有关规定，编制并向社会公布工程建设项目分级分类审批事项清单和审批流程图，精简审批事项和环节，推行并联审批、多规合一、多图联审、多测合一、区域评估、联合竣工验收等方式，简化审批手续，提高审批效能", .require⟩
theorem cases_bdab6769688f_31 : Cases norm_bdab6769688f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　不动产登记机构应当按照国家有关规定，加强部门协作，实行不动产登记、交易和缴税一窗受理、并行办理，实行不动产转移登记与水、电、气、热和通信网络过户协同办理，提供不动产登记信息网上查询和现场自助查询服务。 -/
def norm_bdab6769688f_32 : Norm := ⟨"不动产登记机构", "按照国家有关规定，加强部门协作，实行不动产登记、交易和缴税一窗受理、并行办理，实行不动产转移登记与水、电、气、热和通信网络过户协同办理，提供不动产登记信息网上查询和现场自助查询服务", .require⟩
theorem cases_bdab6769688f_32 : Cases norm_bdab6769688f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当推进市政公用设施联合办理，推动供水、排水、供电、供气、供热、通信网络等公用企业事业单位整合服务资源，开展业务协作。 -/
def norm_bdab6769688f_33 : Norm := ⟨"市人民政府", "推进市政公用设施联合办理，推动供水、排水、供电、供气、供热、通信网络等公用企业事业单位整合服务资源，开展业务协作", .require⟩
theorem cases_bdab6769688f_33 : Cases norm_bdab6769688f_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　行政执法机关应当严格按照法定权限和程序实施行政执法，健全行政执法自由裁量基准制度，依法规范、细化行政裁量权基准，并向社会公布。 -/
def norm_bdab6769688f_48 : Norm := ⟨"行政执法机关", "严格按照法定权限和程序实施行政执法，健全行政执法自由裁量基准制度，依法规范、细化行政裁量权基准，并向社会公布", .require⟩
theorem cases_bdab6769688f_48 : Cases norm_bdab6769688f_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　监察机关应当加强对公职人员推动优化营商环境工作的监督，畅通市场主体反映问题的渠道，严肃查处损害营商环境的违法违规行为。 -/
def norm_bdab6769688f_53 : Norm := ⟨"监察机关", "加强对公职人员推动优化营商环境工作的监督，畅通市场主体反映问题的渠道，严肃查处损害营商环境的违法违规行为", .require⟩
theorem cases_bdab6769688f_53 : Cases norm_bdab6769688f_53 .aligned .opposed := obligation _ _

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
-/
/- 原文节选　第二十七条　供水单位应当负责物业管理区域内分户终端计量装置及其以外设施设备或者入户端口以外设施设备的维修、养护、更新，并承担相关费用。 -/
def norm_dd076b7da067_27 : Norm := ⟨"供水单位", "负责物业管理区域内分户终端计量装置及其以外设施设备或者入户端口以外设施设备的维修、养护、更新，并承担相关费用", .require⟩
theorem cases_dd076b7da067_27 : Cases norm_dd076b7da067_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　供水单位应当建立供水设施巡查制度，定期对供水设施进行检查。 -/
def norm_dd076b7da067_32 : Norm := ⟨"供水单位", "建立供水设施巡查制度，定期对供水设施进行检查", .require⟩
theorem cases_dd076b7da067_32 : Cases norm_dd076b7da067_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　供水单位应当建立健全水质检测制度，设置水质检测机构，配备相应的检验技术人员和仪器设备，按照国家有关规定定期对原水、出厂水和公共供水管网水质进行检测。 -/
def norm_dd076b7da067_41 : Norm := ⟨"供水单位", "建立健全水质检测制度，设置水质检测机构，配备相应的检验技术人员和仪器设备，按照国家有关规定定期对原水、出厂水和公共供水管网水质进行检测", .require⟩
theorem cases_dd076b7da067_41 : Cases norm_dd076b7da067_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　供水单位应当保持正常的供水管网压力，按照国家有关规定设置管网测压点，做好水压监测工作。 -/
def norm_dd076b7da067_43 : Norm := ⟨"供水单位", "保持正常的供水管网压力，按照国家有关规定设置管网测压点，做好水压监测工作", .require⟩
theorem cases_dd076b7da067_43 : Cases norm_dd076b7da067_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　供水单位应当按照供水行业统计的要求，定期向供水主管部门报送相关统计资料。 -/
def norm_dd076b7da067_44 : Norm := ⟨"供水单位", "按照供水行业统计的要求，定期向供水主管部门报送相关统计资料", .require⟩
theorem cases_dd076b7da067_44 : Cases norm_dd076b7da067_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　供水单位应当建立供水服务承诺制度和受理投诉制度，设立专门的维修抢险队伍，设置用水户投诉电话和投诉接待人员，安排工作人员二十四小时值班。 -/
def norm_dd076b7da067_46 : Norm := ⟨"供水单位", "建立供水服务承诺制度和受理投诉制度，设立专门的维修抢险队伍，设置用水户投诉电话和投诉接待人员，安排工作人员二十四小时值班", .require⟩
theorem cases_dd076b7da067_46 : Cases norm_dd076b7da067_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　供水单位应当与用水户签订供用水合同，明确双方的权利义务。 -/
def norm_dd076b7da067_49 : Norm := ⟨"供水单位", "与用水户签订供用水合同，明确双方的权利义务", .require⟩
theorem cases_dd076b7da067_49 : Cases norm_dd076b7da067_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　供水单位应当按照有关规定确认用水户的用水性质，按照价格主管部门公布的供水价格标准，并按照实际用水量计收水费。 -/
def norm_dd076b7da067_54 : Norm := ⟨"供水单位", "按照有关规定确认用水户的用水性质，按照价格主管部门公布的供水价格标准，并按照实际用水量计收水费", .require⟩
theorem cases_dd076b7da067_54 : Cases norm_dd076b7da067_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　供水单位应当建立线上线下等多种服务渠道，便利用水户缴费、报装申请、查询水价水费等相关事项。 -/
def norm_dd076b7da067_55 : Norm := ⟨"供水单位", "建立线上线下等多种服务渠道，便利用水户缴费、报装申请、查询水价水费等相关事项", .require⟩
theorem cases_dd076b7da067_55 : Cases norm_dd076b7da067_55 .aligned .opposed := obligation _ _

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
-/
/- 原文节选　第五条　市和旗县区人民政府供热行政主管部门应当加强供热信息化建设，建立供热监管和服务信息平台，实现供热信息综合应用和数据共享。 -/
def norm_62d4cfe243e5_5 : Norm := ⟨"市和旗县区人民政府供热行政主管部门", "加强供热信息化建设，建立供热监管和服务信息平台，实现供热信息综合应用和数据共享", .require⟩
theorem cases_62d4cfe243e5_5 : Cases norm_62d4cfe243e5_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市供热行业协会应当积极促进行业自律，建立行业服务、协调、激励、惩戒、与政府相关部门沟通等机制，促进供热行业健康发展。 -/
def norm_62d4cfe243e5_6 : Norm := ⟨"市供热行业协会", "积极促进行业自律，建立行业服务、协调、激励、惩戒、与政府相关部门沟通等机制，促进供热行业健康发展", .require⟩
theorem cases_62d4cfe243e5_6 : Cases norm_62d4cfe243e5_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府供热行政主管部门应当会同有关部门，根据国土空间总体规划、能源发展规划编制中心城区规划范围内的供热专项规划，报请市人民政府批准后组织实施。 -/
def norm_62d4cfe243e5_8 : Norm := ⟨"市人民政府供热行政主管部门", "会同有关部门，根据国土空间总体规划、能源发展规划编制中心城区规划范围内的供热专项规划，报请市人民政府批准后组织实施", .require⟩
theorem cases_62d4cfe243e5_8 : Cases norm_62d4cfe243e5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和旗县区人民政府应当建立供热管网维修、养护、更新保障资金制度。 -/
def norm_62d4cfe243e5_12 : Norm := ⟨"市和旗县区人民政府", "建立供热管网维修、养护、更新保障资金制度", .require⟩
theorem cases_62d4cfe243e5_12 : Cases norm_62d4cfe243e5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　供热单位应当对供热范围内，热用户分户终端计量装置或者入户端口以外供热设施、设备承担维修、养护责任。 -/
def norm_62d4cfe243e5_13 : Norm := ⟨"供热单位", "对供热范围内，热用户分户终端计量装置或者入户端口以外供热设施、设备承担维修、养护责任", .require⟩
theorem cases_62d4cfe243e5_13 : Cases norm_62d4cfe243e5_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　热电联产的热源单位应当按照以热定电原则，合理制定供热期热电联产机组的电力生产供应计划，满足居民采暖热负荷需求。 -/
def norm_62d4cfe243e5_20 : Norm := ⟨"热电联产的热源单位", "按照以热定电原则，合理制定供热期热电联产机组的电力生产供应计划，满足居民采暖热负荷需求", .require⟩
theorem cases_62d4cfe243e5_20 : Cases norm_62d4cfe243e5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　热源单位和供热单位应当建立供热设施巡查制度，定期对供热设施进行检查。 -/
def norm_62d4cfe243e5_23 : Norm := ⟨"热源单位和供热单位", "建立供热设施巡查制度，定期对供热设施进行检查", .require⟩
theorem cases_62d4cfe243e5_23 : Cases norm_62d4cfe243e5_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　供热单位应当根据热用户的分布状况，设立方便热用户交费的收费点，开通网络智能交费。 -/
def norm_62d4cfe243e5_28 : Norm := ⟨"供热单位", "根据热用户的分布状况，设立方便热用户交费的收费点，开通网络智能交费", .require⟩
theorem cases_62d4cfe243e5_28 : Cases norm_62d4cfe243e5_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供热单位应当每年将供热设施的基本状况、供热范围和面积以及经营状况向市供热行政主管部门备案。 -/
def norm_62d4cfe243e5_31 : Norm := ⟨"供热单位", "每年将供热设施的基本状况、供热范围和面积以及经营状况向市供热行政主管部门备案", .require⟩
theorem cases_62d4cfe243e5_31 : Cases norm_62d4cfe243e5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府供热行政主管部门应当建立热源单位、供热单位综合信用评价制度，对热源单位、供热单位综合信用状况实行动态监控管理。 -/
def norm_62d4cfe243e5_33 : Norm := ⟨"市人民政府供热行政主管部门", "建立热源单位、供热单位综合信用评价制度，对热源单位、供热单位综合信用状况实行动态监控管理", .require⟩
theorem cases_62d4cfe243e5_33 : Cases norm_62d4cfe243e5_33 .aligned .opposed := obligation _ _

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
-/
/- 原文节选　第九条　农牧部门应当科学合理设置犬只检疫点，向社会公布并适时更新犬只检疫、狂犬病免疫点的名称、地址、联系方式等信息。 -/
def norm_b1f6bf4449de_9 : Norm := ⟨"农牧部门", "科学合理设置犬只检疫点，向社会公布并适时更新犬只检疫、狂犬病免疫点的名称、地址、联系方式等信息", .require⟩
theorem cases_b1f6bf4449de_9 : Cases norm_b1f6bf4449de_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公安机关应当为依法登记的犬只植入电子身份标识。 -/
def norm_b1f6bf4449de_11 : Norm := ⟨"公安机关", "为依法登记的犬只植入电子身份标识", .require⟩
theorem cases_b1f6bf4449de_11 : Cases norm_b1f6bf4449de_11 .aligned .opposed := obligation _ _

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
-/
/- 原文节选　第十三条　再生水运营单位应当建立健全再生水水质检测制度，配备相应的检验技术人员和仪器设备按照国家有关规定进行检测，或者委托具有相应资质的检测机构进行检测。 -/
def norm_17accc1d7e15_13 : Norm := ⟨"再生水运营单位", "建立健全再生水水质检测制度，配备相应的检验技术人员和仪器设备按照国家有关规定进行检测，或者委托具有相应资质的检测机构进行检测", .require⟩
theorem cases_17accc1d7e15_13 : Cases norm_17accc1d7e15_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　再生水运营单位应当具备与再生水供水规模相适应的再生水利用设施、运营资金、专业技术力量、应急抢险队伍及设备，具有完善的安全生产管理制度和服务规范。 -/
def norm_17accc1d7e15_18 : Norm := ⟨"再生水运营单位", "具备与再生水供水规模相适应的再生水利用设施、运营资金、专业技术力量、应急抢险队伍及设备，具有完善的安全生产管理制度和服务规范", .require⟩
theorem cases_17accc1d7e15_18 : Cases norm_17accc1d7e15_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　再生水运营单位应当编制再生水利用突发事件应急预案。 -/
def norm_17accc1d7e15_24 : Norm := ⟨"再生水运营单位", "编制再生水利用突发事件应急预案", .require⟩
theorem cases_17accc1d7e15_24 : Cases norm_17accc1d7e15_24 .aligned .opposed := obligation _ _

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
-/
/- 原文节选　第六条　用人单位应当依法制定工资支付制度，并向本单位劳动者公布，同时报劳动保障行政部门备案。 -/
def norm_14d503fd401a_6 : Norm := ⟨"用人单位", "依法制定工资支付制度，并向本单位劳动者公布，同时报劳动保障行政部门备案", .require⟩
theorem cases_14d503fd401a_6 : Cases norm_14d503fd401a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　用人单位应当将工资支付给劳动者本人，并向劳动者本人提供支付清单。 -/
def norm_14d503fd401a_10 : Norm := ⟨"用人单位", "将工资支付给劳动者本人，并向劳动者本人提供支付清单", .require⟩
theorem cases_14d503fd401a_10 : Cases norm_14d503fd401a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　用本单位应当每月至少向劳动者支付一次工资。 -/
def norm_14d503fd401a_12 : Norm := ⟨"用本单位", "每月至少向劳动者支付一次工资", .require⟩
theorem cases_14d503fd401a_12 : Cases norm_14d503fd401a_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　劳动保障行政部门应当建立工资支付监督预警制度，对发生拖欠或者克扣工资行为的用人单位，将其不良行为记入档案，视其拖欠工资情况分别列入监控和警示名单。 -/
def norm_14d503fd401a_25 : Norm := ⟨"劳动保障行政部门", "建立工资支付监督预警制度，对发生拖欠或者克扣工资行为的用人单位，将其不良行为记入档案，视其拖欠工资情况分别列入监控和警示名单", .require⟩
theorem cases_14d503fd401a_25 : Cases norm_14d503fd401a_25 .aligned .opposed := obligation _ _

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
-/
/- 原文节选　第二十六条　任何组织和个人不得擅自设置、拆除、移动、涂改、遮挡、损毁地名标志。 -/
def norm_be39493878b4_26 : Norm := ⟨"任何组织和个人", "擅自设置、拆除、移动、涂改、遮挡、损毁地名标志", .forbid⟩
theorem cases_be39493878b4_26 : Cases norm_be39493878b4_26 .opposed .aligned := prohibition _ _

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
-/
/- 原文节选　第四十八条　城乡规划主管部门不得在城乡规划确定的建设用地范围以外做出规划许可。 -/
def norm_4bcc27febdad_48 : Norm := ⟨"城乡规划主管部门", "在城乡规划确定的建设用地范围以外做出规划许可", .forbid⟩
theorem cases_4bcc27febdad_48 : Cases norm_4bcc27febdad_48 .opposed .aligned := prohibition _ _

/- 原文节选　第六十八条　各级人民政府应当向本级人民代表大会常务委员会或者苏木乡镇人民代表大会报告城乡规划的实施情况，并接受监督。 -/
def norm_4bcc27febdad_68 : Norm := ⟨"各级人民政府", "向本级人民代表大会常务委员会或者苏木乡镇人民代表大会报告城乡规划的实施情况，并接受监督", .require⟩
theorem cases_4bcc27febdad_68 : Cases norm_4bcc27febdad_68 .aligned .opposed := obligation _ _

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
-/
/- 原文节选　第十三条　城市公共交通主管部门应当根据社会公众出行便利、城市公共汽车线网优化等需要，组织运营企业提供社区公交、定制公交、夜间公交等多样化服务。 -/
def norm_843d252c2bb0_13 : Norm := ⟨"城市公共交通主管部门", "根据社会公众出行便利、城市公共汽车线网优化等需要，组织运营企业提供社区公交、定制公交、夜间公交等多样化服务", .require⟩
theorem cases_843d252c2bb0_13 : Cases norm_843d252c2bb0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　运营企业应当按照有关规定和标准对城市公共汽车客运服务设施进行日常维修、保养，保持其技术状况、安全性能符合国家标准，维护场站的正常运营秩序。 -/
def norm_843d252c2bb0_14 : Norm := ⟨"运营企业", "按照有关规定和标准对城市公共汽车客运服务设施进行日常维修、保养，保持其技术状况、安全性能符合国家标准，维护场站的正常运营秩序", .require⟩
theorem cases_843d252c2bb0_14 : Cases norm_843d252c2bb0_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　运营企业应当按照线路特许经营协议确定的数量、车型配备符合有关标准规定的城市公共汽车车辆，并在运营开始前将车辆配备情况报城市公共交通主管部门备案。 -/
def norm_843d252c2bb0_30 : Norm := ⟨"运营企业", "按照线路特许经营协议确定的数量、车型配备符合有关标准规定的城市公共汽车车辆，并在运营开始前将车辆配备情况报城市公共交通主管部门备案", .require⟩
theorem cases_843d252c2bb0_30 : Cases norm_843d252c2bb0_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　运营企业应当制定城市公共汽车客运安全操作规程，对从业人员加强安全管理。 -/
def norm_843d252c2bb0_38 : Norm := ⟨"运营企业", "制定城市公共汽车客运安全操作规程，对从业人员加强安全管理", .require⟩
theorem cases_843d252c2bb0_38 : Cases norm_843d252c2bb0_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　运营企业应当根据城市公共汽车客运突发事件应急预案，制定本企业的应急预案，并定期演练。 -/
def norm_843d252c2bb0_41 : Norm := ⟨"运营企业", "根据城市公共汽车客运突发事件应急预案，制定本企业的应急预案，并定期演练", .require⟩
theorem cases_843d252c2bb0_41 : Cases norm_843d252c2bb0_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城市公共交通主管部门应当建立运营企业服务质量评价制度，定期对运营企业的服务质量进行评价并向社会公布，评价结果作为衡量运营企业运营绩效、发放政府补贴和线路运营权管理等的依据。 -/
def norm_843d252c2bb0_44 : Norm := ⟨"城市公共交通主管部门", "建立运营企业服务质量评价制度，定期对运营企业的服务质量进行评价并向社会公布，评价结果作为衡量运营企业运营绩效、发放政府补贴和线路运营权管理等的依据", .require⟩
theorem cases_843d252c2bb0_44 : Cases norm_843d252c2bb0_44 .aligned .opposed := obligation _ _

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
-/
/- 原文节选　第六条　房地产开发企业必须领取《房地产开发企业资质证书》和营业执照。 -/
def norm_8b7e46a3ca14_6 : Norm := ⟨"房地产开发企业", "领取《房地产开发企业资质证书》和营业执照", .require⟩
theorem cases_8b7e46a3ca14_6 : Cases norm_8b7e46a3ca14_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　房地产开发企业应当向房产行政主管部门领取《房地产开发项目手册》，并按照规定的项目如实记录，定期报送房产行政主管部门验核。 -/
def norm_8b7e46a3ca14_13 : Norm := ⟨"房地产开发企业", "向房产行政主管部门领取《房地产开发项目手册》，并按照规定的项目如实记录，定期报送房产行政主管部门验核", .require⟩
theorem cases_8b7e46a3ca14_13 : Cases norm_8b7e46a3ca14_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　房地产开发企业应当在商品房交付使用时，向购买人提供住宅质量保证书和住宅使用说明书。 -/
def norm_8b7e46a3ca14_22 : Norm := ⟨"房地产开发企业", "在商品房交付使用时，向购买人提供住宅质量保证书和住宅使用说明书", .require⟩
theorem cases_8b7e46a3ca14_22 : Cases norm_8b7e46a3ca14_22 .aligned .opposed := obligation _ _

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
-/
/- 原文节选　第九条　市人民政府应当建立健全城市体检评估制度。 -/
def norm_ece0151f5db6_9 : Norm := ⟨"市人民政府", "建立健全城市体检评估制度", .require⟩
theorem cases_ece0151f5db6_9 : Cases norm_ece0151f5db6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府城市更新主管部门应当根据国土空间总体规划、城市体检评估结果，会同有关部门编制中心城区规划范围内的城市更新专项规划，经市人民政府批准后，向社会公布，并组织实施。 -/
def norm_ece0151f5db6_10 : Norm := ⟨"市人民政府城市更新主管部门", "根据国土空间总体规划、城市体检评估结果，会同有关部门编制中心城区规划范围内的城市更新专项规划，经市人民政府批准后，向社会公布，并组织实施", .require⟩
theorem cases_ece0151f5db6_10 : Cases norm_ece0151f5db6_10 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府应当建立房屋全生命周期安全管理制度。 -/
def norm_ece0151f5db6_47 : Norm := ⟨"市人民政府", "建立房屋全生命周期安全管理制度", .require⟩
theorem cases_ece0151f5db6_47 : Cases norm_ece0151f5db6_47 .aligned .opposed := obligation _ _

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
-/
/- 原文节选　第八条　市人民政府城市绿化主管部门应当会同同级自然资源主管部门组织编制本市城市绿地系统规划，经市人民政府批准后向社会公布实施并报上一级城市绿化主管部门备案。 -/
def norm_fb6ea4ccd338_8 : Norm := ⟨"市人民政府城市绿化主管部门", "会同同级自然资源主管部门组织编制本市城市绿地系统规划，经市人民政府批准后向社会公布实施并报上一级城市绿化主管部门备案", .require⟩
theorem cases_fb6ea4ccd338_8 : Cases norm_fb6ea4ccd338_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府自然资源主管部门应当会同同级城市绿化主管部门按照国土空间详细规划和城市绿地系统规划确定绿化用地的界线和具体坐标，向社会公布。 -/
def norm_fb6ea4ccd338_10 : Norm := ⟨"市人民政府自然资源主管部门", "会同同级城市绿化主管部门按照国土空间详细规划和城市绿地系统规划确定绿化用地的界线和具体坐标，向社会公布", .require⟩
theorem cases_fb6ea4ccd338_10 : Cases norm_fb6ea4ccd338_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建设单位应当按照批准的绿化工程设计方案建设。 -/
def norm_fb6ea4ccd338_14 : Norm := ⟨"建设单位", "按照批准的绿化工程设计方案建设", .require⟩
theorem cases_fb6ea4ccd338_14 : Cases norm_fb6ea4ccd338_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当在公园绿地、居住用地附属绿地和单位附属绿地醒目的地方设置绿地平面图。 -/
def norm_fb6ea4ccd338_16 : Norm := ⟨"建设单位", "在公园绿地、居住用地附属绿地和单位附属绿地醒目的地方设置绿地平面图", .require⟩
theorem cases_fb6ea4ccd338_16 : Cases norm_fb6ea4ccd338_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市绿地管护单位应当在植物死亡后及时清理，在第一个绿化季节进行补植更新，并由市、区人民政府城市绿化主管部门进行监督。 -/
def norm_fb6ea4ccd338_26 : Norm := ⟨"城市绿地管护单位", "在植物死亡后及时清理，在第一个绿化季节进行补植更新，并由市、区人民政府城市绿化主管部门进行监督", .require⟩
theorem cases_fb6ea4ccd338_26 : Cases norm_fb6ea4ccd338_26 .aligned .opposed := obligation _ _

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
-/
/- 原文节选　第五条　市和旗县区人民政府应当根据中国妇女发展纲要并结合实际，制定和组织实施本行政区域妇女发展规划，并纳入国民经济和社会发展规划。 -/
def norm_a0e9d924ed5c_5 : Norm := ⟨"市和旗县区人民政府", "根据中国妇女发展纲要并结合实际，制定和组织实施本行政区域妇女发展规划，并纳入国民经济和社会发展规划", .require⟩
theorem cases_a0e9d924ed5c_5 : Cases norm_a0e9d924ed5c_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　妇女（儿童）工作委员会成员单位应当在各自的职责范围内做好妇女权益保障工作。 -/
def norm_a0e9d924ed5c_7 : Norm := ⟨"妇女（儿童）工作委员会成员单位", "在各自的职责范围内做好妇女权益保障工作", .require⟩
theorem cases_a0e9d924ed5c_7 : Cases norm_a0e9d924ed5c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当有计划地组织妇女接受职业教育和就业创业培训，提高女性劳动技能素质和就业创业能力。 -/
def norm_a0e9d924ed5c_19 : Norm := ⟨"各级人民政府", "有计划地组织妇女接受职业教育和就业创业培训，提高女性劳动技能素质和就业创业能力", .require⟩
theorem cases_a0e9d924ed5c_19 : Cases norm_a0e9d924ed5c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　已经建立工会的用人单位应当实行女职工特殊权益保护专项集体合同制度，保护女职工结婚、怀孕、生育、哺乳等方面的特殊权益。 -/
def norm_a0e9d924ed5c_22 : Norm := ⟨"已经建立工会的用人单位", "实行女职工特殊权益保护专项集体合同制度，保护女职工结婚、怀孕、生育、哺乳等方面的特殊权益", .require⟩
theorem cases_a0e9d924ed5c_22 : Cases norm_a0e9d924ed5c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当完善社会救助和发展福利事业，保证符合条件的丧失劳动能力、无生活来源的妇女和单亲贫困母亲享受最低生活保障。 -/
def norm_a0e9d924ed5c_27 : Norm := ⟨"各级人民政府", "完善社会救助和发展福利事业，保证符合条件的丧失劳动能力、无生活来源的妇女和单亲贫困母亲享受最低生活保障", .require⟩
theorem cases_a0e9d924ed5c_27 : Cases norm_a0e9d924ed5c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市和旗县区人民政府卫生健康部门应当将妇科病的检查和防治纳入工作规划，定期为农村牧区和街道妇女进行妇科普查。 -/
def norm_a0e9d924ed5c_29 : Norm := ⟨"市和旗县区人民政府卫生健康部门", "将妇科病的检查和防治纳入工作规划，定期为农村牧区和街道妇女进行妇科普查", .require⟩
theorem cases_a0e9d924ed5c_29 : Cases norm_a0e9d924ed5c_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　公安机关应当将家庭暴力案件纳入受理范围，及时出警，制止正在实施的家庭暴力行为。 -/
def norm_a0e9d924ed5c_45 : Norm := ⟨"公安机关", "将家庭暴力案件纳入受理范围，及时出警，制止正在实施的家庭暴力行为", .require⟩
theorem cases_a0e9d924ed5c_45 : Cases norm_a0e9d924ed5c_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级人民政府应当根据实际情况设立或者指定家庭暴力庇护场所，为遭受家庭暴力暂时不能归家的受害妇女提供临时救助。 -/
def norm_a0e9d924ed5c_47 : Norm := ⟨"各级人民政府", "根据实际情况设立或者指定家庭暴力庇护场所，为遭受家庭暴力暂时不能归家的受害妇女提供临时救助", .require⟩
theorem cases_a0e9d924ed5c_47 : Cases norm_a0e9d924ed5c_47 .aligned .opposed := obligation _ _

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
-/
/- 原文节选　第五条　国家机关应当加强法治宣传教育，推进法治教育和德治教育相结合，把文明行为促进纳入法治宣传教育。 -/
def norm_c2caa68dc84c_5 : Norm := ⟨"国家机关", "加强法治宣传教育，推进法治教育和德治教育相结合，把文明行为促进纳入法治宣传教育", .require⟩
theorem cases_c2caa68dc84c_5 : Cases norm_c2caa68dc84c_5 .aligned .opposed := obligation _ _

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
-/
/- 原文节选　第八条　市人民政府市政设施主管部门应当会同同级发展改革、公安、财政、自然资源、住房和城乡建设、生态环境、交通运输、水务等部门，根据市级国土空间总体规划及相关规划，编制中心城区规划范围内的市政设施专项规划，报市人民政府批准后组织实施。 -/
def norm_2adbdcce9b70_8 : Norm := ⟨"市人民政府市政设施主管部门", "会同同级发展改革、公安、财政、自然资源、住房和城乡建设、生态环境、交通运输、水务等部门，根据市级国土空间总体规划及相关规划，编制中心城区规划范围内的市政设施专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_2adbdcce9b70_8 : Cases norm_2adbdcce9b70_8 .aligned .opposed := obligation _ _

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
-/
/- 原文节选　第八条　工程施工单位应当编制建筑垃圾处理方案，采取污染防治措施，并报旗县区人民政府市容环境卫生主管部门备案。 -/
def norm_93474a5f59a9_8 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，采取污染防治措施，并报旗县区人民政府市容环境卫生主管部门备案", .require⟩
theorem cases_93474a5f59a9_8 : Cases norm_93474a5f59a9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府市容环境卫生主管部门应当制定建筑垃圾暂存设施、场所设置规范，并向社会公布。 -/
def norm_93474a5f59a9_10 : Norm := ⟨"市人民政府市容环境卫生主管部门", "制定建筑垃圾暂存设施、场所设置规范，并向社会公布", .require⟩
theorem cases_93474a5f59a9_10 : Cases norm_93474a5f59a9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建筑垃圾运输单位应当将建筑垃圾运送至依法设立的建筑垃圾贮存点、消纳场、综合利用场。 -/
def norm_93474a5f59a9_13 : Norm := ⟨"建筑垃圾运输单位", "将建筑垃圾运送至依法设立的建筑垃圾贮存点、消纳场、综合利用场", .require⟩
theorem cases_93474a5f59a9_13 : Cases norm_93474a5f59a9_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当制定建筑垃圾综合利用扶持和优惠政策，扶持和发展建筑垃圾综合利用项目，鼓励企业加强对建筑垃圾综合利用的研究开发与转化应用，提高建筑垃圾综合利用的水平。 -/
def norm_93474a5f59a9_20 : Norm := ⟨"市人民政府", "制定建筑垃圾综合利用扶持和优惠政策，扶持和发展建筑垃圾综合利用项目，鼓励企业加强对建筑垃圾综合利用的研究开发与转化应用，提高建筑垃圾综合利用的水平", .require⟩
theorem cases_93474a5f59a9_20 : Cases norm_93474a5f59a9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市和旗县区人民政府市容环境卫生主管部门应当推动建立健全建筑垃圾产生、收集、贮存、运输、消纳、利用等全过程监控系统和管理信息系统，实现动态管理。 -/
def norm_93474a5f59a9_26 : Norm := ⟨"市和旗县区人民政府市容环境卫生主管部门", "推动建立健全建筑垃圾产生、收集、贮存、运输、消纳、利用等全过程监控系统和管理信息系统，实现动态管理", .require⟩
theorem cases_93474a5f59a9_26 : Cases norm_93474a5f59a9_26 .aligned .opposed := obligation _ _

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
-/
/- 原文节选　第七条　志愿服务组织应当在所在地志愿服务指导委员会备案，并接受其监督和管理。 -/
def norm_194f17f0e88d_7 : Norm := ⟨"志愿服务组织", "在所在地志愿服务指导委员会备案，并接受其监督和管理", .require⟩
theorem cases_194f17f0e88d_7 : Cases norm_194f17f0e88d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　志愿服务组织应当根据需要对志愿者进行相关知识、技能的培训。 -/
def norm_194f17f0e88d_10 : Norm := ⟨"志愿服务组织", "根据需要对志愿者进行相关知识、技能的培训", .require⟩
theorem cases_194f17f0e88d_10 : Cases norm_194f17f0e88d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　志愿服务组织应当为志愿者建立记载志愿者个人情况、志愿服务情况和培训经历的志愿者服务档案。 -/
def norm_194f17f0e88d_12 : Norm := ⟨"志愿服务组织", "为志愿者建立记载志愿者个人情况、志愿服务情况和培训经历的志愿者服务档案", .require⟩
theorem cases_194f17f0e88d_12 : Cases norm_194f17f0e88d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　志愿服务组织应当免费向志愿者颁发志愿服务证和志愿服务标识。 -/
def norm_194f17f0e88d_15 : Norm := ⟨"志愿服务组织", "免费向志愿者颁发志愿服务证和志愿服务标识", .require⟩
theorem cases_194f17f0e88d_15 : Cases norm_194f17f0e88d_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　志愿服务组织应当按照志愿服务时间、志愿服务绩效、志愿服务社会影响等条件申报志愿者星级评定。 -/
def norm_194f17f0e88d_31 : Norm := ⟨"志愿服务组织", "按照志愿服务时间、志愿服务绩效、志愿服务社会影响等条件申报志愿者星级评定", .require⟩
theorem cases_194f17f0e88d_31 : Cases norm_194f17f0e88d_31 .aligned .opposed := obligation _ _

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
-/
/- 原文节选　第十八条　学校应当实施素质教育，遵循教育规律和未成年人身心发展特点，按照国家、自治区规定的教育教学内容、课程设置和课时要求开展教育教学活动，将德育、智育、体育、美育、劳动有机统一在教育教学活动中，注重培养未成年人独立思考能力、创新能力和实践能力，促进未成年人全面发展。 -/
def norm_99d6c6655cee_18 : Norm := ⟨"学校", "实施素质教育，遵循教育规律和未成年人身心发展特点，按照国家、自治区规定的教育教学内容、课程设置和课时要求开展教育教学活动，将德育、智育、体育、美育、劳动有机统一在教育教学活动中，注重培养未成年人独立思考能力、创新能力和实践能力，促进未成年人全面发展", .require⟩
theorem cases_99d6c6655cee_18 : Cases norm_99d6c6655cee_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当设置专门心理咨询场所，配备心理健康和生理卫生健康指导教师，有针对性、适时地对未成年人进行生理、心理健康和青春期教育，接受未成年人的心理咨询，对有行为偏差、心理障碍的未成年人给予相应的辅导。 -/
def norm_99d6c6655cee_19 : Norm := ⟨"学校", "设置专门心理咨询场所，配备心理健康和生理卫生健康指导教师，有针对性、适时地对未成年人进行生理、心理健康和青春期教育，接受未成年人的心理咨询，对有行为偏差、心理障碍的未成年人给予相应的辅导", .require⟩
theorem cases_99d6c6655cee_19 : Cases norm_99d6c6655cee_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　学校应当制定应对洪水、地震、火灾、传染性疾病、食物中毒、意外伤害等突发事件应急预案，配备相应设施并组织开展应急演练。 -/
def norm_99d6c6655cee_23 : Norm := ⟨"学校", "制定应对洪水、地震、火灾、传染性疾病、食物中毒、意外伤害等突发事件应急预案，配备相应设施并组织开展应急演练", .require⟩
theorem cases_99d6c6655cee_23 : Cases norm_99d6c6655cee_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　学校应当建立留守未成年人情况登记、监护人联系、结对帮扶、寄宿优先制度，在学习、生活等方面关心、爱护和帮助留守未成年人，有针对性地开展教育和管理工作。 -/
def norm_99d6c6655cee_24 : Norm := ⟨"学校", "建立留守未成年人情况登记、监护人联系、结对帮扶、寄宿优先制度，在学习、生活等方面关心、爱护和帮助留守未成年人，有针对性地开展教育和管理工作", .require⟩
theorem cases_99d6c6655cee_24 : Cases norm_99d6c6655cee_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　广播电影电视等传媒行业主管部门应当加强对传媒行业的监督和指导，督促传媒行业建立、健全自律管理的各项制度，防止传媒活动或者产品内容对未成年人造成不良影响。 -/
def norm_99d6c6655cee_37 : Norm := ⟨"广播电影电视等传媒行业主管部门", "加强对传媒行业的监督和指导，督促传媒行业建立、健全自律管理的各项制度，防止传媒活动或者产品内容对未成年人造成不良影响", .require⟩
theorem cases_99d6c6655cee_37 : Cases norm_99d6c6655cee_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　公安机关交通管理部门应当加强学校周边的道路交通安全管理，在门口以及其他未成年人集中出入的交通道口，设置明显的禁停、警示、让行、限速标志和必要的交通安全保护设施。 -/
def norm_99d6c6655cee_39 : Norm := ⟨"公安机关交通管理部门", "加强学校周边的道路交通安全管理，在门口以及其他未成年人集中出入的交通道口，设置明显的禁停、警示、让行、限速标志和必要的交通安全保护设施", .require⟩
theorem cases_99d6c6655cee_39 : Cases norm_99d6c6655cee_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　人力资源和社会保障部门应当加强对用人单位用工的监督检查，依法查处非法招用未满十六周岁未成年人、不执行未成年工特殊保护规定的违法行为。 -/
def norm_99d6c6655cee_43 : Norm := ⟨"人力资源和社会保障部门", "加强对用人单位用工的监督检查，依法查处非法招用未满十六周岁未成年人、不执行未成年工特殊保护规定的违法行为", .require⟩
theorem cases_99d6c6655cee_43 : Cases norm_99d6c6655cee_43 .aligned .opposed := obligation _ _

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
-/
/- 原文节选　第十条　任何单位和个人不得侵占、损毁或者擅自移动气象灾害防御设施。 -/
def norm_fbcaefad7311_10 : Norm := ⟨"任何单位和个人", "侵占、损毁或者擅自移动气象灾害防御设施", .forbid⟩
theorem cases_fbcaefad7311_10 : Cases norm_fbcaefad7311_10 .opposed .aligned := prohibition _ _

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
-/
/- 原文节选　第七条　市和旗县区人民政府应当依据水土流失调查结果，按照国家有关规定划定并公告本行政区域水土流失重点预防区、重点治理区和水土流失严重、生态脆弱区域。 -/
def norm_c36a0377ffda_7 : Norm := ⟨"市和旗县区人民政府", "依据水土流失调查结果，按照国家有关规定划定并公告本行政区域水土流失重点预防区、重点治理区和水土流失严重、生态脆弱区域", .require⟩
theorem cases_c36a0377ffda_7 : Cases norm_c36a0377ffda_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当按照水土保持规划确定的任务安排相应比例的专项经费，用于治理因自然因素造成的水土流失和投资建设公共水土保持设施。 -/
def norm_c36a0377ffda_24 : Norm := ⟨"各级人民政府", "按照水土保持规划确定的任务安排相应比例的专项经费，用于治理因自然因素造成的水土流失和投资建设公共水土保持设施", .require⟩
theorem cases_c36a0377ffda_24 : Cases norm_c36a0377ffda_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市和旗县区人民政府水行政主管部门应当加强对承担水土保持治理工作相关单位和个人的协调、服务，并建立健全工作联系制度。 -/
def norm_c36a0377ffda_26 : Norm := ⟨"市和旗县区人民政府水行政主管部门", "加强对承担水土保持治理工作相关单位和个人的协调、服务，并建立健全工作联系制度", .require⟩
theorem cases_c36a0377ffda_26 : Cases norm_c36a0377ffda_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市和旗县区人民政府水行政主管部门应当推动水土保持监测体系建设，充分发挥监测网络的作用，对水土流失情况进行动态监测，并将造成严重水土流失的单位确定为水土保持重点监督单位，定期检查水土保持方案的落实情况。 -/
def norm_c36a0377ffda_27 : Norm := ⟨"市和旗县区人民政府水行政主管部门", "推动水土保持监测体系建设，充分发挥监测网络的作用，对水土流失情况进行动态监测，并将造成严重水土流失的单位确定为水土保持重点监督单位，定期检查水土保持方案的落实情况", .require⟩
theorem cases_c36a0377ffda_27 : Cases norm_c36a0377ffda_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市和旗县区人民政府水行政主管部门应当加强对重点预防区、重点治理区的日常监督检查，防止因生产、采矿、修路等开发建设项目造成人为水土流失。 -/
def norm_c36a0377ffda_30 : Norm := ⟨"市和旗县区人民政府水行政主管部门", "加强对重点预防区、重点治理区的日常监督检查，防止因生产、采矿、修路等开发建设项目造成人为水土流失", .require⟩
theorem cases_c36a0377ffda_30 : Cases norm_c36a0377ffda_30 .aligned .opposed := obligation _ _

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
-/
/- 原文节选　第四条　市和旗县区人民政府应当将水资源保护、开发、利用、节约和管理纳入本级国民经济和社会发展规划，保障资金投入，促进水资源可持续利用。 -/
def norm_58721e56d333_4 : Norm := ⟨"市和旗县区人民政府", "将水资源保护、开发、利用、节约和管理纳入本级国民经济和社会发展规划，保障资金投入，促进水资源可持续利用", .require⟩
theorem cases_58721e56d333_4 : Cases norm_58721e56d333_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和旗县区人民政府及其有关部门应当加强水资源节约保护的宣传教育，提高公民节水、护水和依法用水的意识。 -/
def norm_58721e56d333_7 : Norm := ⟨"市和旗县区人民政府及其有关部门", "加强水资源节约保护的宣传教育，提高公民节水、护水和依法用水的意识", .require⟩
theorem cases_58721e56d333_7 : Cases norm_58721e56d333_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和旗县区人民政府应当组织编制本行政区域地下水超采（载）区治理方案，有计划地削减地下水超采（载）量，限期达到采补平衡。 -/
def norm_58721e56d333_10 : Norm := ⟨"市和旗县区人民政府", "组织编制本行政区域地下水超采（载）区治理方案，有计划地削减地下水超采（载）量，限期达到采补平衡", .require⟩
theorem cases_58721e56d333_10 : Cases norm_58721e56d333_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市和旗县区人民政府应当根据经济社会发展需要、水资源状况和上级节水规划，组织编制本行政区域的节水规划。 -/
def norm_58721e56d333_13 : Norm := ⟨"市和旗县区人民政府", "根据经济社会发展需要、水资源状况和上级节水规划，组织编制本行政区域的节水规划", .require⟩
theorem cases_58721e56d333_13 : Cases norm_58721e56d333_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市和旗县区人民政府应当实行节水目标责任制，将用水总量控制目标和节水主要指标纳入经济社会发展综合评价体系，并作为约束性指标纳入市人民政府相关部门和旗县区人民政府年度综合考评。 -/
def norm_58721e56d333_14 : Norm := ⟨"市和旗县区人民政府", "实行节水目标责任制，将用水总量控制目标和节水主要指标纳入经济社会发展综合评价体系，并作为约束性指标纳入市人民政府相关部门和旗县区人民政府年度综合考评", .require⟩
theorem cases_58721e56d333_14 : Cases norm_58721e56d333_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旗县区人民政府水行政主管部门应当根据用水户的用水权或者用水计划，对实施计划用水管理用水户的用水效率进行年度考核。 -/
def norm_58721e56d333_18 : Norm := ⟨"旗县区人民政府水行政主管部门", "根据用水户的用水权或者用水计划，对实施计划用水管理用水户的用水效率进行年度考核", .require⟩
theorem cases_58721e56d333_18 : Cases norm_58721e56d333_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市和旗县区人民政府水行政主管部门应当对重点用水户定期开展用水审计，编制用水审计报告。 -/
def norm_58721e56d333_19 : Norm := ⟨"市和旗县区人民政府水行政主管部门", "对重点用水户定期开展用水审计，编制用水审计报告", .require⟩
theorem cases_58721e56d333_19 : Cases norm_58721e56d333_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和旗县区人民政府应当优化农业产业布局，推进高标准农田建设、改造和管护，发展高效节水农业，推广喷灌、微灌、滴灌、低压管道输水灌溉、集雨补灌、水肥一体化、覆盖保墒等技术。 -/
def norm_58721e56d333_20 : Norm := ⟨"市和旗县区人民政府", "优化农业产业布局，推进高标准农田建设、改造和管护，发展高效节水农业，推广喷灌、微灌、滴灌、低压管道输水灌溉、集雨补灌、水肥一体化、覆盖保墒等技术", .require⟩
theorem cases_58721e56d333_20 : Cases norm_58721e56d333_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和旗县区人民政府应当根据本行政区域水资源自然禀赋和经济社会发展需要，调整优化产业结构、产业布局和产业规模，严格限制高耗水产业。 -/
def norm_58721e56d333_21 : Norm := ⟨"市和旗县区人民政府", "根据本行政区域水资源自然禀赋和经济社会发展需要，调整优化产业结构、产业布局和产业规模，严格限制高耗水产业", .require⟩
theorem cases_58721e56d333_21 : Cases norm_58721e56d333_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市和旗县区人民政府应当积极推广节水型生活用水器具，鼓励和倡导居民家庭使用通过节水产品认证的用水器具。 -/
def norm_58721e56d333_24 : Norm := ⟨"市和旗县区人民政府", "积极推广节水型生活用水器具，鼓励和倡导居民家庭使用通过节水产品认证的用水器具", .require⟩
theorem cases_58721e56d333_24 : Cases norm_58721e56d333_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市和旗县区人民政府应当实施城乡老旧供水设施和管网改造，选择合适路径实施分区计量，降低供水管网漏损率。 -/
def norm_58721e56d333_26 : Norm := ⟨"市和旗县区人民政府", "实施城乡老旧供水设施和管网改造，选择合适路径实施分区计量，降低供水管网漏损率", .require⟩
theorem cases_58721e56d333_26 : Cases norm_58721e56d333_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市和旗县区人民政府应当组织有关部门开展节水园区、节水型企业、节水型单位、节水型居民小区、节水型灌区等节水载体创建，推进节水型社会建设。 -/
def norm_58721e56d333_28 : Norm := ⟨"市和旗县区人民政府", "组织有关部门开展节水园区、节水型企业、节水型单位、节水型居民小区、节水型灌区等节水载体创建，推进节水型社会建设", .require⟩
theorem cases_58721e56d333_28 : Cases norm_58721e56d333_28 .aligned .opposed := obligation _ _

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
-/
/- 原文节选　第三十一条　河道主管部门应当建立河道检查巡查制度，定期或者适时对河道管理范围和保护范围内的活动进行巡查和监督管理。 -/
def norm_882f73f9d970_31 : Norm := ⟨"河道主管部门", "建立河道检查巡查制度，定期或者适时对河道管理范围和保护范围内的活动进行巡查和监督管理", .require⟩
theorem cases_882f73f9d970_31 : Cases norm_882f73f9d970_31 .aligned .opposed := obligation _ _

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
-/
/- 原文节选　第四条　市和旗县区人民政府应当加强对本行政区域内货物运输超限超载治理工作的领导，组织有关部门落实安全生产监督管理职责，完善工作机制，将货物运输超限超载治理工作纳入年度工作目标考核，工作经费纳入本级财政预算。 -/
def norm_9192bddd54e8_4 : Norm := ⟨"市和旗县区人民政府", "加强对本行政区域内货物运输超限超载治理工作的领导，组织有关部门落实安全生产监督管理职责，完善工作机制，将货物运输超限超载治理工作纳入年度工作目标考核，工作经费纳入本级财政预算", .require⟩
theorem cases_9192bddd54e8_4 : Cases norm_9192bddd54e8_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和旗县区人民政府应当加强治理货物运输超限超载信息平台的建设和运用，完善货物装载和公路监测网络，实现信息互联互通，提升治理货物运输超限超载信息化水平。 -/
def norm_9192bddd54e8_6 : Norm := ⟨"市和旗县区人民政府", "加强治理货物运输超限超载信息平台的建设和运用，完善货物装载和公路监测网络，实现信息互联互通，提升治理货物运输超限超载信息化水平", .require⟩
theorem cases_9192bddd54e8_6 : Cases norm_9192bddd54e8_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和旗县区人民政府及有关部门应当加强治理货物运输超限超载宣传教育，普及治理货物运输超限超载法律、法规及相关知识，引导货物装载源头单位、货物运输经营者、货物运输车辆驾驶人合法装载、规范经营、安全运输。 -/
def norm_9192bddd54e8_8 : Norm := ⟨"市和旗县区人民政府及有关部门", "加强治理货物运输超限超载宣传教育，普及治理货物运输超限超载法律、法规及相关知识，引导货物装载源头单位、货物运输经营者、货物运输车辆驾驶人合法装载、规范经营、安全运输", .require⟩
theorem cases_9192bddd54e8_8 : Cases norm_9192bddd54e8_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和旗县区人民政府交通运输主管部门和公安机关应当向社会公布投诉举报受理渠道，依法及时处理，保护投诉举报人个人信息，并向投诉举报人反馈处理结果。 -/
def norm_9192bddd54e8_9 : Norm := ⟨"市和旗县区人民政府交通运输主管部门和公安机关", "向社会公布投诉举报受理渠道，依法及时处理，保护投诉举报人个人信息，并向投诉举报人反馈处理结果", .require⟩
theorem cases_9192bddd54e8_9 : Cases norm_9192bddd54e8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和旗县区人民政府应当对本行政区域内的货物装载源头单位每年开展两次全面排查，编制更新货物装载源头单位名单。 -/
def norm_9192bddd54e8_10 : Norm := ⟨"市和旗县区人民政府", "对本行政区域内的货物装载源头单位每年开展两次全面排查，编制更新货物装载源头单位名单", .require⟩
theorem cases_9192bddd54e8_10 : Cases norm_9192bddd54e8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市和旗县区人民政府交通运输主管部门和公安机关应当建立健全执法协作机制和联席会议制度，开展联合执法。 -/
def norm_9192bddd54e8_19 : Norm := ⟨"市和旗县区人民政府交通运输主管部门和公安机关", "建立健全执法协作机制和联席会议制度，开展联合执法", .require⟩
theorem cases_9192bddd54e8_19 : Cases norm_9192bddd54e8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和旗县区人民政府交通运输主管部门和公安机关应当按照规定依托固定检测站点，派驻执法人员，实行二十四小时驻站联合执法。 -/
def norm_9192bddd54e8_21 : Norm := ⟨"市和旗县区人民政府交通运输主管部门和公安机关", "按照规定依托固定检测站点，派驻执法人员，实行二十四小时驻站联合执法", .require⟩
theorem cases_9192bddd54e8_21 : Cases norm_9192bddd54e8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市和旗县区人民政府交通运输主管部门和公安机关应当在普通公路超限超载行为多发路段、收费站等节点对货物运输车辆超限超载行为进行流动检测。 -/
def norm_9192bddd54e8_22 : Norm := ⟨"市和旗县区人民政府交通运输主管部门和公安机关", "在普通公路超限超载行为多发路段、收费站等节点对货物运输车辆超限超载行为进行流动检测", .require⟩
theorem cases_9192bddd54e8_22 : Cases norm_9192bddd54e8_22 .aligned .opposed := obligation _ _

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
-/
/- 原文节选　第五条　市和旗县区人民政府应当建立健全湿地保护与利用管理机制。 -/
def norm_3a11f916d54c_5 : Norm := ⟨"市和旗县区人民政府", "建立健全湿地保护与利用管理机制", .require⟩
theorem cases_3a11f916d54c_5 : Cases norm_3a11f916d54c_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和旗县区人民政府应当保障用于湿地保护的资金投入，将湿地保护资金列入同级财政预算。 -/
def norm_3a11f916d54c_6 : Norm := ⟨"市和旗县区人民政府", "保障用于湿地保护的资金投入，将湿地保护资金列入同级财政预算", .require⟩
theorem cases_3a11f916d54c_6 : Cases norm_3a11f916d54c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和旗县区人民政府应当加强湿地保护的宣传教育工作。 -/
def norm_3a11f916d54c_7 : Norm := ⟨"市和旗县区人民政府", "加强湿地保护的宣传教育工作", .require⟩
theorem cases_3a11f916d54c_7 : Cases norm_3a11f916d54c_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市林业主管部门应当会同市发展和改革、规划、国土资源、城乡建设、水务、农牧业、环保等部门，依据自治区湿地保护规划，编制全市湿地保护规划，由市人民政府批准并报自治区人民政府备案后组织实施。 -/
def norm_3a11f916d54c_9 : Norm := ⟨"市林业主管部门", "会同市发展和改革、规划、国土资源、城乡建设、水务、农牧业、环保等部门，依据自治区湿地保护规划，编制全市湿地保护规划，由市人民政府批准并报自治区人民政府备案后组织实施", .require⟩
theorem cases_3a11f916d54c_9 : Cases norm_3a11f916d54c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　旗县区人民政府应当在市林业主管部门的指导下，在湿地保护范围陆域边界设立明显的界标。 -/
def norm_3a11f916d54c_14 : Norm := ⟨"旗县区人民政府", "在市林业主管部门的指导下，在湿地保护范围陆域边界设立明显的界标", .require⟩
theorem cases_3a11f916d54c_14 : Cases norm_3a11f916d54c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市和旗县区人民政府应当对需要补水的湿地，建立湿地补水机制，根据保护湿地功能需要，利用各种条件，定期或者有计划地补水。 -/
def norm_3a11f916d54c_16 : Norm := ⟨"市和旗县区人民政府", "对需要补水的湿地，建立湿地补水机制，根据保护湿地功能需要，利用各种条件，定期或者有计划地补水", .require⟩
theorem cases_3a11f916d54c_16 : Cases norm_3a11f916d54c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市和旗县区人民政府应当对符合建立湿地自然保护区、湿地公园条件的，按照有关规定向国家和自治区申报。 -/
def norm_3a11f916d54c_17 : Norm := ⟨"市和旗县区人民政府", "对符合建立湿地自然保护区、湿地公园条件的，按照有关规定向国家和自治区申报", .require⟩
theorem cases_3a11f916d54c_17 : Cases norm_3a11f916d54c_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自占用湿地或者改变湿地状态、湿地用途。 -/
def norm_3a11f916d54c_21 : Norm := ⟨"任何单位和个人", "擅自占用湿地或者改变湿地状态、湿地用途", .forbid⟩
theorem cases_3a11f916d54c_21 : Cases norm_3a11f916d54c_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　林业主管部门应当设立举报箱、公布举报电话，及时受理、查处单位、个人对破坏、侵占湿地行为提出的检举和控告。 -/
def norm_3a11f916d54c_24 : Norm := ⟨"林业主管部门", "设立举报箱、公布举报电话，及时受理、查处单位、个人对破坏、侵占湿地行为提出的检举和控告", .require⟩
theorem cases_3a11f916d54c_24 : Cases norm_3a11f916d54c_24 .aligned .opposed := obligation _ _

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
-/
/- 原文节选　第二十一条　燃气企业应当建立健全燃气质量检测制度，保证供应的燃气气质、灶前压力、嗅味和气瓶的充装重量达到规定标准。 -/
def norm_7ab5320e6888_21 : Norm := ⟨"燃气企业", "建立健全燃气质量检测制度，保证供应的燃气气质、灶前压力、嗅味和气瓶的充装重量达到规定标准", .require⟩
theorem cases_7ab5320e6888_21 : Cases norm_7ab5320e6888_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　管道燃气经营企业应当履行普遍服务义务。 -/
def norm_7ab5320e6888_23 : Norm := ⟨"管道燃气经营企业", "履行普遍服务义务", .require⟩
theorem cases_7ab5320e6888_23 : Cases norm_7ab5320e6888_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气企业应当建立安全检查、维修维护、事故抢修以及安全责任等制度，健全燃气安全保障体系，及时处置安全隐患。 -/
def norm_7ab5320e6888_32 : Norm := ⟨"燃气企业", "建立安全检查、维修维护、事故抢修以及安全责任等制度，健全燃气安全保障体系，及时处置安全隐患", .require⟩
theorem cases_7ab5320e6888_32 : Cases norm_7ab5320e6888_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　燃气经营企业应当在燃气管道及重要燃气设施上设置明显的安全警示标志。 -/
def norm_7ab5320e6888_35 : Norm := ⟨"燃气经营企业", "在燃气管道及重要燃气设施上设置明显的安全警示标志", .require⟩
theorem cases_7ab5320e6888_35 : Cases norm_7ab5320e6888_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　任何单位和个人不得在通往调压箱（柜）、调压站、气化站、混气站、储配站的主要通道上，修建建筑物、构筑物，设置停车场、集贸市场或者堆放物品。 -/
def norm_7ab5320e6888_39 : Norm := ⟨"任何单位和个人", "在通往调压箱（柜）、调压站、气化站、混气站、储配站的主要通道上，修建建筑物、构筑物，设置停车场、集贸市场或者堆放物品", .forbid⟩
theorem cases_7ab5320e6888_39 : Cases norm_7ab5320e6888_39 .opposed .aligned := prohibition _ _

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
-/
/- 原文节选　第八条　市和旗县区人民政府应当将爱国卫生工作纳入本地区国民经济和社会发展规划、计划，将爱国卫生工作经费列入同级财政预算。 -/
def norm_a9f5e7c9cad1_8 : Norm := ⟨"市和旗县区人民政府", "将爱国卫生工作纳入本地区国民经济和社会发展规划、计划，将爱国卫生工作经费列入同级财政预算", .require⟩
theorem cases_a9f5e7c9cad1_8 : Cases norm_a9f5e7c9cad1_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和旗县区人民政府应当根据爱国卫生工作实际，制定爱国卫生工作规划。 -/
def norm_a9f5e7c9cad1_9 : Norm := ⟨"市和旗县区人民政府", "根据爱国卫生工作实际，制定爱国卫生工作规划", .require⟩
theorem cases_a9f5e7c9cad1_9 : Cases norm_a9f5e7c9cad1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　居民应当自觉参加本单位或者社区组织的爱国卫生活动，遵守公共环境卫生规定，爱护公共卫生设施，维护公共环境卫生，养成良好的卫生习惯和健康的生活方式。 -/
def norm_a9f5e7c9cad1_11 : Norm := ⟨"居民", "自觉参加本单位或者社区组织的爱国卫生活动，遵守公共环境卫生规定，爱护公共卫生设施，维护公共环境卫生，养成良好的卫生习惯和健康的生活方式", .require⟩
theorem cases_a9f5e7c9cad1_11 : Cases norm_a9f5e7c9cad1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和旗县区人民政府应当按照国家、自治区和本市制定的标准，制定和实施卫生城市、卫生旗县区、卫生苏木乡镇街道、卫生嘎查村社区及卫生单位创建规划，建立健全卫生工作长效管理机制，开展创建工作。 -/
def norm_a9f5e7c9cad1_12 : Norm := ⟨"市和旗县区人民政府", "按照国家、自治区和本市制定的标准，制定和实施卫生城市、卫生旗县区、卫生苏木乡镇街道、卫生嘎查村社区及卫生单位创建规划，建立健全卫生工作长效管理机制，开展创建工作", .require⟩
theorem cases_a9f5e7c9cad1_12 : Cases norm_a9f5e7c9cad1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市和旗县区人民政府应当组织全社会开展健康教育活动，普及健康知识和技能。 -/
def norm_a9f5e7c9cad1_14 : Norm := ⟨"市和旗县区人民政府", "组织全社会开展健康教育活动，普及健康知识和技能", .require⟩
theorem cases_a9f5e7c9cad1_14 : Cases norm_a9f5e7c9cad1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级各类学校和托幼机构应当按照教学内容、素质培养及行为规范的要求开展健康教育。 -/
def norm_a9f5e7c9cad1_17 : Norm := ⟨"各级各类学校和托幼机构", "按照教学内容、素质培养及行为规范的要求开展健康教育", .require⟩
theorem cases_a9f5e7c9cad1_17 : Cases norm_a9f5e7c9cad1_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　疾病预防控制机构应当开展病媒生物监测工作，并及时将监测结果报告同级爱卫会。 -/
def norm_a9f5e7c9cad1_22 : Norm := ⟨"疾病预防控制机构", "开展病媒生物监测工作，并及时将监测结果报告同级爱卫会", .require⟩
theorem cases_a9f5e7c9cad1_22 : Cases norm_a9f5e7c9cad1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　爱国卫生工作机构应当对获得卫生荣誉称号的地区和单位卫生工作长效管理机制建立和落实情况进行检查。 -/
def norm_a9f5e7c9cad1_29 : Norm := ⟨"爱国卫生工作机构", "对获得卫生荣誉称号的地区和单位卫生工作长效管理机制建立和落实情况进行检查", .require⟩
theorem cases_a9f5e7c9cad1_29 : Cases norm_a9f5e7c9cad1_29 .aligned .opposed := obligation _ _

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
-/
/- 原文节选　第二十八条　旗县区人民政府发展和改革部门应当会同物业行政主管部门，结合本地实际，制定与物业服务等级相对应的普通住宅及同一区域内非住宅等物业服务收费参考价格，并面向社会公布。 -/
def norm_e2279b50fbf3_28 : Norm := ⟨"旗县区人民政府发展和改革部门", "会同物业行政主管部门，结合本地实际，制定与物业服务等级相对应的普通住宅及同一区域内非住宅等物业服务收费参考价格，并面向社会公布", .require⟩
theorem cases_e2279b50fbf3_28 : Cases norm_e2279b50fbf3_28 .aligned .opposed := obligation _ _

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
-/
/- 原文节选　第五条　市人民政府应当根据生态功能恢复、管护和自然景观修复等实际需要，按照事权与支出责任相适应的原则，将城中草原保护和管理资金列入财政预算。 -/
def norm_36e36358ffd1_5 : Norm := ⟨"市人民政府", "根据生态功能恢复、管护和自然景观修复等实际需要，按照事权与支出责任相适应的原则，将城中草原保护和管理资金列入财政预算", .require⟩
theorem cases_36e36358ffd1_5 : Cases norm_36e36358ffd1_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城中草原行政主管部门应当会同市人民政府自然资源、生态环境、住房和城乡建设、文化旅游广电、林业和草原等部门，根据《包头市国土空间总体规划》编制《赛汗塔拉城中草原保护规划》。 -/
def norm_36e36358ffd1_8 : Norm := ⟨"城中草原行政主管部门", "会同市人民政府自然资源、生态环境、住房和城乡建设、文化旅游广电、林业和草原等部门，根据《包头市国土空间总体规划》编制《赛汗塔拉城中草原保护规划》", .require⟩
theorem cases_36e36358ffd1_8 : Cases norm_36e36358ffd1_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城中草原行政主管部门应当在核心保护区周边设置核心保护区界标。 -/
def norm_36e36358ffd1_26 : Norm := ⟨"城中草原行政主管部门", "在核心保护区周边设置核心保护区界标", .require⟩
theorem cases_36e36358ffd1_26 : Cases norm_36e36358ffd1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当对核心保护区内出现植物退化、土地盐碱化的区域，制定治理方案，恢复植被。 -/
def norm_36e36358ffd1_27 : Norm := ⟨"市人民政府", "对核心保护区内出现植物退化、土地盐碱化的区域，制定治理方案，恢复植被", .require⟩
theorem cases_36e36358ffd1_27 : Cases norm_36e36358ffd1_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城中草原行政主管部门应当制定灭火、溺水、极端天气、游客高峰期处置等应急预案，设置各种必要的安全设施和警示标识。 -/
def norm_36e36358ffd1_30 : Norm := ⟨"城中草原行政主管部门", "制定灭火、溺水、极端天气、游客高峰期处置等应急预案，设置各种必要的安全设施和警示标识", .require⟩
theorem cases_36e36358ffd1_30 : Cases norm_36e36358ffd1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城中草原行政主管部门应当配置符合环境卫生要求的厕所、垃圾箱等设施和设备，建立环境卫生责任制。 -/
def norm_36e36358ffd1_31 : Norm := ⟨"城中草原行政主管部门", "配置符合环境卫生要求的厕所、垃圾箱等设施和设备，建立环境卫生责任制", .require⟩
theorem cases_36e36358ffd1_31 : Cases norm_36e36358ffd1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城中草原行政主管部门应当为公众在城中草原内进行休闲和体育锻炼提供方便。 -/
def norm_36e36358ffd1_32 : Norm := ⟨"城中草原行政主管部门", "为公众在城中草原内进行休闲和体育锻炼提供方便", .require⟩
theorem cases_36e36358ffd1_32 : Cases norm_36e36358ffd1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城中草原行政主管部门和相关部门应当建立健全执法协作机制，开展联合执法。 -/
def norm_36e36358ffd1_33 : Norm := ⟨"城中草原行政主管部门和相关部门", "建立健全执法协作机制，开展联合执法", .require⟩
theorem cases_36e36358ffd1_33 : Cases norm_36e36358ffd1_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城中草原行政主管部门应当建立专业防扑火队，开展城中草原范围内的防火工作，配合消防救援机构开展城中草原范围内的灭火工作，业务上接受消防救援机构的指导。 -/
def norm_36e36358ffd1_34 : Norm := ⟨"城中草原行政主管部门", "建立专业防扑火队，开展城中草原范围内的防火工作，配合消防救援机构开展城中草原范围内的灭火工作，业务上接受消防救援机构的指导", .require⟩
theorem cases_36e36358ffd1_34 : Cases norm_36e36358ffd1_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当在城中草原防火重点区域周围建立防火隔离带，并安装火险监控设施设备和室外消火栓系统、移动式灭火器等消防设施、器材。 -/
def norm_36e36358ffd1_36 : Norm := ⟨"市人民政府", "在城中草原防火重点区域周围建立防火隔离带，并安装火险监控设施设备和室外消火栓系统、移动式灭火器等消防设施、器材", .require⟩
theorem cases_36e36358ffd1_36 : Cases norm_36e36358ffd1_36 .aligned .opposed := obligation _ _

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
-/
/- 原文节选　第十九条　饮用水供水单位应当在地下饮用水水源井点建设水源井封闭建筑物，安装井盖、防盗门、报警监控装置，或者安排专人看护。 -/
def norm_bf934df222ff_19 : Norm := ⟨"饮用水供水单位", "在地下饮用水水源井点建设水源井封闭建筑物，安装井盖、防盗门、报警监控装置，或者安排专人看护", .require⟩
theorem cases_bf934df222ff_19 : Cases norm_bf934df222ff_19 .aligned .opposed := obligation _ _

end LocalLaw.Duty

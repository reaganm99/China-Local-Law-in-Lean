import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。首句定义不拆解句内各行为，部分条号另在本文件末尾列出已复核分支，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
-/
/- 原文节选　第五条　省人民政府应当根据国家有关规定制定考核办法，将大气污染防治重点任务和大气环境质量改善目标完成情况作为对设区的市、县（市、区）人民政府和省有关部门及其主要负责人考核的重要内容。 -/
def norm_54f0da2e9810_5 : Norm := ⟨"省人民政府", "根据国家有关规定制定考核办法，将大气污染防治重点任务和大气环境质量改善目标完成情况作为对设区的市、县（市、区）人民政府和省有关部门及其主要负责人考核的重要内容", .require⟩
theorem cases_54f0da2e9810_5 : Cases norm_54f0da2e9810_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府应当建立和完善大气污染防治问责制度。 -/
def norm_54f0da2e9810_6 : Norm := ⟨"省人民政府", "建立和完善大气污染防治问责制度", .require⟩
theorem cases_54f0da2e9810_6 : Cases norm_54f0da2e9810_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　企业事业单位和其他生产经营者应当执行国家和省规定的大气污染物排放标准，采取有效措施，防止、减少大气污染，并对造成的损害依法承担责任。 -/
def norm_54f0da2e9810_7 : Norm := ⟨"企业事业单位和其他生产经营者", "执行国家和省规定的大气污染物排放标准，采取有效措施，防止、减少大气污染，并对造成的损害依法承担责任", .require⟩
theorem cases_54f0da2e9810_7 : Cases norm_54f0da2e9810_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及有关部门应当鼓励和支持大气污染防治公共管理和科学技术研究，推广先进适用的大气污染防治技术和装备。 -/
def norm_54f0da2e9810_8 : Norm := ⟨"县级以上人民政府及有关部门", "鼓励和支持大气污染防治公共管理和科学技术研究，推广先进适用的大气污染防治技术和装备", .require⟩
theorem cases_54f0da2e9810_8 : Cases norm_54f0da2e9810_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　未达到国家大气环境质量标准城市的人民政府应当依法及时编制大气环境质量限期达标规划，采取措施，按照规定的期限达到大气环境质量标准。 -/
def norm_54f0da2e9810_10 : Norm := ⟨"未达到国家大气环境质量标准城市的人民政府", "依法及时编制大气环境质量限期达标规划，采取措施，按照规定的期限达到大气环境质量标准", .require⟩
theorem cases_54f0da2e9810_10 : Cases norm_54f0da2e9810_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　企业事业单位和其他生产经营者应当按照国家和省有关规定申请取得排污许可证，遵守排污许可证的相关要求，按照规定运行和维护污染防治设施，建立生态环境管理制度，严格控制大气污染物排放。 -/
def norm_54f0da2e9810_13 : Norm := ⟨"企业事业单位和其他生产经营者", "按照国家和省有关规定申请取得排污许可证，遵守排污许可证的相关要求，按照规定运行和维护污染防治设施，建立生态环境管理制度，严格控制大气污染物排放", .require⟩
theorem cases_54f0da2e9810_13 : Cases norm_54f0da2e9810_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当公布全省统一的举报电话、网络举报平台等。 -/
def norm_54f0da2e9810_23 : Norm := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "公布全省统一的举报电话、网络举报平台等", .require⟩
theorem cases_54f0da2e9810_23 : Cases norm_54f0da2e9810_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生态环境主管部门应当会同有关部门建立健全大气污染防治监督管理协作机制。 -/
def norm_54f0da2e9810_24 : Norm := ⟨"生态环境主管部门", "会同有关部门建立健全大气污染防治监督管理协作机制", .require⟩
theorem cases_54f0da2e9810_24 : Cases norm_54f0da2e9810_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省发展改革主管部门应当会同有关部门推进清洁能源建设，落实促进清洁能源发展、能源结构调整的政策措施，支持可再生能源和核电、天然气等清洁能源的开发利用。 -/
def norm_54f0da2e9810_25 : Norm := ⟨"省发展改革主管部门", "会同有关部门推进清洁能源建设，落实促进清洁能源发展、能源结构调整的政策措施，支持可再生能源和核电、天然气等清洁能源的开发利用", .require⟩
theorem cases_54f0da2e9810_25 : Cases norm_54f0da2e9810_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省生态环境主管部门应当会同省市场监督管理等部门，制定化工、印染、制药、涂装、合成革等重点行业的挥发性有机物排放标准。 -/
def norm_54f0da2e9810_33 : Norm := ⟨"省生态环境主管部门", "会同省市场监督管理等部门，制定化工、印染、制药、涂装、合成革等重点行业的挥发性有机物排放标准", .require⟩
theorem cases_54f0da2e9810_33 : Cases norm_54f0da2e9810_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　省人民政府应当加强与长三角区域省、直辖市以及其他相邻省的应急联动合作，在重污染天气期间及时通报预警和应急响应的有关信息，并根据需要商请相关省、直辖市采取相应措施。 -/
def norm_54f0da2e9810_48 : Norm := ⟨"省人民政府", "加强与长三角区域省、直辖市以及其他相邻省的应急联动合作，在重污染天气期间及时通报预警和应急响应的有关信息，并根据需要商请相关省、直辖市采取相应措施", .require⟩
theorem cases_54f0da2e9810_48 : Cases norm_54f0da2e9810_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　大气污染防治重点区域内有关设区的市人民政府应当加强沟通协调，协商解决跨界大气污染纠纷。 -/
def norm_54f0da2e9810_50 : Norm := ⟨"大气污染防治重点区域内有关设区的市人民政府", "加强沟通协调，协商解决跨界大气污染纠纷", .require⟩
theorem cases_54f0da2e9810_50 : Cases norm_54f0da2e9810_50 .aligned .opposed := obligation _ _

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
-/
/- 原文节选　第六条　负责河长制工作的机构应当将大运河遗产河道保护纳入工作范围，并列入各级河长履职考核内容。 -/
def norm_eba578d8fae2_6 : Norm := ⟨"负责河长制工作的机构", "将大运河遗产河道保护纳入工作范围，并列入各级河长履职考核内容", .require⟩
theorem cases_eba578d8fae2_6 : Cases norm_eba578d8fae2_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省和相关设区的市人民政府应当组织编制大运河遗产保护规划，在征得上一级文物行政部门同意后公布实施。 -/
def norm_eba578d8fae2_7 : Norm := ⟨"省和相关设区的市人民政府", "组织编制大运河遗产保护规划，在征得上一级文物行政部门同意后公布实施", .require⟩
theorem cases_eba578d8fae2_7 : Cases norm_eba578d8fae2_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当按照国家规定建立大运河遗产标识系统，设置界桩界标，配设相应标志说明。 -/
def norm_eba578d8fae2_16 : Norm := ⟨"县级以上人民政府", "按照国家规定建立大运河遗产标识系统，设置界桩界标，配设相应标志说明", .require⟩
theorem cases_eba578d8fae2_16 : Cases norm_eba578d8fae2_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当根据需要明确或者设立大运河遗产保护监测专业机构，配备必要的工作人员。 -/
def norm_eba578d8fae2_18 : Norm := ⟨"县级以上人民政府", "根据需要明确或者设立大运河遗产保护监测专业机构，配备必要的工作人员", .require⟩
theorem cases_eba578d8fae2_18 : Cases norm_eba578d8fae2_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　文物行政部门应当建立大运河遗产保护记录档案及其数据库，记录和保存大运河遗产的信息和资料。 -/
def norm_eba578d8fae2_19 : Norm := ⟨"文物行政部门", "建立大运河遗产保护记录档案及其数据库，记录和保存大运河遗产的信息和资料", .require⟩
theorem cases_eba578d8fae2_19 : Cases norm_eba578d8fae2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府及其有关部门应当组织大运河文化精神和文化价值的发掘、研究，开展大运河沿岸戏曲、节庆、民俗、典故、传统技艺等非物质文化及其相关资料和实物的普查、收集和整理，开展大运河文化的活态展示展演工作，推进大运河文化精神的传承和发展。 -/
def norm_eba578d8fae2_22 : Norm := ⟨"县级以上人民政府及其有关部门", "组织大运河文化精神和文化价值的发掘、研究，开展大运河沿岸戏曲、节庆、民俗、典故、传统技艺等非物质文化及其相关资料和实物的普查、收集和整理，开展大运河文化的活态展示展演工作，推进大运河文化精神的传承和发展", .require⟩
theorem cases_eba578d8fae2_22 : Cases norm_eba578d8fae2_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府及其有关部门应当开展大运河遗产保护的宣传教育，将大运河遗产保护的有关内容纳入中小学地方教材、大运河遗产开放展示场所列入研学实践教育基地，并采取措施鼓励单位和个人开展大运河遗产研究宣传、文艺创作、文艺演出和国内国际交流合作。 -/
def norm_eba578d8fae2_24 : Norm := ⟨"县级以上人民政府及其有关部门", "开展大运河遗产保护的宣传教育，将大运河遗产保护的有关内容纳入中小学地方教材、大运河遗产开放展示场所列入研学实践教育基地，并采取措施鼓励单位和个人开展大运河遗产研究宣传、文艺创作、文艺演出和国内国际交流合作", .require⟩
theorem cases_eba578d8fae2_24 : Cases norm_eba578d8fae2_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府及其文物行政部门应当按照国家和省有关规定，对在大运河遗产保护、传承和利用工作中作出突出贡献的单位、个人给予奖励。 -/
def norm_eba578d8fae2_30 : Norm := ⟨"县级以上人民政府及其文物行政部门", "按照国家和省有关规定，对在大运河遗产保护、传承和利用工作中作出突出贡献的单位、个人给予奖励", .require⟩
theorem cases_eba578d8fae2_30 : Cases norm_eba578d8fae2_30 .aligned .opposed := obligation _ _

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
-/
/- 原文节选　第十二条　用人单位应当按照《中华人民共和国社会保险法》《社会保险费征缴暂行条例》等规定，向经办机构办理失业保险登记。 -/
def norm_42b2993ab379_12 : Norm := ⟨"用人单位", "按照《中华人民共和国社会保险法》《社会保险费征缴暂行条例》等规定，向经办机构办理失业保险登记", .require⟩
theorem cases_42b2993ab379_12 : Cases norm_42b2993ab379_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　用人单位应当按月在规定期限内按照规定标准向税务机关申报并缴纳失业保险费。 -/
def norm_42b2993ab379_14 : Norm := ⟨"用人单位", "按月在规定期限内按照规定标准向税务机关申报并缴纳失业保险费", .require⟩
theorem cases_42b2993ab379_14 : Cases norm_42b2993ab379_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　用人单位应当每年向职工公布本单位及职工个人失业保险费缴纳情况，接受职工查询和监督。 -/
def norm_42b2993ab379_20 : Norm := ⟨"用人单位", "每年向职工公布本单位及职工个人失业保险费缴纳情况，接受职工查询和监督", .require⟩
theorem cases_42b2993ab379_20 : Cases norm_42b2993ab379_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　用人单位应当及时为失业人员出具终止或者解除劳动关系的证明，告知其按照规定享受失业保险待遇的权利。 -/
def norm_42b2993ab379_28 : Norm := ⟨"用人单位", "及时为失业人员出具终止或者解除劳动关系的证明，告知其按照规定享受失业保险待遇的权利", .require⟩
theorem cases_42b2993ab379_28 : Cases norm_42b2993ab379_28 .aligned .opposed := obligation _ _

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
-/
/- 原文节选　第六条　各级人民政府应当将学前教育事业纳入国民经济和社会发展规划，合理配置学前教育资源，健全覆盖城乡的学前教育公共服务体系，加强对学前教育工作的组织、协调和督导，促进学前教育均衡优质发展。 -/
def norm_0c1cdcfae74b_6 : Norm := ⟨"各级人民政府", "将学前教育事业纳入国民经济和社会发展规划，合理配置学前教育资源，健全覆盖城乡的学前教育公共服务体系，加强对学前教育工作的组织、协调和督导，促进学前教育均衡优质发展", .require⟩
theorem cases_0c1cdcfae74b_6 : Cases norm_0c1cdcfae74b_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当将保障三周岁以上学龄前儿童接受基本幼儿园教育的幼儿园建设纳入城乡规划，预留符合规定要求的幼儿园建设用地。 -/
def norm_0c1cdcfae74b_9 : Norm := ⟨"县级以上人民政府", "将保障三周岁以上学龄前儿童接受基本幼儿园教育的幼儿园建设纳入城乡规划，预留符合规定要求的幼儿园建设用地", .require⟩
theorem cases_0c1cdcfae74b_9 : Cases norm_0c1cdcfae74b_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当制定幼儿园教师、保育员培养计划，支持和指导有条件的高等学校和职业技术学校开设学前教育、保育相关专业或者课程，制定促进学前教育专业发展的相关政策，完善幼儿园师资培养体系。 -/
def norm_0c1cdcfae74b_29 : Norm := ⟨"县级以上人民政府", "制定幼儿园教师、保育员培养计划，支持和指导有条件的高等学校和职业技术学校开设学前教育、保育相关专业或者课程，制定促进学前教育专业发展的相关政策，完善幼儿园师资培养体系", .require⟩
theorem cases_0c1cdcfae74b_29 : Cases norm_0c1cdcfae74b_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当建立学前教育资助制度。 -/
def norm_0c1cdcfae74b_40 : Norm := ⟨"县级以上人民政府", "建立学前教育资助制度", .require⟩
theorem cases_0c1cdcfae74b_40 : Cases norm_0c1cdcfae74b_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当重视发展残疾儿童学前教育，根据国家和省规定设立残疾儿童学前教育机构，在人员编制、公用经费、教师待遇、设备投入、康复设施等方面给予保障。 -/
def norm_0c1cdcfae74b_41 : Norm := ⟨"县级以上人民政府", "重视发展残疾儿童学前教育，根据国家和省规定设立残疾儿童学前教育机构，在人员编制、公用经费、教师待遇、设备投入、康复设施等方面给予保障", .require⟩
theorem cases_0c1cdcfae74b_41 : Cases norm_0c1cdcfae74b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当落实流动人口服务管理的有关规定，采取措施，为符合条件的流动人口子女提供学前教育服务。 -/
def norm_0c1cdcfae74b_42 : Norm := ⟨"各级人民政府", "落实流动人口服务管理的有关规定，采取措施，为符合条件的流动人口子女提供学前教育服务", .require⟩
theorem cases_0c1cdcfae74b_42 : Cases norm_0c1cdcfae74b_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当加强对幼儿园规划和建设、学前教育经费保障、保育和教育质量、教师队伍建设等方面的督导。 -/
def norm_0c1cdcfae74b_46 : Norm := ⟨"县级以上人民政府", "加强对幼儿园规划和建设、学前教育经费保障、保育和教育质量、教师队伍建设等方面的督导", .require⟩
theorem cases_0c1cdcfae74b_46 : Cases norm_0c1cdcfae74b_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　教育行政部门应当依法履行职责，加强对幼儿园开展学前教育活动的指导和监督检查。 -/
def norm_0c1cdcfae74b_47 : Norm := ⟨"教育行政部门", "依法履行职责，加强对幼儿园开展学前教育活动的指导和监督检查", .require⟩
theorem cases_0c1cdcfae74b_47 : Cases norm_0c1cdcfae74b_47 .aligned .opposed := obligation _ _

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
-/
/- 原文节选　第四条　生产经营单位应当根据法律、法规规定和本单位生产经营活动的特点，建立健全全员安全生产责任制和安全生产规章制度，加大对资金、物资、技术、人员的投入保障力度，构建安全风险分级管控和隐患排查治理双重预防机制，接受政府监管和社会监督，提高安全生产水平，确保安全生产。 -/
def norm_b5167ffa0dff_4 : Norm := ⟨"生产经营单位", "根据法律、法规规定和本单位生产经营活动的特点，建立健全全员安全生产责任制和安全生产规章制度，加大对资金、物资、技术、人员的投入保障力度，构建安全风险分级管控和隐患排查治理双重预防机制，接受政府监管和社会监督，提高安全生产水平，确保安全生产", .require⟩
theorem cases_b5167ffa0dff_4 : Cases norm_b5167ffa0dff_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当加强对安全生产工作的领导，建立健全覆盖本行政区域的安全生产监管责任体系和安全生产工作协调机制，加强安全生产基础设施建设和安全生产监管能力建设，保障对安全生产监督管理、宣传教育培训、应急救援等方面的资金投入。 -/
def norm_b5167ffa0dff_5 : Norm := ⟨"各级人民政府", "加强对安全生产工作的领导，建立健全覆盖本行政区域的安全生产监管责任体系和安全生产工作协调机制，加强安全生产基础设施建设和安全生产监管能力建设，保障对安全生产监督管理、宣传教育培训、应急救援等方面的资金投入", .require⟩
theorem cases_b5167ffa0dff_5 : Cases norm_b5167ffa0dff_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省应急管理部门和省其他负有安全生产监督管理职责的部门应当依托一体化智能化公共数据平台，统筹推进本行业、领域安全生产监督管理的数字化改革，加强安全生产数据共享和业务协同，提升安全生产监督管理的数字化水平。 -/
def norm_b5167ffa0dff_9 : Norm := ⟨"省应急管理部门和省其他负有安全生产监督管理职责的部门", "依托一体化智能化公共数据平台，统筹推进本行业、领域安全生产监督管理的数字化改革，加强安全生产数据共享和业务协同，提升安全生产监督管理的数字化水平", .require⟩
theorem cases_b5167ffa0dff_9 : Cases norm_b5167ffa0dff_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生产经营单位应当将安全生产管理贯穿生产经营全过程，建立健全从主要负责人到一线从业人员的全员安全生产责任制，明确各岗位的责任人员、责任范围和考核标准等内容，并向本单位全体从业人员公示。 -/
def norm_b5167ffa0dff_11 : Norm := ⟨"生产经营单位", "将安全生产管理贯穿生产经营全过程，建立健全从主要负责人到一线从业人员的全员安全生产责任制，明确各岗位的责任人员、责任范围和考核标准等内容，并向本单位全体从业人员公示", .require⟩
theorem cases_b5167ffa0dff_11 : Cases norm_b5167ffa0dff_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生产经营单位的安全生产管理机构和安全生产管理人员应当履行《中华人民共和国安全生产法》和其他法律、法规规定的安全生产职责，并及时将履职情况报告本单位有关负责人。 -/
def norm_b5167ffa0dff_15 : Norm := ⟨"生产经营单位的安全生产管理机构和安全生产管理人员", "履行《中华人民共和国安全生产法》和其他法律、法规规定的安全生产职责，并及时将履职情况报告本单位有关负责人", .require⟩
theorem cases_b5167ffa0dff_15 : Cases norm_b5167ffa0dff_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生产经营单位应当建立健全安全风险分级管控制度，对本单位安全风险进行辨识、评估和分级，实行安全风险责任和管控措施清单化管理，并根据动态评估情况进行调整，提高安全生产水平和事故防范能力。 -/
def norm_b5167ffa0dff_18 : Norm := ⟨"生产经营单位", "建立健全安全风险分级管控制度，对本单位安全风险进行辨识、评估和分级，实行安全风险责任和管控措施清单化管理，并根据动态评估情况进行调整，提高安全生产水平和事故防范能力", .require⟩
theorem cases_b5167ffa0dff_18 : Cases norm_b5167ffa0dff_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生产经营单位应当建立健全生产安全事故隐患排查治理制度，定期组织排查生产安全事故隐患。 -/
def norm_b5167ffa0dff_20 : Norm := ⟨"生产经营单位", "建立健全生产安全事故隐患排查治理制度，定期组织排查生产安全事故隐患", .require⟩
theorem cases_b5167ffa0dff_20 : Cases norm_b5167ffa0dff_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　使用危险化学品从事生产的企业应当在投产之日起六个月内，委托具备国家规定资质条件的机构，对本企业安全生产条件进行安全评价，提出安全评价报告并按照规定备案。 -/
def norm_b5167ffa0dff_25 : Norm := ⟨"使用危险化学品从事生产的企业", "在投产之日起六个月内，委托具备国家规定资质条件的机构，对本企业安全生产条件进行安全评价，提出安全评价报告并按照规定备案", .require⟩
theorem cases_b5167ffa0dff_25 : Cases norm_b5167ffa0dff_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当根据本行政区域内安全生产状况，组织有关部门按照职责分工，对容易发生生产安全事故的生产经营单位进行严格检查。 -/
def norm_b5167ffa0dff_29 : Norm := ⟨"县级以上人民政府", "根据本行政区域内安全生产状况，组织有关部门按照职责分工，对容易发生生产安全事故的生产经营单位进行严格检查", .require⟩
theorem cases_b5167ffa0dff_29 : Cases norm_b5167ffa0dff_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省应急管理部门应当会同发展改革、公安、交通运输、自然资源、生态环境、市场监督管理等部门建立危险化学品安全管理数字化系统，实施跨部门、跨层级、跨区域数据共享和业务协同，对危险化学品生产、经营、运输、使用、废弃处置等环节进行全过程智能化管理和监控。 -/
def norm_b5167ffa0dff_33 : Norm := ⟨"省应急管理部门", "会同发展改革、公安、交通运输、自然资源、生态环境、市场监督管理等部门建立危险化学品安全管理数字化系统，实施跨部门、跨层级、跨区域数据共享和业务协同，对危险化学品生产、经营、运输、使用、废弃处置等环节进行全过程智能化管理和监控", .require⟩
theorem cases_b5167ffa0dff_33 : Cases norm_b5167ffa0dff_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府及其有关部门应当采取多种形式普及安全生产法律、法规和安全生产知识，开展安全生产宣传教育活动，增强全社会安全生产意识，提高事故预防和自救互救能力。 -/
def norm_b5167ffa0dff_41 : Norm := ⟨"各级人民政府及其有关部门", "采取多种形式普及安全生产法律、法规和安全生产知识，开展安全生产宣传教育活动，增强全社会安全生产意识，提高事故预防和自救互救能力", .require⟩
theorem cases_b5167ffa0dff_41 : Cases norm_b5167ffa0dff_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　村（居）民委员会应当协助人民政府及其有关部门做好安全生产和应急救援等工作，及时报告发现的事故隐患和安全生产违法行为。 -/
def norm_b5167ffa0dff_43 : Norm := ⟨"村（居）民委员会", "协助人民政府及其有关部门做好安全生产和应急救援等工作，及时报告发现的事故隐患和安全生产违法行为", .require⟩
theorem cases_b5167ffa0dff_43 : Cases norm_b5167ffa0dff_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　有关协会组织应当依照法律、法规和章程，加强行业自律，组织制定相关安全生产团体标准，推广应用安全生产先进技术，为生产经营单位提供安全生产信息、管理、技术和培训等服务，提升行业安全生产水平。 -/
def norm_b5167ffa0dff_44 : Norm := ⟨"有关协会组织", "依照法律、法规和章程，加强行业自律，组织制定相关安全生产团体标准，推广应用安全生产先进技术，为生产经营单位提供安全生产信息、管理、技术和培训等服务，提升行业安全生产水平", .require⟩
theorem cases_b5167ffa0dff_44 : Cases norm_b5167ffa0dff_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当根据本行政区域内可能发生的生产安全事故的特点和危害，统一规划、组织和指导生产安全事故应急救援队伍建设，并按照分级储备、分级管理和分级负担的原则，储备必要的应急救援装备和物资。 -/
def norm_b5167ffa0dff_49 : Norm := ⟨"县级以上人民政府", "根据本行政区域内可能发生的生产安全事故的特点和危害，统一规划、组织和指导生产安全事故应急救援队伍建设，并按照分级储备、分级管理和分级负担的原则，储备必要的应急救援装备和物资", .require⟩
theorem cases_b5167ffa0dff_49 : Cases norm_b5167ffa0dff_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　负有安全生产监督管理职责的部门应当根据生产安全事故应急救援工作的实际需要，在矿山、危险化学品、金属冶炼、城市轨道交通运营、建筑施工等重点行业、领域，建立或者依托有条件的生产经营单位、社会组织建立应急救援基地或者专业应急救援队伍。 -/
def norm_b5167ffa0dff_50 : Norm := ⟨"负有安全生产监督管理职责的部门", "根据生产安全事故应急救援工作的实际需要，在矿山、危险化学品、金属冶炼、城市轨道交通运营、建筑施工等重点行业、领域，建立或者依托有条件的生产经营单位、社会组织建立应急救援基地或者专业应急救援队伍", .require⟩
theorem cases_b5167ffa0dff_50 : Cases norm_b5167ffa0dff_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　事故发生单位应当及时按照县级以上人民政府批复的事故调查报告全面落实防范和整改措施，对本单位负有事故责任的人员进行处理，并按照国家和省有关规定将落实情况报告负责事故调查的人民政府和负有安全生产监督管理职责的部门。 -/
def norm_b5167ffa0dff_54 : Norm := ⟨"事故发生单位", "及时按照县级以上人民政府批复的事故调查报告全面落实防范和整改措施，对本单位负有事故责任的人员进行处理，并按照国家和省有关规定将落实情况报告负责事故调查的人民政府和负有安全生产监督管理职责的部门", .require⟩
theorem cases_b5167ffa0dff_54 : Cases norm_b5167ffa0dff_54 .aligned .opposed := obligation _ _

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
-/
/- 原文节选　第六条　省宗教事务部门应当建立全省统一的宗教工作信息化平台，提升宗教事务管理信息化水平。 -/
def norm_438661073c0e_6 : Norm := ⟨"省宗教事务部门", "建立全省统一的宗教工作信息化平台，提升宗教事务管理信息化水平", .require⟩
theorem cases_438661073c0e_6 : Cases norm_438661073c0e_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　宗教活动场所管理组织应当制定突发事件应急预案，报所在地的县（市、区）宗教事务部门备案。 -/
def norm_438661073c0e_17 : Norm := ⟨"宗教活动场所管理组织", "制定突发事件应急预案，报所在地的县（市、区）宗教事务部门备案", .require⟩
theorem cases_438661073c0e_17 : Cases norm_438661073c0e_17 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
-/
/- 原文节选　第七条　县级以上人民政府和同级军事机关应当按照国家规定的城市防护类别和防护标准，对所在城市进行防护。 -/
def norm_c32c259efb03_7 : Norm := ⟨"县级以上人民政府和同级军事机关", "按照国家规定的城市防护类别和防护标准，对所在城市进行防护", .require⟩
theorem cases_c32c259efb03_7 : Cases norm_c32c259efb03_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　有关部门应当按照国家和省有关规定，对人民防空工程的建设和平时开发利用，给予税收、用电、用水等方面的优惠。 -/
def norm_c32c259efb03_20 : Norm := ⟨"有关部门", "按照国家和省有关规定，对人民防空工程的建设和平时开发利用，给予税收、用电、用水等方面的优惠", .require⟩
theorem cases_c32c259efb03_20 : Cases norm_c32c259efb03_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　有关单位应当按照规定，对人民防空工程进行经常性维护管理，使其保持良好的使用状态。 -/
def norm_c32c259efb03_21 : Norm := ⟨"有关单位", "按照规定，对人民防空工程进行经常性维护管理，使其保持良好的使用状态", .require⟩
theorem cases_c32c259efb03_21 : Cases norm_c32c259efb03_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当制定城市人民防空疏散计划，按照国家和省有关规定确定疏散地区，做好战时的组织指挥、人员疏散、隐蔽和物资储运、供应等准备工作。 -/
def norm_c32c259efb03_23 : Norm := ⟨"县级以上人民政府", "制定城市人民防空疏散计划，按照国家和省有关规定确定疏散地区，做好战时的组织指挥、人员疏散、隐蔽和物资储运、供应等准备工作", .require⟩
theorem cases_c32c259efb03_23 : Cases norm_c32c259efb03_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当开展人民防空教育，增强公民国防观念，掌握人民防空的基本知识和技能。 -/
def norm_c32c259efb03_25 : Norm := ⟨"各级人民政府", "开展人民防空教育，增强公民国防观念，掌握人民防空的基本知识和技能", .require⟩
theorem cases_c32c259efb03_25 : Cases norm_c32c259efb03_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自拆除、改造或者报废人民防空工程。 -/
def norm_c32c259efb03_27 : Norm := ⟨"任何单位和个人", "擅自拆除、改造或者报废人民防空工程", .forbid⟩
theorem cases_c32c259efb03_27 : Cases norm_c32c259efb03_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自拆除人民防空通信、警报设施。 -/
def norm_c32c259efb03_28 : Norm := ⟨"任何单位和个人", "擅自拆除人民防空通信、警报设施", .forbid⟩
theorem cases_c32c259efb03_28 : Cases norm_c32c259efb03_28 .opposed .aligned := prohibition _ _

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
-/
/- 原文节选　第三条　县级以上人民政府应当加强对体育工作的领导，将体育事业纳入国民经济和社会发展计划，根据国家有关规定，结合本地实际，制定体育事业发展规划。 -/
def norm_f0cabe18ee21_3 : Norm := ⟨"县级以上人民政府", "加强对体育工作的领导，将体育事业纳入国民经济和社会发展计划，根据国家有关规定，结合本地实际，制定体育事业发展规划", .require⟩
theorem cases_f0cabe18ee21_3 : Cases norm_f0cabe18ee21_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省体育行政部门应当根据国家的有关标准，制定本省公民体质标准和体质监测方案，会同有关部门组织实施，并定期向社会公布监测结果。 -/
def norm_f0cabe18ee21_7 : Norm := ⟨"省体育行政部门", "根据国家的有关标准，制定本省公民体质标准和体质监测方案，会同有关部门组织实施，并定期向社会公布监测结果", .require⟩
theorem cases_f0cabe18ee21_7 : Cases norm_f0cabe18ee21_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当鼓励和扶持城市社区体育活动的开展，充分发挥单项运动协会、行业体协、老年人体协等体育社会团体的作用，逐步建立、健全以社区为中心的城市社会体育组织网络。 -/
def norm_f0cabe18ee21_8 : Norm := ⟨"县级以上人民政府", "鼓励和扶持城市社区体育活动的开展，充分发挥单项运动协会、行业体协、老年人体协等体育社会团体的作用，逐步建立、健全以社区为中心的城市社会体育组织网络", .require⟩
theorem cases_f0cabe18ee21_8 : Cases norm_f0cabe18ee21_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　街道办事处和乡（镇）人民政府应当配备专职或者兼职体育工作人员，在体育行政部门指导下，组织开展居（村）民体育活动。 -/
def norm_f0cabe18ee21_9 : Norm := ⟨"街道办事处和乡（镇）人民政府", "配备专职或者兼职体育工作人员，在体育行政部门指导下，组织开展居（村）民体育活动", .require⟩
theorem cases_f0cabe18ee21_9 : Cases norm_f0cabe18ee21_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当按照国家对城市公共体育设施用地定额指标的规定，将城市公共体育设施建设纳入城市建设规划和土地利用总体规划，合理布局，统一安排。 -/
def norm_f0cabe18ee21_12 : Norm := ⟨"县级以上人民政府", "按照国家对城市公共体育设施用地定额指标的规定，将城市公共体育设施建设纳入城市建设规划和土地利用总体规划，合理布局，统一安排", .require⟩
theorem cases_f0cabe18ee21_12 : Cases norm_f0cabe18ee21_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公共体育设施的管理单位应当建立健全管理制度，定期对体育设施进行维修和保养，保证体育设施正常、安全使用。 -/
def norm_f0cabe18ee21_18 : Norm := ⟨"公共体育设施的管理单位", "建立健全管理制度，定期对体育设施进行维修和保养，保证体育设施正常、安全使用", .require⟩
theorem cases_f0cabe18ee21_18 : Cases norm_f0cabe18ee21_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学校应当按照国家和省规定的标准配置体育场地、设施和器材。 -/
def norm_f0cabe18ee21_22 : Norm := ⟨"学校", "按照国家和省规定的标准配置体育场地、设施和器材", .require⟩
theorem cases_f0cabe18ee21_22 : Cases norm_f0cabe18ee21_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　教育行政部门应当对学校体育课程的设置和体育场地、设施、器材的配置、使用、维护以及体育活动的开展等情况进行监督管理。 -/
def norm_f0cabe18ee21_26 : Norm := ⟨"教育行政部门", "对学校体育课程的设置和体育场地、设施、器材的配置、使用、维护以及体育活动的开展等情况进行监督管理", .require⟩
theorem cases_f0cabe18ee21_26 : Cases norm_f0cabe18ee21_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当采取切实有效措施，提高体育运动技术水平，促进竞技体育的发展。 -/
def norm_f0cabe18ee21_27 : Norm := ⟨"县级以上人民政府", "采取切实有效措施，提高体育运动技术水平，促进竞技体育的发展", .require⟩
theorem cases_f0cabe18ee21_27 : Cases norm_f0cabe18ee21_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　体育行政部门应当建立优秀运动员的训练、参赛等活动的保险制度。 -/
def norm_f0cabe18ee21_32 : Norm := ⟨"体育行政部门", "建立优秀运动员的训练、参赛等活动的保险制度", .require⟩
theorem cases_f0cabe18ee21_32 : Cases norm_f0cabe18ee21_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当妥善安置退役优秀运动员。 -/
def norm_f0cabe18ee21_34 : Norm := ⟨"县级以上人民政府", "妥善安置退役优秀运动员", .require⟩
theorem cases_f0cabe18ee21_34 : Cases norm_f0cabe18ee21_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当积极培育体育市场，增强体育自身发展活力。 -/
def norm_f0cabe18ee21_36 : Norm := ⟨"县级以上人民政府", "积极培育体育市场，增强体育自身发展活力", .require⟩
theorem cases_f0cabe18ee21_36 : Cases norm_f0cabe18ee21_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　体育经营活动的经营者应当配备符合技术和质量标准的体育设施、器材和用品，保证消费者的人身安全。 -/
def norm_f0cabe18ee21_37 : Norm := ⟨"体育经营活动的经营者", "配备符合技术和质量标准的体育设施、器材和用品，保证消费者的人身安全", .require⟩
theorem cases_f0cabe18ee21_37 : Cases norm_f0cabe18ee21_37 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
-/
/- 原文节选　第九条　代表应当按时出席本级人民代表大会会议，按照会议日程的安排，参加大会的各种会议，审议列入大会日程的各项议案和报告。 -/
def norm_476f77a6b93b_9 : Norm := ⟨"代表", "按时出席本级人民代表大会会议，按照会议日程的安排，参加大会的各种会议，审议列入大会日程的各项议案和报告", .require⟩
theorem cases_476f77a6b93b_9 : Cases norm_476f77a6b93b_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上的地方各级人民代表大会常务委员会应当健全联系代表制度，通过邀请代表列席会议和参加有关活动、常务委员会组成人员联系代表、常务委员会主任或者副主任接待代表等形式，加强与本级人民代表大会代表的联系，听取代表的意见和要求，扩大代表对常务委员会活动的参与。 -/
def norm_476f77a6b93b_32 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "健全联系代表制度，通过邀请代表列席会议和参加有关活动、常务委员会组成人员联系代表、常务委员会主任或者副主任接待代表等形式，加强与本级人民代表大会代表的联系，听取代表的意见和要求，扩大代表对常务委员会活动的参与", .require⟩
theorem cases_476f77a6b93b_32 : Cases norm_476f77a6b93b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上的地方各级人民代表大会常务委员会应当有计划地组织代表参加履职学习，协助代表全面熟悉人民代表大会制度、掌握履行代表职务所需的法律知识和其他专业知识。 -/
def norm_476f77a6b93b_34 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "有计划地组织代表参加履职学习，协助代表全面熟悉人民代表大会制度、掌握履行代表职务所需的法律知识和其他专业知识", .require⟩
theorem cases_476f77a6b93b_34 : Cases norm_476f77a6b93b_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　地方各级人民政府应当将有关机关、组织的代表建议、批评和意见办理情况列入目标考核内容。 -/
def norm_476f77a6b93b_45 : Norm := ⟨"地方各级人民政府", "将有关机关、组织的代表建议、批评和意见办理情况列入目标考核内容", .require⟩
theorem cases_476f77a6b93b_45 : Cases norm_476f77a6b93b_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　代表应当与原选区选民或者原选举单位保持密切联系，接受监督。 -/
def norm_476f77a6b93b_47 : Norm := ⟨"代表", "与原选区选民或者原选举单位保持密切联系，接受监督", .require⟩
theorem cases_476f77a6b93b_47 : Cases norm_476f77a6b93b_47 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
-/
/- 原文节选　第七条　乡镇以上各级人民政府应当设立农业技术推广机构。 -/
def norm_f05d2daff2d5_7 : Norm := ⟨"乡镇以上各级人民政府", "设立农业技术推广机构", .require⟩
theorem cases_f05d2daff2d5_7 : Cases norm_f05d2daff2d5_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　农业技术推广人员应当向农业劳动者提供多种形式的信息、技术服务，普及农业科技知识，指导农业劳动者科学地使用各项农业先进技术，提高农业生产水平，保护农业生态环境。 -/
def norm_f05d2daff2d5_15 : Norm := ⟨"农业技术推广人员", "向农业劳动者提供多种形式的信息、技术服务，普及农业科技知识，指导农业劳动者科学地使用各项农业先进技术，提高农业生产水平，保护农业生态环境", .require⟩
theorem cases_f05d2daff2d5_15 : Cases norm_f05d2daff2d5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当采取措施，保障和改善从事农业技术推广工作的专业科技人员的工作条件和生活条件。 -/
def norm_f05d2daff2d5_16 : Norm := ⟨"各级人民政府", "采取措施，保障和改善从事农业技术推广工作的专业科技人员的工作条件和生活条件", .require⟩
theorem cases_f05d2daff2d5_16 : Cases norm_f05d2daff2d5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　农业技术推广部门和其他有关部门应当按国家和省的规定对专业技术人员评定职称，聘任技术职务。 -/
def norm_f05d2daff2d5_17 : Norm := ⟨"农业技术推广部门和其他有关部门", "按国家和省的规定对专业技术人员评定职称，聘任技术职务", .require⟩
theorem cases_f05d2daff2d5_17 : Cases norm_f05d2daff2d5_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当保障农业技术推广人员队伍的稳定。 -/
def norm_f05d2daff2d5_18 : Norm := ⟨"各级人民政府", "保障农业技术推广人员队伍的稳定", .require⟩
theorem cases_f05d2daff2d5_18 : Cases norm_f05d2daff2d5_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当组织有关部门制定农业技术推广计划，并将农业技术推广计划列入当地社会经济和科技发展计划。 -/
def norm_f05d2daff2d5_19 : Norm := ⟨"各级人民政府", "组织有关部门制定农业技术推广计划，并将农业技术推广计划列入当地社会经济和科技发展计划", .require⟩
theorem cases_f05d2daff2d5_19 : Cases norm_f05d2daff2d5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当将推广农业技术经费列入财政预算，并使该项资金逐年增长。 -/
def norm_f05d2daff2d5_25 : Norm := ⟨"各级人民政府", "将推广农业技术经费列入财政预算，并使该项资金逐年增长", .require⟩
theorem cases_f05d2daff2d5_25 : Cases norm_f05d2daff2d5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当建立农业技术推广专项资金，用于农业技术推广项目的实施和技术培训。 -/
def norm_f05d2daff2d5_26 : Norm := ⟨"各级人民政府", "建立农业技术推广专项资金，用于农业技术推广项目的实施和技术培训", .require⟩
theorem cases_f05d2daff2d5_26 : Cases norm_f05d2daff2d5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当保障各级农业技术推广机构有开展农业技术推广所必需的试验基地、实验设施、办公场所等必要的条件。 -/
def norm_f05d2daff2d5_29 : Norm := ⟨"各级人民政府", "保障各级农业技术推广机构有开展农业技术推广所必需的试验基地、实验设施、办公场所等必要的条件", .require⟩
theorem cases_f05d2daff2d5_29 : Cases norm_f05d2daff2d5_29 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
-/
/- 原文节选　第五条　各级人民政府应当加强对农村土地承包工作的领导，维护农村土地承包当事人的合法权益，促进农业、农村经济发展和农村社会稳定。 -/
def norm_368ae3638870_5 : Norm := ⟨"各级人民政府", "加强对农村土地承包工作的领导，维护农村土地承包当事人的合法权益，促进农业、农村经济发展和农村社会稳定", .require⟩
theorem cases_368ae3638870_5 : Cases norm_368ae3638870_5 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
-/
/- 原文节选　第四条　县级以上人民政府应当将反恐怖主义工作纳入国民经济和社会发展规划以及平安建设内容，健全反恐怖主义工作机制，加强反恐怖主义工作的基础设施建设和人员、装备保障，并将反恐怖主义工作经费纳入本级财政预算。 -/
def norm_e6d1aa177d08_4 : Norm := ⟨"县级以上人民政府", "将反恐怖主义工作纳入国民经济和社会发展规划以及平安建设内容，健全反恐怖主义工作机制，加强反恐怖主义工作的基础设施建设和人员、装备保障，并将反恐怖主义工作经费纳入本级财政预算", .require⟩
theorem cases_e6d1aa177d08_4 : Cases norm_e6d1aa177d08_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　国家安全机关应当根据法定职责开展反恐怖主义情报信息的搜集、分析、研判及开展涉嫌恐怖活动的调查。 -/
def norm_e6d1aa177d08_10 : Norm := ⟨"国家安全机关", "根据法定职责开展反恐怖主义情报信息的搜集、分析、研判及开展涉嫌恐怖活动的调查", .require⟩
theorem cases_e6d1aa177d08_10 : Cases norm_e6d1aa177d08_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　宗教事务部门应当加强对涉及国家利益和社会公共利益的宗教事务的管理，防止以歪曲宗教教义或者其他方法煽动仇恨、煽动歧视、鼓吹暴力等极端主义活动，防止恐怖活动组织和人员利用宗教进行违法犯罪活动。 -/
def norm_e6d1aa177d08_11 : Norm := ⟨"宗教事务部门", "加强对涉及国家利益和社会公共利益的宗教事务的管理，防止以歪曲宗教教义或者其他方法煽动仇恨、煽动歧视、鼓吹暴力等极端主义活动，防止恐怖活动组织和人员利用宗教进行违法犯罪活动", .require⟩
theorem cases_e6d1aa177d08_11 : Cases norm_e6d1aa177d08_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　通信管理部门应当指导和督促电信业务经营者落实客户身份查验制度，指导和督促电信业务经营者对含有恐怖主义、极端主义内容的信息开展监测、预警、处置，负责恐怖事件应急处置中的通信保障及通信、互联网管制工作。 -/
def norm_e6d1aa177d08_12 : Norm := ⟨"通信管理部门", "指导和督促电信业务经营者落实客户身份查验制度，指导和督促电信业务经营者对含有恐怖主义、极端主义内容的信息开展监测、预警、处置，负责恐怖事件应急处置中的通信保障及通信、互联网管制工作", .require⟩
theorem cases_e6d1aa177d08_12 : Cases norm_e6d1aa177d08_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　邮政管理部门应当指导和督促邮政、快递等物流运营单位落实安全查验制度，依照规定对客户身份进行查验，对寄递物品进行安全检查或者开封验视，并对寄递客户身份、物品信息进行登记。 -/
def norm_e6d1aa177d08_13 : Norm := ⟨"邮政管理部门", "指导和督促邮政、快递等物流运营单位落实安全查验制度，依照规定对客户身份进行查验，对寄递物品进行安全检查或者开封验视，并对寄递客户身份、物品信息进行登记", .require⟩
theorem cases_e6d1aa177d08_13 : Cases norm_e6d1aa177d08_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　商务部门应当指导和督促加油站、大型商场、二手机动车交易市场等按照有关规定落实反恐怖主义安全防范措施，指导和督促散装汽油经营者对购买者身份进行查验、登记。 -/
def norm_e6d1aa177d08_17 : Norm := ⟨"商务部门", "指导和督促加油站、大型商场、二手机动车交易市场等按照有关规定落实反恐怖主义安全防范措施，指导和督促散装汽油经营者对购买者身份进行查验、登记", .require⟩
theorem cases_e6d1aa177d08_17 : Cases norm_e6d1aa177d08_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　反恐怖主义工作领导机构成员单位应当根据反恐怖主义法和本办法的规定履行反恐怖主义工作职责，落实反恐怖主义工作责任制，建立和完善联动配合机制，依法做好反恐怖主义工作。 -/
def norm_e6d1aa177d08_18 : Norm := ⟨"反恐怖主义工作领导机构成员单位", "根据反恐怖主义法和本办法的规定履行反恐怖主义工作职责，落实反恐怖主义工作责任制，建立和完善联动配合机制，依法做好反恐怖主义工作", .require⟩
theorem cases_e6d1aa177d08_18 : Cases norm_e6d1aa177d08_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省反恐怖主义工作领导机构应当根据国家有关规定，组织制定全省统一的反恐怖主义安全防范规范。 -/
def norm_e6d1aa177d08_20 : Norm := ⟨"省反恐怖主义工作领导机构", "根据国家有关规定，组织制定全省统一的反恐怖主义安全防范规范", .require⟩
theorem cases_e6d1aa177d08_20 : Cases norm_e6d1aa177d08_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省反恐怖主义工作领导机构和有关部门应当依托全省统一的综治工作信息化平台，推进互联网、物联网、大数据、人工智能与反恐怖主义工作的深度融合，提高反恐怖主义工作的信息化、智能化水平。 -/
def norm_e6d1aa177d08_21 : Norm := ⟨"省反恐怖主义工作领导机构和有关部门", "依托全省统一的综治工作信息化平台，推进互联网、物联网、大数据、人工智能与反恐怖主义工作的深度融合，提高反恐怖主义工作的信息化、智能化水平", .require⟩
theorem cases_e6d1aa177d08_21 : Cases norm_e6d1aa177d08_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　金融机构和特定非金融机构及其工作人员应当依法协助公安机关、国家安全机关开展涉嫌恐怖主义融资的调查、侦查活动，依法提供有关账户、资产的信息、数据、记录。 -/
def norm_e6d1aa177d08_28 : Norm := ⟨"金融机构和特定非金融机构及其工作人员", "依法协助公安机关、国家安全机关开展涉嫌恐怖主义融资的调查、侦查活动，依法提供有关账户、资产的信息、数据、记录", .require⟩
theorem cases_e6d1aa177d08_28 : Cases norm_e6d1aa177d08_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　沿海地区县级以上人民政府应当建立海域反恐怖主义安全防范协作机制，制定海域恐怖事件应对处置预案，统筹公安、交通运输、海事、海警、自然资源、旅游、海关、口岸等部门，开展海域联合执法和应对处置海域恐怖事件联动演练。 -/
def norm_e6d1aa177d08_31 : Norm := ⟨"沿海地区县级以上人民政府", "建立海域反恐怖主义安全防范协作机制，制定海域恐怖事件应对处置预案，统筹公安、交通运输、海事、海警、自然资源、旅游、海关、口岸等部门，开展海域联合执法和应对处置海域恐怖事件联动演练", .require⟩
theorem cases_e6d1aa177d08_31 : Cases norm_e6d1aa177d08_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省反恐怖主义工作领导机构应当建立跨部门、跨地区的反恐怖主义情报信息工作机制。 -/
def norm_e6d1aa177d08_34 : Norm := ⟨"省反恐怖主义工作领导机构", "建立跨部门、跨地区的反恐怖主义情报信息工作机制", .require⟩
theorem cases_e6d1aa177d08_34 : Cases norm_e6d1aa177d08_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上反恐怖主义工作领导机构应当加强反恐怖主义情报信息专业队伍建设，建立科学合理的情报信息工作人员选用、培训、考核等管理制度。 -/
def norm_e6d1aa177d08_35 : Norm := ⟨"县级以上反恐怖主义工作领导机构", "加强反恐怖主义情报信息专业队伍建设，建立科学合理的情报信息工作人员选用、培训、考核等管理制度", .require⟩
theorem cases_e6d1aa177d08_35 : Cases norm_e6d1aa177d08_35 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
-/
/- 原文节选　第三条　县级以上人民政府应当加强对反电信网络诈骗工作的组织领导，建立健全反电信网络诈骗工作机制，明确反电信网络诈骗目标任务，协调解决反电信网络诈骗工作中的重大问题。 -/
def norm_45d0e196758b_3 : Norm := ⟨"县级以上人民政府", "加强对反电信网络诈骗工作的组织领导，建立健全反电信网络诈骗工作机制，明确反电信网络诈骗目标任务，协调解决反电信网络诈骗工作中的重大问题", .require⟩
theorem cases_45d0e196758b_3 : Cases norm_45d0e196758b_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　有关部门和单位应当加强反电信网络诈骗工作协作，实现跨部门、跨行业、跨区域协同配合、快速联动。 -/
def norm_45d0e196758b_5 : Norm := ⟨"有关部门和单位", "加强反电信网络诈骗工作协作，实现跨部门、跨行业、跨区域协同配合、快速联动", .require⟩
theorem cases_45d0e196758b_5 : Cases norm_45d0e196758b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　单位和个人应当加强个人信息保护，增强电信网络诈骗防范意识和能力，协助、配合有关部门和单位依法开展反电信网络诈骗工作。 -/
def norm_45d0e196758b_6 : Norm := ⟨"单位和个人", "加强个人信息保护，增强电信网络诈骗防范意识和能力，协助、配合有关部门和单位依法开展反电信网络诈骗工作", .require⟩
theorem cases_45d0e196758b_6 : Cases norm_45d0e196758b_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府和有关部门应当建立健全覆盖全社会的反电信网络诈骗宣传教育体系，加强反电信网络诈骗宣传教育，普及防骗、识骗知识，提高公众电信网络诈骗防范意识和反电信网络诈骗的参与度。 -/
def norm_45d0e196758b_8 : Norm := ⟨"各级人民政府和有关部门", "建立健全覆盖全社会的反电信网络诈骗宣传教育体系，加强反电信网络诈骗宣传教育，普及防骗、识骗知识，提高公众电信网络诈骗防范意识和反电信网络诈骗的参与度", .require⟩
theorem cases_45d0e196758b_8 : Cases norm_45d0e196758b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公安机关应当及时发布新发电信网络诈骗典型案例以及相关警示信息，增强宣传教育的时效性。 -/
def norm_45d0e196758b_10 : Norm := ⟨"公安机关", "及时发布新发电信网络诈骗典型案例以及相关警示信息，增强宣传教育的时效性", .require⟩
theorem cases_45d0e196758b_10 : Cases norm_45d0e196758b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　电信业务经营者应当依法全面落实用户真实身份信息登记认证制度和网络信息安全制度，依法履行公民个人信息保护责任。 -/
def norm_45d0e196758b_14 : Norm := ⟨"电信业务经营者", "依法全面落实用户真实身份信息登记认证制度和网络信息安全制度，依法履行公民个人信息保护责任", .require⟩
theorem cases_45d0e196758b_14 : Cases norm_45d0e196758b_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公安机关应当加强对电信网络诈骗违法犯罪案件的追赃挽损，会同有关部门依照法律、行政法规和国家规定完善涉案资金处置制度，及时返还被害人的合法财产。 -/
def norm_45d0e196758b_35 : Norm := ⟨"公安机关", "加强对电信网络诈骗违法犯罪案件的追赃挽损，会同有关部门依照法律、行政法规和国家规定完善涉案资金处置制度，及时返还被害人的合法财产", .require⟩
theorem cases_45d0e196758b_35 : Cases norm_45d0e196758b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　公安机关应当会同有关部门建立健全电信网络诈骗违法犯罪案件线索举报奖励制度。 -/
def norm_45d0e196758b_36 : Norm := ⟨"公安机关", "会同有关部门建立健全电信网络诈骗违法犯罪案件线索举报奖励制度", .require⟩
theorem cases_45d0e196758b_36 : Cases norm_45d0e196758b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当做好反电信网络诈骗工作的基础设施建设和人员、装备保障，并将“96110”运营、宣传教育、人员劝返等反电信网络诈骗工作所需的必要经费纳入本级财政预算。 -/
def norm_45d0e196758b_37 : Norm := ⟨"县级以上人民政府", "做好反电信网络诈骗工作的基础设施建设和人员、装备保障，并将“96110”运营、宣传教育、人员劝返等反电信网络诈骗工作所需的必要经费纳入本级财政预算", .require⟩
theorem cases_45d0e196758b_37 : Cases norm_45d0e196758b_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当完善通报和约谈工作机制，定期通报反电信网络诈骗监测处置、案件态势等情况，对反电信网络诈骗工作履职不力的有关部门和单位进行约谈。 -/
def norm_45d0e196758b_39 : Norm := ⟨"县级以上人民政府", "完善通报和约谈工作机制，定期通报反电信网络诈骗监测处置、案件态势等情况，对反电信网络诈骗工作履职不力的有关部门和单位进行约谈", .require⟩
theorem cases_45d0e196758b_39 : Cases norm_45d0e196758b_39 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
-/
/- 原文节选　第六条　用人单位应当在开业或者设立一年内依法建立工会组织。 -/
def norm_685ed0246023_6 : Norm := ⟨"用人单位", "在开业或者设立一年内依法建立工会组织", .require⟩
theorem cases_685ed0246023_6 : Cases norm_685ed0246023_6 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
-/
/- 原文节选　第七条　各级人民政府应当依法维护归侨、侨眷职工的社会保障权益。 -/
def norm_964c4b0f9b44_7 : Norm := ⟨"各级人民政府", "依法维护归侨、侨眷职工的社会保障权益", .require⟩
theorem cases_964c4b0f9b44_7 : Cases norm_964c4b0f9b44_7 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
-/
/- 原文节选　第三条　县级以上人民政府应当将慈善事业纳入国民经济和社会发展规划，安排必要的资金用于支持慈善事业发展，建立健全工作协调机制，统筹、协调、督促和指导有关部门在各自职责范围内做好慈善事业的扶持发展和规范管理工作。 -/
def norm_1d33ab4920b9_3 : Norm := ⟨"县级以上人民政府", "将慈善事业纳入国民经济和社会发展规划，安排必要的资金用于支持慈善事业发展，建立健全工作协调机制，统筹、协调、督促和指导有关部门在各自职责范围内做好慈善事业的扶持发展和规范管理工作", .require⟩
theorem cases_1d33ab4920b9_3 : Cases norm_1d33ab4920b9_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上精神文明建设指导机构应当将慈善文化建设纳入社会主义精神文明建设规划，将慈善事业发展情况列入文明城市、文明村镇、文明单位等群众性精神文明创建活动考核内容，营造有利于慈善事业发展的社会环境。 -/
def norm_1d33ab4920b9_5 : Norm := ⟨"县级以上精神文明建设指导机构", "将慈善文化建设纳入社会主义精神文明建设规划，将慈善事业发展情况列入文明城市、文明村镇、文明单位等群众性精神文明创建活动考核内容，营造有利于慈善事业发展的社会环境", .require⟩
theorem cases_1d33ab4920b9_5 : Cases norm_1d33ab4920b9_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　慈善组织应当根据法律、法规、规章和章程的规定设立决策、执行、监督机构，明确职责权限，保证慈善活动规范有序开展。 -/
def norm_1d33ab4920b9_9 : Norm := ⟨"慈善组织", "根据法律、法规、规章和章程的规定设立决策、执行、监督机构，明确职责权限，保证慈善活动规范有序开展", .require⟩
theorem cases_1d33ab4920b9_9 : Cases norm_1d33ab4920b9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　慈善组织应当建立健全财务管理制度、会计核算和监督制度，按照规定开立银行结算账户，实行专户管理，保证会计信息真实有效。 -/
def norm_1d33ab4920b9_10 : Norm := ⟨"慈善组织", "建立健全财务管理制度、会计核算和监督制度，按照规定开立银行结算账户，实行专户管理，保证会计信息真实有效", .require⟩
theorem cases_1d33ab4920b9_10 : Cases norm_1d33ab4920b9_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省民政部门应当依托一体化智能化公共数据平台建立健全全省统一的慈善服务管理平台，开展慈善法律法规规章宣传，为慈善需求发布、慈善项目推介、慈善组织申请登记和认定、公开募捐资格审批、捐赠财产变更用途备案、慈善信托备案等提供便捷、高效服务。 -/
def norm_1d33ab4920b9_26 : Norm := ⟨"省民政部门", "依托一体化智能化公共数据平台建立健全全省统一的慈善服务管理平台，开展慈善法律法规规章宣传，为慈善需求发布、慈善项目推介、慈善组织申请登记和认定、公开募捐资格审批、捐赠财产变更用途备案、慈善信托备案等提供便捷、高效服务", .require⟩
theorem cases_1d33ab4920b9_26 : Cases norm_1d33ab4920b9_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其有关部门应当落实国家和省对慈善组织、捐赠人、受益人、慈善信托委托人的税费优惠。 -/
def norm_1d33ab4920b9_27 : Norm := ⟨"县级以上人民政府及其有关部门", "落实国家和省对慈善组织、捐赠人、受益人、慈善信托委托人的税费优惠", .require⟩
theorem cases_1d33ab4920b9_27 : Cases norm_1d33ab4920b9_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府民政部门应当会同有关部门建立慈善组织及其负责人、慈善信托受托人信用记录制度，将信用记录纳入省公共信用信息服务平台，并依法向社会公布。 -/
def norm_1d33ab4920b9_33 : Norm := ⟨"县级以上人民政府民政部门", "会同有关部门建立慈善组织及其负责人、慈善信托受托人信用记录制度，将信用记录纳入省公共信用信息服务平台，并依法向社会公布", .require⟩
theorem cases_1d33ab4920b9_33 : Cases norm_1d33ab4920b9_33 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
-/
/- 原文节选　第九条　村民委员会及其成员应当遵守宪法、法律、法规和国家的政策，遵守并组织实施村民自治章程、村规民约，办事公道，廉洁奉公，热心为村民服务，接受村民监督。 -/
def norm_d911870738d1_9 : Norm := ⟨"村民委员会及其成员", "遵守宪法、法律、法规和国家的政策，遵守并组织实施村民自治章程、村规民约，办事公道，廉洁奉公，热心为村民服务，接受村民监督", .require⟩
theorem cases_d911870738d1_9 : Cases norm_d911870738d1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　村民代表应当依法具有选举权和被选举权，遵纪守法，关心集体，具有履行职责的能力。 -/
def norm_d911870738d1_19 : Norm := ⟨"村民代表", "依法具有选举权和被选举权，遵纪守法，关心集体，具有履行职责的能力", .require⟩
theorem cases_d911870738d1_19 : Cases norm_d911870738d1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　村民代表应当向其推选户或者村民小组负责，接受村民监督。 -/
def norm_d911870738d1_21 : Norm := ⟨"村民代表", "向其推选户或者村民小组负责，接受村民监督", .require⟩
theorem cases_d911870738d1_21 : Cases norm_d911870738d1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　村民委员会应当实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各项工作制度。 -/
def norm_d911870738d1_28 : Norm := ⟨"村民委员会", "实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各项工作制度", .require⟩
theorem cases_d911870738d1_28 : Cases norm_d911870738d1_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　村民委员会应当根据完善基本公共服务、加强基层社会治理、发展农村社区居民自治的需要，推动农村社区建设。 -/
def norm_d911870738d1_38 : Norm := ⟨"村民委员会", "根据完善基本公共服务、加强基层社会治理、发展农村社区居民自治的需要，推动农村社区建设", .require⟩
theorem cases_d911870738d1_38 : Cases norm_d911870738d1_38 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
-/
/- 原文节选　第二条　县级以上人民政府应当加强对献血工作的领导，组织制定献血工作规划，建立健全献血工作协调机制和目标责任制，对本级人民政府有关部门和下一级人民政府献血工作情况进行监督，将献血工作经费纳入本级财政预算，保证献血工作有效开展。 -/
def norm_652dc64df345_2 : Norm := ⟨"县级以上人民政府", "加强对献血工作的领导，组织制定献血工作规划，建立健全献血工作协调机制和目标责任制，对本级人民政府有关部门和下一级人民政府献血工作情况进行监督，将献血工作经费纳入本级财政预算，保证献血工作有效开展", .require⟩
theorem cases_652dc64df345_2 : Cases norm_652dc64df345_2 .aligned .opposed := obligation _ _

/- 原文节选　第五条　卫生健康主管部门应当加强对献血志愿服务的推动、指导和规范。 -/
def norm_652dc64df345_5 : Norm := ⟨"卫生健康主管部门", "加强对献血志愿服务的推动、指导和规范", .require⟩
theorem cases_652dc64df345_5 : Cases norm_652dc64df345_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加强献血宣传教育工作，创造献血的良好社会氛围。 -/
def norm_652dc64df345_6 : Norm := ⟨"各级人民政府", "加强献血宣传教育工作，创造献血的良好社会氛围", .require⟩
theorem cases_652dc64df345_6 : Cases norm_652dc64df345_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　卫生健康主管部门应当根据献血工作规划和本地实际，制订年度献血工作计划，报本级人民政府批准后组织实施。 -/
def norm_652dc64df345_8 : Norm := ⟨"卫生健康主管部门", "根据献血工作规划和本地实际，制订年度献血工作计划，报本级人民政府批准后组织实施", .require⟩
theorem cases_652dc64df345_8 : Cases norm_652dc64df345_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　献血管理机构应当加强对献血动员、组织工作的协调和指导，定期向社会公示有关单位动员、组织献血活动的情况。 -/
def norm_652dc64df345_9 : Norm := ⟨"献血管理机构", "加强对献血动员、组织工作的协调和指导，定期向社会公示有关单位动员、组织献血活动的情况", .require⟩
theorem cases_652dc64df345_9 : Cases norm_652dc64df345_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当建立临床用血应急保障机制，制定临床用血应急预案，保障临床用血需要。 -/
def norm_652dc64df345_10 : Norm := ⟨"县级以上人民政府", "建立临床用血应急保障机制，制定临床用血应急预案，保障临床用血需要", .require⟩
theorem cases_652dc64df345_10 : Cases norm_652dc64df345_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　献血管理机构应当会同有关部门、单位建立团体献血应急名库。 -/
def norm_652dc64df345_11 : Norm := ⟨"献血管理机构", "会同有关部门、单位建立团体献血应急名库", .require⟩
theorem cases_652dc64df345_11 : Cases norm_652dc64df345_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省卫生健康主管部门应当充分利用现有信息网络资源，组织有关部门、血站和医疗机构等建立全省联网的血液管理信息系统，实现献血者名库、采供血信息和稀有血型公民资料库等血液管理相关信息的共享。 -/
def norm_652dc64df345_22 : Norm := ⟨"省卫生健康主管部门", "充分利用现有信息网络资源，组织有关部门、血站和医疗机构等建立全省联网的血液管理信息系统，实现献血者名库、采供血信息和稀有血型公民资料库等血液管理相关信息的共享", .require⟩
theorem cases_652dc64df345_22 : Cases norm_652dc64df345_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　卫生健康主管部门应当加强对血站和医疗机构执行献血法律、法规、规章、标准和技术规范情况的监督检查，建立健全投拆、举报制度，及时查处违法行为，维护献血者及其他当事人的合法权益。 -/
def norm_652dc64df345_23 : Norm := ⟨"卫生健康主管部门", "加强对血站和医疗机构执行献血法律、法规、规章、标准和技术规范情况的监督检查，建立健全投拆、举报制度，及时查处违法行为，维护献血者及其他当事人的合法权益", .require⟩
theorem cases_652dc64df345_23 : Cases norm_652dc64df345_23 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
-/
/- 原文节选　第十六条　矿山企业必须对机电设备及其防护装置、安全检测仪器，定期检查、维修，保证使用安全。 -/
def norm_faaa796157c7_16 : Norm := ⟨"矿山企业", "对机电设备及其防护装置、安全检测仪器，定期检查、维修，保证使用安全", .require⟩
theorem cases_faaa796157c7_16 : Cases norm_faaa796157c7_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　矿山企业必须建立健全企业负责人、职能部门、岗位职工的安全生产责任制和各项安全管理制度。 -/
def norm_faaa796157c7_27 : Norm := ⟨"矿山企业", "建立健全企业负责人、职能部门、岗位职工的安全生产责任制和各项安全管理制度", .require⟩
theorem cases_faaa796157c7_27 : Cases norm_faaa796157c7_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　矿山企业应当有管理安全生产的机构或者安全生产管理人员。 -/
def norm_faaa796157c7_30 : Norm := ⟨"矿山企业", "有管理安全生产的机构或者安全生产管理人员", .require⟩
theorem cases_faaa796157c7_30 : Cases norm_faaa796157c7_30 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
-/
/- 原文节选　第四条　县级以上人民政府应当加强对节能工作的领导，根据本行政区域国民经济和社会发展目标，将节能工作纳入国民经济和社会发展规划、年度计划，并组织编制和实施节能中长期专项规划、节能年度计划。 -/
def norm_c8c53797ea94_4 : Norm := ⟨"县级以上人民政府", "加强对节能工作的领导，根据本行政区域国民经济和社会发展目标，将节能工作纳入国民经济和社会发展规划、年度计划，并组织编制和实施节能中长期专项规划、节能年度计划", .require⟩
theorem cases_c8c53797ea94_4 : Cases norm_c8c53797ea94_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当实行有利于推进节能降耗和环境保护的产业政策，淘汰落后生产能力，限制发展高耗能、高污染行业，鼓励发展节能环保型产业，推动产业结构、企业结构、产品结构和能源消费结构调整，促进经济转型升级。 -/
def norm_c8c53797ea94_5 : Norm := ⟨"县级以上人民政府", "实行有利于推进节能降耗和环境保护的产业政策，淘汰落后生产能力，限制发展高耗能、高污染行业，鼓励发展节能环保型产业，推动产业结构、企业结构、产品结构和能源消费结构调整，促进经济转型升级", .require⟩
theorem cases_c8c53797ea94_5 : Cases norm_c8c53797ea94_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当依法将节能知识纳入国民教育和培训体系，并通过节能宣传周、节能企业、节能社区等形式和报刊、广播、网络等媒体，加强节能宣传教育和培训，普及节能科学知识，增强公众的节能意识，提倡节约型的消费方式。 -/
def norm_c8c53797ea94_6 : Norm := ⟨"县级以上人民政府", "依法将节能知识纳入国民教育和培训体系，并通过节能宣传周、节能企业、节能社区等形式和报刊、广播、网络等媒体，加强节能宣传教育和培训，普及节能科学知识，增强公众的节能意识，提倡节约型的消费方式", .require⟩
theorem cases_c8c53797ea94_6 : Cases norm_c8c53797ea94_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府节能主管部门和其他有关部门应当按照各自职责，制定工业、民用建筑、交通运输、公共机构、农业和农村节能规划并组织实施，加强对节能法律、法规和节能标准执行情况的监督检查，依法查处违法用能行为。 -/
def norm_c8c53797ea94_9 : Norm := ⟨"县级以上人民政府节能主管部门和其他有关部门", "按照各自职责，制定工业、民用建筑、交通运输、公共机构、农业和农村节能规划并组织实施，加强对节能法律、法规和节能标准执行情况的监督检查，依法查处违法用能行为", .require⟩
theorem cases_c8c53797ea94_9 : Cases norm_c8c53797ea94_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府统计部门应当会同同级有关部门，建立健全能源统计制度，完善能源统计指标体系和统计方法，加强统计执法，保证能源统计数据真实、完整。 -/
def norm_c8c53797ea94_12 : Norm := ⟨"县级以上人民政府统计部门", "会同同级有关部门，建立健全能源统计制度，完善能源统计指标体系和统计方法，加强统计执法，保证能源统计数据真实、完整", .require⟩
theorem cases_c8c53797ea94_12 : Cases norm_c8c53797ea94_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当鼓励、支持大专院校、科研院所和有条件的企事业单位参与节能服务体系建设和发展，形成开放式的节能服务市场体系。 -/
def norm_c8c53797ea94_21 : Norm := ⟨"县级以上人民政府", "鼓励、支持大专院校、科研院所和有条件的企事业单位参与节能服务体系建设和发展，形成开放式的节能服务市场体系", .require⟩
theorem cases_c8c53797ea94_21 : Cases norm_c8c53797ea94_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　用能单位应当建立健全能源消费统计制度以及各类能源消费、主要耗能设备等原始台账，确保本单位能源消费统计数据真实、准确、完整，并按照规定要求向统计部门报送有关能源统计报表。 -/
def norm_c8c53797ea94_22 : Norm := ⟨"用能单位", "建立健全能源消费统计制度以及各类能源消费、主要耗能设备等原始台账，确保本单位能源消费统计数据真实、准确、完整，并按照规定要求向统计部门报送有关能源统计报表", .require⟩
theorem cases_c8c53797ea94_22 : Cases norm_c8c53797ea94_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　电网企业应当按照国家和省节能发电调度管理有关规定，优先安排符合规定的利用清洁能源、可再生能源和热电联产、余热余压发电的机组以及其他符合资源综合利用规定的发电机组与电网并网运行。 -/
def norm_c8c53797ea94_24 : Norm := ⟨"电网企业", "按照国家和省节能发电调度管理有关规定，优先安排符合规定的利用清洁能源、可再生能源和热电联产、余热余压发电的机组以及其他符合资源综合利用规定的发电机组与电网并网运行", .require⟩
theorem cases_c8c53797ea94_24 : Cases norm_c8c53797ea94_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其有关部门应当加强城市节约用电管理，推广使用节能照明产品和节能控制技术，严格控制道路、广场、公园、公共绿地等公用设施和场所以及大型建筑物的装饰性景观照明用电。 -/
def norm_c8c53797ea94_27 : Norm := ⟨"县级以上人民政府及其有关部门", "加强城市节约用电管理，推广使用节能照明产品和节能控制技术，严格控制道路、广场、公园、公共绿地等公用设施和场所以及大型建筑物的装饰性景观照明用电", .require⟩
theorem cases_c8c53797ea94_27 : Cases norm_c8c53797ea94_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　交通运输单位应当制定并实施节能计划和节能措施，建立和完善节能管理制度，根据生产过程中运量、运力、施工作业等多种因素变化情况及时调整生产计划，提高交通用能设备的使用效率。 -/
def norm_c8c53797ea94_29 : Norm := ⟨"交通运输单位", "制定并实施节能计划和节能措施，建立和完善节能管理制度，根据生产过程中运量、运力、施工作业等多种因素变化情况及时调整生产计划，提高交通用能设备的使用效率", .require⟩
theorem cases_c8c53797ea94_29 : Cases norm_c8c53797ea94_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公共机构应当充分利用电视电话会议等现代化手段，提高效率，减少交通出行。 -/
def norm_c8c53797ea94_32 : Norm := ⟨"公共机构", "充分利用电视电话会议等现代化手段，提高效率，减少交通出行", .require⟩
theorem cases_c8c53797ea94_32 : Cases norm_c8c53797ea94_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当加强对农业和农村节能工作的资金投入，支持、推广在农业生产、农产品加工储运等方面应用节能技术和节能产品。 -/
def norm_c8c53797ea94_33 : Norm := ⟨"县级以上人民政府", "加强对农业和农村节能工作的资金投入，支持、推广在农业生产、农产品加工储运等方面应用节能技术和节能产品", .require⟩
theorem cases_c8c53797ea94_33 : Cases norm_c8c53797ea94_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　节能主管部门应当加强对重点用能单位的节能管理。 -/
def norm_c8c53797ea94_34 : Norm := ⟨"节能主管部门", "加强对重点用能单位的节能管理", .require⟩
theorem cases_c8c53797ea94_34 : Cases norm_c8c53797ea94_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　重点用能单位应当设定能源管理岗位，聘任能源管理负责人，并确定能源管理人员，报本级节能主管部门备案。 -/
def norm_c8c53797ea94_35 : Norm := ⟨"重点用能单位", "设定能源管理岗位，聘任能源管理负责人，并确定能源管理人员，报本级节能主管部门备案", .require⟩
theorem cases_c8c53797ea94_35 : Cases norm_c8c53797ea94_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　重点用能单位应当按照能源消耗总量的等级划分定期向节能主管部门报送能源利用状况报告，并对报送的能源利用状况报告的真实性负责。 -/
def norm_c8c53797ea94_36 : Norm := ⟨"重点用能单位", "按照能源消耗总量的等级划分定期向节能主管部门报送能源利用状况报告，并对报送的能源利用状况报告的真实性负责", .require⟩
theorem cases_c8c53797ea94_36 : Cases norm_c8c53797ea94_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当安排节能专项资金，支持节能技术研究开发、节能产品和技术的示范与推广应用、重点节能工程的实施、节能宣传培训、节能信息服务、合同能源管理和节能表彰奖励等。 -/
def norm_c8c53797ea94_38 : Norm := ⟨"县级以上人民政府", "安排节能专项资金，支持节能技术研究开发、节能产品和技术的示范与推广应用、重点节能工程的实施、节能宣传培训、节能信息服务、合同能源管理和节能表彰奖励等", .require⟩
theorem cases_c8c53797ea94_38 : Cases norm_c8c53797ea94_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当执行国家节约能源资源和资源综合利用的税收优惠政策，鼓励用能单位开展各类资源循环利用和减量化、无害化处理。 -/
def norm_c8c53797ea94_39 : Norm := ⟨"县级以上人民政府", "执行国家节约能源资源和资源综合利用的税收优惠政策，鼓励用能单位开展各类资源循环利用和减量化、无害化处理", .require⟩
theorem cases_c8c53797ea94_39 : Cases norm_c8c53797ea94_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当运用财税、价格等政策，支持推广合同能源管理、电力需求侧管理、节能自愿协议等节能办法，鼓励支持节能服务产业的发展。 -/
def norm_c8c53797ea94_41 : Norm := ⟨"县级以上人民政府", "运用财税、价格等政策，支持推广合同能源管理、电力需求侧管理、节能自愿协议等节能办法，鼓励支持节能服务产业的发展", .require⟩
theorem cases_c8c53797ea94_41 : Cases norm_c8c53797ea94_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当将合同能源管理项目纳入有关专项资金支持范围。 -/
def norm_c8c53797ea94_42 : Norm := ⟨"县级以上人民政府", "将合同能源管理项目纳入有关专项资金支持范围", .require⟩
theorem cases_c8c53797ea94_42 : Cases norm_c8c53797ea94_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　企业单位应当安排一定资金用于本单位的节能奖励。 -/
def norm_c8c53797ea94_43 : Norm := ⟨"企业单位", "安排一定资金用于本单位的节能奖励", .require⟩
theorem cases_c8c53797ea94_43 : Cases norm_c8c53797ea94_43 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
-/
/- 原文节选　第三条　县级以上人民政府应当加强对道路交通安全工作的领导，建立健全道路交通安全工作协调机制和安全管理责任制，制定和组织实施道路交通安全管理规划，并将道路交通安全工作纳入安全生产和社会治安综合治理考核内容。 -/
def norm_8466f6c8c5a3_3 : Norm := ⟨"县级以上人民政府", "加强对道路交通安全工作的领导，建立健全道路交通安全工作协调机制和安全管理责任制，制定和组织实施道路交通安全管理规划，并将道路交通安全工作纳入安全生产和社会治安综合治理考核内容", .require⟩
theorem cases_8466f6c8c5a3_3 : Cases norm_8466f6c8c5a3_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　任何单位和个人应当依法履行道路交通安全义务，服从公安机关交通管理部门及其交通警察的管理。 -/
def norm_8466f6c8c5a3_5 : Norm := ⟨"任何单位和个人", "依法履行道路交通安全义务，服从公安机关交通管理部门及其交通警察的管理", .require⟩
theorem cases_8466f6c8c5a3_5 : Cases norm_8466f6c8c5a3_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　机动车维修单位应当具备法律、行政法规规定的资质条件。 -/
def norm_8466f6c8c5a3_18 : Norm := ⟨"机动车维修单位", "具备法律、行政法规规定的资质条件", .require⟩
theorem cases_8466f6c8c5a3_18 : Cases norm_8466f6c8c5a3_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　报废机动车回收单位应当具备法律、行政法规规定的资质条件。 -/
def norm_8466f6c8c5a3_19 : Norm := ⟨"报废机动车回收单位", "具备法律、行政法规规定的资质条件", .require⟩
theorem cases_8466f6c8c5a3_19 : Cases norm_8466f6c8c5a3_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当在道路建设和维护经费中，按比例划拨道路交通信号灯、交通标志、交通标线、防撞护栏、交通监控及其他交通安全设施的建设和维护经费。 -/
def norm_8466f6c8c5a3_30 : Norm := ⟨"各级人民政府", "在道路建设和维护经费中，按比例划拨道路交通信号灯、交通标志、交通标线、防撞护栏、交通监控及其他交通安全设施的建设和维护经费", .require⟩
theorem cases_8466f6c8c5a3_30 : Cases norm_8466f6c8c5a3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　道路管理部门和养护单位应当保持道路路面平整、设施完好，保证照明、通风、排水等设施的正常运行，合理设置减速装置和设施。 -/
def norm_8466f6c8c5a3_31 : Norm := ⟨"道路管理部门和养护单位", "保持道路路面平整、设施完好，保证照明、通风、排水等设施的正常运行，合理设置减速装置和设施", .require⟩
theorem cases_8466f6c8c5a3_31 : Cases norm_8466f6c8c5a3_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　设区的市及县（市）人民政府应当根据道路交通发展规划和安全、畅通、方便出行的要求，制定和实施公共交通发展规划，鼓励并优先发展公共交通。 -/
def norm_8466f6c8c5a3_36 : Norm := ⟨"设区的市及县（市）人民政府", "根据道路交通发展规划和安全、畅通、方便出行的要求，制定和实施公共交通发展规划，鼓励并优先发展公共交通", .require⟩
theorem cases_8466f6c8c5a3_36 : Cases norm_8466f6c8c5a3_36 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　公安机关交通管理部门应当对办理机动车登记，发放号牌，对驾驶人考试、发证，处理道路交通安全违法行为，处理道路交通事故等事项建立公开办事制度，强化执法责任制度、执法质量考核评议制度和执法过错追究制度，并接受社会和公民的监督。 -/
def norm_8466f6c8c5a3_65 : Norm := ⟨"公安机关交通管理部门", "对办理机动车登记，发放号牌，对驾驶人考试、发证，处理道路交通安全违法行为，处理道路交通事故等事项建立公开办事制度，强化执法责任制度、执法质量考核评议制度和执法过错追究制度，并接受社会和公民的监督", .require⟩
theorem cases_8466f6c8c5a3_65 : Cases norm_8466f6c8c5a3_65 .aligned .opposed := obligation _ _

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
-/
/- 原文节选　第五条　审计机关应当加强对其依法设立的派出机构和下级审计机关的领导，建立健全工作报告、监督检查、审计质量控制等制度，提高审计监督质量和效率。 -/
def norm_0c47ceb99515_5 : Norm := ⟨"审计机关", "加强对其依法设立的派出机构和下级审计机关的领导，建立健全工作报告、监督检查、审计质量控制等制度，提高审计监督质量和效率", .require⟩
theorem cases_0c47ceb99515_5 : Cases norm_0c47ceb99515_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　审计机关应当以审计精神立身，以创新规范立业，以自身建设立信，建设信念坚定、为民服务、业务精通、作风务实、敢于担当、清正廉洁的高素质专业化审计队伍。 -/
def norm_0c47ceb99515_7 : Norm := ⟨"审计机关", "以审计精神立身，以创新规范立业，以自身建设立信，建设信念坚定、为民服务、业务精通、作风务实、敢于担当、清正廉洁的高素质专业化审计队伍", .require⟩
theorem cases_0c47ceb99515_7 : Cases norm_0c47ceb99515_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当每年向本级人民代表大会常务委员会提出审计机关对预算执行、决算草案和其他财政收支的审计工作报告。 -/
def norm_0c47ceb99515_8 : Norm := ⟨"县级以上人民政府", "每年向本级人民代表大会常务委员会提出审计机关对预算执行、决算草案和其他财政收支的审计工作报告", .require⟩
theorem cases_0c47ceb99515_8 : Cases norm_0c47ceb99515_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　审计机关应当与发展改革、科学技术、公安、民政、财政、自然资源、生态环境、住房城乡建设、农业农村、卫生健康等部门以及监察机关、审判机关、检察机关建立信息沟通机制和工作协调机制。 -/
def norm_0c47ceb99515_24 : Norm := ⟨"审计机关", "与发展改革、科学技术、公安、民政、财政、自然资源、生态环境、住房城乡建设、农业农村、卫生健康等部门以及监察机关、审判机关、检察机关建立信息沟通机制和工作协调机制", .require⟩
theorem cases_0c47ceb99515_24 : Cases norm_0c47ceb99515_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　审计机关应当建立审计业务分级质量控制和审计责任追究制度，明确审计组成员、审计组主审、审计组组长、审计机关业务部门、审理机构、总审计师和审计机关负责人责任，加强对审计业务质量的全流程控制。 -/
def norm_0c47ceb99515_25 : Norm := ⟨"审计机关", "建立审计业务分级质量控制和审计责任追究制度，明确审计组成员、审计组主审、审计组组长、审计机关业务部门、审理机构、总审计师和审计机关负责人责任，加强对审计业务质量的全流程控制", .require⟩
theorem cases_0c47ceb99515_25 : Cases norm_0c47ceb99515_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　审计机关应当依法向本级人民政府提出对本级预算执行、决算草案和其他财政收支的审计结果报告、专项审计调查报告以及本级人民政府要求的其他审计报告，并同时报告上一级审计机关。 -/
def norm_0c47ceb99515_30 : Norm := ⟨"审计机关", "依法向本级人民政府提出对本级预算执行、决算草案和其他财政收支的审计结果报告、专项审计调查报告以及本级人民政府要求的其他审计报告，并同时报告上一级审计机关", .require⟩
theorem cases_0c47ceb99515_30 : Cases norm_0c47ceb99515_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当落实上级审计机关组织或者实施的涉及本行政区域的审计整改工作，以及本级预算执行、决算草案和其他财政收支审计查出问题的整改工作，并将审计工作报告中指出问题的整改情况和处理结果向本级人民代表大会常务委员会报告。 -/
def norm_0c47ceb99515_34 : Norm := ⟨"县级以上人民政府", "落实上级审计机关组织或者实施的涉及本行政区域的审计整改工作，以及本级预算执行、决算草案和其他财政收支审计查出问题的整改工作，并将审计工作报告中指出问题的整改情况和处理结果向本级人民代表大会常务委员会报告", .require⟩
theorem cases_0c47ceb99515_34 : Cases norm_0c47ceb99515_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当建立健全审计整改督促检查机制，对审计发现的问题责令被审计单位及时研究整改，并将其整改情况纳入督查督办事项。 -/
def norm_0c47ceb99515_35 : Norm := ⟨"县级以上人民政府", "建立健全审计整改督促检查机制，对审计发现的问题责令被审计单位及时研究整改，并将其整改情况纳入督查督办事项", .require⟩
theorem cases_0c47ceb99515_35 : Cases norm_0c47ceb99515_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　审计机关应当完善审计常态化经济体检机制，通过审计数据获取标准化、分析预警常态化、问题发现智能化、整改共治协同化，推动构建数据共享、业务协同、智能应用的审计数字化工作体系，推进审计监督全过程数字化、智能化。 -/
def norm_0c47ceb99515_39 : Norm := ⟨"审计机关", "完善审计常态化经济体检机制，通过审计数据获取标准化、分析预警常态化、问题发现智能化、整改共治协同化，推动构建数据共享、业务协同、智能应用的审计数字化工作体系，推进审计监督全过程数字化、智能化", .require⟩
theorem cases_0c47ceb99515_39 : Cases norm_0c47ceb99515_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　审计机关应当完善审计整改一体化智能管理系统，实施审计整改在线办理工作机制，加强与其他整体智治应用系统互联互通，实现审计整改数字化闭环管控。 -/
def norm_0c47ceb99515_44 : Norm := ⟨"审计机关", "完善审计整改一体化智能管理系统，实施审计整改在线办理工作机制，加强与其他整体智治应用系统互联互通，实现审计整改数字化闭环管控", .require⟩
theorem cases_0c47ceb99515_44 : Cases norm_0c47ceb99515_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　被审计单位应当依托审计整改一体化智能管理系统，按照审计机关要求在线报送审计整改方案、审计整改情况、审计决定执行情况及其证明材料。 -/
def norm_0c47ceb99515_45 : Norm := ⟨"被审计单位", "依托审计整改一体化智能管理系统，按照审计机关要求在线报送审计整改方案、审计整改情况、审计决定执行情况及其证明材料", .require⟩
theorem cases_0c47ceb99515_45 : Cases norm_0c47ceb99515_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　审计机关应当加强对审计整改数据的综合查询、分析利用，构建多跨协同、多维评价、数据共享的在线应用场景，及时跟踪整改进度、实时了解整改成效、适时推送风险预警，发挥数据在审计整改工作中的作用。 -/
def norm_0c47ceb99515_46 : Norm := ⟨"审计机关", "加强对审计整改数据的综合查询、分析利用，构建多跨协同、多维评价、数据共享的在线应用场景，及时跟踪整改进度、实时了解整改成效、适时推送风险预警，发挥数据在审计整改工作中的作用", .require⟩
theorem cases_0c47ceb99515_46 : Cases norm_0c47ceb99515_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　被审计单位应当按照国家和省有关规定建立健全内部审计制度，明确承担内部审计职责的机构和人员，开展内部审计工作。 -/
def norm_0c47ceb99515_48 : Norm := ⟨"被审计单位", "按照国家和省有关规定建立健全内部审计制度，明确承担内部审计职责的机构和人员，开展内部审计工作", .require⟩
theorem cases_0c47ceb99515_48 : Cases norm_0c47ceb99515_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当加强对本行政区域内的内部审计工作的领导和考核，推动内部审计与审计机关审计的协同。 -/
def norm_0c47ceb99515_49 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内的内部审计工作的领导和考核，推动内部审计与审计机关审计的协同", .require⟩
theorem cases_0c47ceb99515_49 : Cases norm_0c47ceb99515_49 .aligned .opposed := obligation _ _

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
-/
/- 原文节选　第五条　各级人民政府应当倡导好家规、好家训、好家风，按照国家有关规定对为家庭教育工作做出突出成绩和贡献的单位和个人给予褒扬，引导全社会注重家庭、注重家教、注重家风。 -/
def norm_454992841977_5 : Norm := ⟨"各级人民政府", "倡导好家规、好家训、好家风，按照国家有关规定对为家庭教育工作做出突出成绩和贡献的单位和个人给予褒扬，引导全社会注重家庭、注重家教、注重家风", .require⟩
theorem cases_454992841977_5 : Cases norm_454992841977_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当将家庭教育事业发展纳入国民经济和社会发展规划，制定家庭教育工作专项规划，发展家庭教育公共服务，组织对家庭教育工作情况进行评估和检查。 -/
def norm_454992841977_10 : Norm := ⟨"各级人民政府", "将家庭教育事业发展纳入国民经济和社会发展规划，制定家庭教育工作专项规划，发展家庭教育公共服务，组织对家庭教育工作情况进行评估和检查", .require⟩
theorem cases_454992841977_10 : Cases norm_454992841977_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当将家庭教育工作经费纳入财政预算，统筹相关部门、人民团体的家庭教育工作经费，结合财力状况，逐步增加对家庭教育工作的投入。 -/
def norm_454992841977_11 : Norm := ⟨"各级人民政府", "将家庭教育工作经费纳入财政预算，统筹相关部门、人民团体的家庭教育工作经费，结合财力状况，逐步增加对家庭教育工作的投入", .require⟩
theorem cases_454992841977_11 : Cases norm_454992841977_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府应当组织妇女联合会和教育、卫生健康等部门，根据《全国家庭教育指导大纲》编写不同年龄段的家庭教育指导读本，制定相应的家庭教育指导工作规范和评估规范。 -/
def norm_454992841977_13 : Norm := ⟨"省人民政府", "组织妇女联合会和教育、卫生健康等部门，根据《全国家庭教育指导大纲》编写不同年龄段的家庭教育指导读本，制定相应的家庭教育指导工作规范和评估规范", .require⟩
theorem cases_454992841977_13 : Cases norm_454992841977_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当组织妇女联合会和教育、民政、卫生健康等部门，依托家长学校、儿童之家、妇女儿童活动中心、城乡社区教育机构、婚姻登记机构、妇幼保健机构等，建立家庭教育指导服务中心和服务站点，健全家庭教育公共服务体系。 -/
def norm_454992841977_14 : Norm := ⟨"县级以上人民政府", "组织妇女联合会和教育、民政、卫生健康等部门，依托家长学校、儿童之家、妇女儿童活动中心、城乡社区教育机构、婚姻登记机构、妇幼保健机构等，建立家庭教育指导服务中心和服务站点，健全家庭教育公共服务体系", .require⟩
theorem cases_454992841977_14 : Cases norm_454992841977_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当组织妇女联合会和教育、民政、卫生健康等部门，通过开设网上家长学校、家庭教育网络课程等，提供家庭教育网络公共服务。 -/
def norm_454992841977_15 : Norm := ⟨"县级以上人民政府", "组织妇女联合会和教育、民政、卫生健康等部门，通过开设网上家长学校、家庭教育网络课程等，提供家庭教育网络公共服务", .require⟩
theorem cases_454992841977_15 : Cases norm_454992841977_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当组织妇女联合会和教育、卫生健康、人力资源和社会保障等部门，建设专业的家庭教育指导工作队伍，开展家庭教育指导人才培训，提高家庭教育指导工作人员的业务能力。 -/
def norm_454992841977_16 : Norm := ⟨"县级以上人民政府", "组织妇女联合会和教育、卫生健康、人力资源和社会保障等部门，建设专业的家庭教育指导工作队伍，开展家庭教育指导人才培训，提高家庭教育指导工作人员的业务能力", .require⟩
theorem cases_454992841977_16 : Cases norm_454992841977_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当培育提供家庭教育指导服务的社会工作服务机构、志愿服务组织和企业。 -/
def norm_454992841977_18 : Norm := ⟨"县级以上人民政府", "培育提供家庭教育指导服务的社会工作服务机构、志愿服务组织和企业", .require⟩
theorem cases_454992841977_18 : Cases norm_454992841977_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当组织妇女联合会和民政、教育、卫生健康、司法行政等部门，对留守儿童、困境儿童等提供家庭教育帮扶和指导。 -/
def norm_454992841977_19 : Norm := ⟨"县级以上人民政府", "组织妇女联合会和民政、教育、卫生健康、司法行政等部门，对留守儿童、困境儿童等提供家庭教育帮扶和指导", .require⟩
theorem cases_454992841977_19 : Cases norm_454992841977_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校应当建立健全家庭教育指导工作制度，将家庭教育指导工作纳入学校工作计划，建立家庭教育指导教师队伍，将家庭教育指导工作纳入师资培训内容。 -/
def norm_454992841977_20 : Norm := ⟨"学校", "建立健全家庭教育指导工作制度，将家庭教育指导工作纳入学校工作计划，建立家庭教育指导教师队伍，将家庭教育指导工作纳入师资培训内容", .require⟩
theorem cases_454992841977_20 : Cases norm_454992841977_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学校应当建立家长学校，按照规定组织开展家庭教育指导活动，对父母进行家庭教育培训、咨询和辅导，指导父母掌握科学的家庭教育方法。 -/
def norm_454992841977_21 : Norm := ⟨"学校", "建立家长学校，按照规定组织开展家庭教育指导活动，对父母进行家庭教育培训、咨询和辅导，指导父母掌握科学的家庭教育方法", .require⟩
theorem cases_454992841977_21 : Cases norm_454992841977_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学校应当发挥家长委员会作用，沟通学校教育与家庭教育，推进家校合作。 -/
def norm_454992841977_22 : Norm := ⟨"学校", "发挥家长委员会作用，沟通学校教育与家庭教育，推进家校合作", .require⟩
theorem cases_454992841977_22 : Cases norm_454992841977_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　学校应当关注残疾、单亲、情绪行为障碍、经历重大变故、遭受侵害以及有其他特殊情况的学生，与其父母共同研究并指导开展家庭教育。 -/
def norm_454992841977_23 : Norm := ⟨"学校", "关注残疾、单亲、情绪行为障碍、经历重大变故、遭受侵害以及有其他特殊情况的学生，与其父母共同研究并指导开展家庭教育", .require⟩
theorem cases_454992841977_23 : Cases norm_454992841977_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　婚姻登记机构应当通过现场咨询辅导、播放宣传教育片等形式，为新婚夫妻提供家庭教育指导。 -/
def norm_454992841977_25 : Norm := ⟨"婚姻登记机构", "通过现场咨询辅导、播放宣传教育片等形式，为新婚夫妻提供家庭教育指导", .require⟩
theorem cases_454992841977_25 : Cases norm_454992841977_25 .aligned .opposed := obligation _ _

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
-/
/- 原文节选　第三条　县级以上人民政府应当将促进家政服务业发展工作纳入国民经济和社会发展规划纲要，制定规范和促进家政服务业发展的政策措施，建立健全相应的工作协调机制，并将家政服务业管理工作所需经费纳入本级财政预算。 -/
def norm_78ffd45f68da_3 : Norm := ⟨"县级以上人民政府", "将促进家政服务业发展工作纳入国民经济和社会发展规划纲要，制定规范和促进家政服务业发展的政策措施，建立健全相应的工作协调机制，并将家政服务业管理工作所需经费纳入本级财政预算", .require⟩
theorem cases_78ffd45f68da_3 : Cases norm_78ffd45f68da_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　家政服务行业组织应当加强行业自律和诚信建设，建立健全行业服务规范，引导家政服务机构和家政服务人员提升服务质量，配合有关部门开展行业监管，依法开展家政服务纠纷调解，维护家政服务各方的合法权益。 -/
def norm_78ffd45f68da_5 : Norm := ⟨"家政服务行业组织", "加强行业自律和诚信建设，建立健全行业服务规范，引导家政服务机构和家政服务人员提升服务质量，配合有关部门开展行业监管，依法开展家政服务纠纷调解，维护家政服务各方的合法权益", .require⟩
theorem cases_78ffd45f68da_5 : Cases norm_78ffd45f68da_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省商务主管部门应当依托一体化智能化公共数据平台，建设全省统一的“浙里家政”综合管理服务平台（以下简称“浙里家政”），并负责其运行、维护和管理。 -/
def norm_78ffd45f68da_6 : Norm := ⟨"省商务主管部门", "依托一体化智能化公共数据平台，建设全省统一的“浙里家政”综合管理服务平台（以下简称“浙里家政”），并负责其运行、维护和管理", .require⟩
theorem cases_78ffd45f68da_6 : Cases norm_78ffd45f68da_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省商务主管部门应当会同省市场监督管理部门，根据家政服务的不同事项分类制定家政服务合同示范文本，并推广使用。 -/
def norm_78ffd45f68da_13 : Norm := ⟨"省商务主管部门", "会同省市场监督管理部门，根据家政服务的不同事项分类制定家政服务合同示范文本，并推广使用", .require⟩
theorem cases_78ffd45f68da_13 : Cases norm_78ffd45f68da_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当畅通12345政务服务热线等投诉渠道，建立健全家政服务纠纷多元预防调处化解机制，依法及时化解家政服务活动中产生的纠纷。 -/
def norm_78ffd45f68da_14 : Norm := ⟨"县级以上人民政府", "畅通12345政务服务热线等投诉渠道，建立健全家政服务纠纷多元预防调处化解机制，依法及时化解家政服务活动中产生的纠纷", .require⟩
theorem cases_78ffd45f68da_14 : Cases norm_78ffd45f68da_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　家政服务机构应当建立健全内部管理制度，完善服务质量评估和激励机制，公开服务项目和收费标准，提升家政服务质量，维护家政服务人员、家政服务用户的合法权益。 -/
def norm_78ffd45f68da_16 : Norm := ⟨"家政服务机构", "建立健全内部管理制度，完善服务质量评估和激励机制，公开服务项目和收费标准，提升家政服务质量，维护家政服务人员、家政服务用户的合法权益", .require⟩
theorem cases_78ffd45f68da_16 : Cases norm_78ffd45f68da_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府及其有关部门应当加大对家政服务业的支持力度，改善家政服务人员的从业环境，促进家政服务机构发展，培育家政服务区域特色品牌。 -/
def norm_78ffd45f68da_28 : Norm := ⟨"县级以上人民政府及其有关部门", "加大对家政服务业的支持力度，改善家政服务人员的从业环境，促进家政服务机构发展，培育家政服务区域特色品牌", .require⟩
theorem cases_78ffd45f68da_28 : Cases norm_78ffd45f68da_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人力资源社会保障主管部门应当将母婴护理员、养老护理员等市场急需的家政服务纳入职业培训目录和紧缺职业（工种）目录。 -/
def norm_78ffd45f68da_30 : Norm := ⟨"省人力资源社会保障主管部门", "将母婴护理员、养老护理员等市场急需的家政服务纳入职业培训目录和紧缺职业（工种）目录", .require⟩
theorem cases_78ffd45f68da_30 : Cases norm_78ffd45f68da_30 .aligned .opposed := obligation _ _

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
-/
/- 原文节选　第四条　县级以上人民政府应当加强对促进就业工作的领导，建立健全促进就业工作协调机制，将促进就业工作纳入国民经济和社会发展规划纲要，制定实施促进就业中长期规划和年度工作计划，并将所需经费列入财政预算。 -/
def norm_14fe127ce9b8_4 : Norm := ⟨"县级以上人民政府", "加强对促进就业工作的领导，建立健全促进就业工作协调机制，将促进就业工作纳入国民经济和社会发展规划纲要，制定实施促进就业中长期规划和年度工作计划，并将所需经费列入财政预算", .require⟩
theorem cases_14fe127ce9b8_4 : Cases norm_14fe127ce9b8_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府及有关部门应当建立促进就业工作目标责任制，合理设定促进就业工作目标任务，将促进就业工作纳入政府绩效考核评价体系，对所属部门和下一级人民政府促进就业工作成效实施考核评价。 -/
def norm_14fe127ce9b8_5 : Norm := ⟨"各级人民政府及有关部门", "建立促进就业工作目标责任制，合理设定促进就业工作目标任务，将促进就业工作纳入政府绩效考核评价体系，对所属部门和下一级人民政府促进就业工作成效实施考核评价", .require⟩
theorem cases_14fe127ce9b8_5 : Cases norm_14fe127ce9b8_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及有关部门应当弘扬劳模精神、劳动精神和工匠精神，加强促进就业工作的宣传教育，普及就业、劳动权益保护法律法规和相关知识，倡导劳动者树立诚信就业和正确的择业观念，营造劳动光荣的社会风尚。 -/
def norm_14fe127ce9b8_8 : Norm := ⟨"县级以上人民政府及有关部门", "弘扬劳模精神、劳动精神和工匠精神，加强促进就业工作的宣传教育，普及就业、劳动权益保护法律法规和相关知识，倡导劳动者树立诚信就业和正确的择业观念，营造劳动光荣的社会风尚", .require⟩
theorem cases_14fe127ce9b8_8 : Cases norm_14fe127ce9b8_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当按照国家和省有关规定，对在促进就业工作中作出显著成绩的单位和个人，给予表彰激励。 -/
def norm_14fe127ce9b8_9 : Norm := ⟨"县级以上人民政府", "按照国家和省有关规定，对在促进就业工作中作出显著成绩的单位和个人，给予表彰激励", .require⟩
theorem cases_14fe127ce9b8_9 : Cases norm_14fe127ce9b8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府及其经济和信息化等部门应当根据本地区实际，推动传统制造业改造提升，支持经营主体创造技术型、技能型就业岗位，促进制造业高质量就业。 -/
def norm_14fe127ce9b8_11 : Norm := ⟨"县级以上人民政府及其经济和信息化等部门", "根据本地区实际，推动传统制造业改造提升，支持经营主体创造技术型、技能型就业岗位，促进制造业高质量就业", .require⟩
theorem cases_14fe127ce9b8_11 : Cases norm_14fe127ce9b8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府及有关部门应当实施数字经济创新发展战略，推进数字产业化、产业数字化，创造更多数字经济领域就业机会。 -/
def norm_14fe127ce9b8_12 : Norm := ⟨"县级以上人民政府及有关部门", "实施数字经济创新发展战略，推进数字产业化、产业数字化，创造更多数字经济领域就业机会", .require⟩
theorem cases_14fe127ce9b8_12 : Cases norm_14fe127ce9b8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府及有关部门应当建立健全培育中小微企业、个体工商户发展的工作体系，分类制定扶持、帮扶政策，发挥中小微企业、个体工商户吸纳就业、稳定和增加就业岗位的重大作用，并将稳定和增加就业岗位情况作为给予奖励、补贴的重要因素。 -/
def norm_14fe127ce9b8_13 : Norm := ⟨"县级以上人民政府及有关部门", "建立健全培育中小微企业、个体工商户发展的工作体系，分类制定扶持、帮扶政策，发挥中小微企业、个体工商户吸纳就业、稳定和增加就业岗位的重大作用，并将稳定和增加就业岗位情况作为给予奖励、补贴的重要因素", .require⟩
theorem cases_14fe127ce9b8_13 : Cases norm_14fe127ce9b8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府及有关部门应当完善户籍、住房、子女入学、档案以及其他安居政策，吸引各类人才在本地区就业创业，支持用人单位引进和储备高层次、高技能人才。 -/
def norm_14fe127ce9b8_18 : Norm := ⟨"县级以上人民政府及有关部门", "完善户籍、住房、子女入学、档案以及其他安居政策，吸引各类人才在本地区就业创业，支持用人单位引进和储备高层次、高技能人才", .require⟩
theorem cases_14fe127ce9b8_18 : Cases norm_14fe127ce9b8_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当统筹规划建设小微企业创业基地、创业孵化基地、众创空间等创业平台，提升创业平台服务能力，推动创业平台为创业人员提供创业指导、项目孵化、项目推介等服务。 -/
def norm_14fe127ce9b8_22 : Norm := ⟨"县级以上人民政府", "统筹规划建设小微企业创业基地、创业孵化基地、众创空间等创业平台，提升创业平台服务能力，推动创业平台为创业人员提供创业指导、项目孵化、项目推介等服务", .require⟩
theorem cases_14fe127ce9b8_22 : Cases norm_14fe127ce9b8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及有关部门应当推动构建覆盖不同创业群体、不同创业阶段的创业培训体系，培育创业培训机构，完善创业培训政策，提高劳动者的创业意识和创业能力。 -/
def norm_14fe127ce9b8_23 : Norm := ⟨"县级以上人民政府及有关部门", "推动构建覆盖不同创业群体、不同创业阶段的创业培训体系，培育创业培训机构，完善创业培训政策，提高劳动者的创业意识和创业能力", .require⟩
theorem cases_14fe127ce9b8_23 : Cases norm_14fe127ce9b8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及有关部门应当支持、引导相关经营主体与有创业意愿和创业能力的高等学校毕业生、退役军人、农民工等在乡村合作创业，带动农村居民就业。 -/
def norm_14fe127ce9b8_26 : Norm := ⟨"县级以上人民政府及有关部门", "支持、引导相关经营主体与有创业意愿和创业能力的高等学校毕业生、退役军人、农民工等在乡村合作创业，带动农村居民就业", .require⟩
theorem cases_14fe127ce9b8_26 : Cases norm_14fe127ce9b8_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当建立健全公共就业服务体系和政府购买就业服务机制，加强公共就业服务机构建设，统筹布局公共就业服务网点和服务力量，形成覆盖城乡、便捷可及的就业服务圈，采取措施提升公共就业服务专业化水平。 -/
def norm_14fe127ce9b8_27 : Norm := ⟨"县级以上人民政府", "建立健全公共就业服务体系和政府购买就业服务机制，加强公共就业服务机构建设，统筹布局公共就业服务网点和服务力量，形成覆盖城乡、便捷可及的就业服务圈，采取措施提升公共就业服务专业化水平", .require⟩
theorem cases_14fe127ce9b8_27 : Cases norm_14fe127ce9b8_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人力资源社会保障部门应当依托一体化智能化公共数据平台，建设全省统一的公共就业服务系统。 -/
def norm_14fe127ce9b8_28 : Norm := ⟨"省人力资源社会保障部门", "依托一体化智能化公共数据平台，建设全省统一的公共就业服务系统", .require⟩
theorem cases_14fe127ce9b8_28 : Cases norm_14fe127ce9b8_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公共就业服务机构应当按照国家和省有关规定为劳动者提供就业失业登记、就业政策咨询、职业指导、职业介绍等服务，及时发布职业供求信息、市场工资指导价位信息和职业培训信息，定期组织职业指导师、公共就业创业服务专家等深入基层服务网点提供服务，对就业困难人员实施就业援助。 -/
def norm_14fe127ce9b8_29 : Norm := ⟨"公共就业服务机构", "按照国家和省有关规定为劳动者提供就业失业登记、就业政策咨询、职业指导、职业介绍等服务，及时发布职业供求信息、市场工资指导价位信息和职业培训信息，定期组织职业指导师、公共就业创业服务专家等深入基层服务网点提供服务，对就业困难人员实施就业援助", .require⟩
theorem cases_14fe127ce9b8_29 : Cases norm_14fe127ce9b8_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府及有关部门应当加大对灵活就业的支持力度，合理布局零工市场，优化灵活就业环境，拓宽灵活就业渠道。 -/
def norm_14fe127ce9b8_30 : Norm := ⟨"县级以上人民政府及有关部门", "加大对灵活就业的支持力度，合理布局零工市场，优化灵活就业环境，拓宽灵活就业渠道", .require⟩
theorem cases_14fe127ce9b8_30 : Cases norm_14fe127ce9b8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当发挥市场化就业服务作用，培育经营性人力资源服务机构，促进人力资源服务业规范发展。 -/
def norm_14fe127ce9b8_31 : Norm := ⟨"县级以上人民政府", "发挥市场化就业服务作用，培育经营性人力资源服务机构，促进人力资源服务业规范发展", .require⟩
theorem cases_14fe127ce9b8_31 : Cases norm_14fe127ce9b8_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　人力资源社会保障部门应当会同同级有关部门编制用人单位、劳动者享受就业扶持政策的清单，并向社会公布。 -/
def norm_14fe127ce9b8_33 : Norm := ⟨"人力资源社会保障部门", "会同同级有关部门编制用人单位、劳动者享受就业扶持政策的清单，并向社会公布", .require⟩
theorem cases_14fe127ce9b8_33 : Cases norm_14fe127ce9b8_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人力资源社会保障部门应当建立健全就业登记制度和失业登记制度，依托公共就业服务系统，实施就业与社会保险一体化登记，及时、准确掌握劳动者就业和失业状况。 -/
def norm_14fe127ce9b8_34 : Norm := ⟨"省人力资源社会保障部门", "建立健全就业登记制度和失业登记制度，依托公共就业服务系统，实施就业与社会保险一体化登记，及时、准确掌握劳动者就业和失业状况", .require⟩
theorem cases_14fe127ce9b8_34 : Cases norm_14fe127ce9b8_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当建立健全劳动力调查统计制度，完善就业失业监测体系。 -/
def norm_14fe127ce9b8_35 : Norm := ⟨"县级以上人民政府", "建立健全劳动力调查统计制度，完善就业失业监测体系", .require⟩
theorem cases_14fe127ce9b8_35 : Cases norm_14fe127ce9b8_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当健全失业风险预警机制，开展动态监测和风险评估，制定失业风险应对预案，明确临时性就业帮扶应对措施。 -/
def norm_14fe127ce9b8_36 : Norm := ⟨"县级以上人民政府", "健全失业风险预警机制，开展动态监测和风险评估，制定失业风险应对预案，明确临时性就业帮扶应对措施", .require⟩
theorem cases_14fe127ce9b8_36 : Cases norm_14fe127ce9b8_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当根据全省重大战略部署和区域产业发展规划，优化职业教育布局，支持和规范社会力量兴办职业教育，提高职业教育质量，推进技能型社会建设。 -/
def norm_14fe127ce9b8_37 : Norm := ⟨"县级以上人民政府", "根据全省重大战略部署和区域产业发展规划，优化职业教育布局，支持和规范社会力量兴办职业教育，提高职业教育质量，推进技能型社会建设", .require⟩
theorem cases_14fe127ce9b8_37 : Cases norm_14fe127ce9b8_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府及有关部门应当推动用人单位开展职工教育和培训，支持用人单位通过设立培训中心、技能大师工作室、高技能人才培训基地等方式，培养技能人才。 -/
def norm_14fe127ce9b8_41 : Norm := ⟨"县级以上人民政府及有关部门", "推动用人单位开展职工教育和培训，支持用人单位通过设立培训中心、技能大师工作室、高技能人才培训基地等方式，培养技能人才", .require⟩
theorem cases_14fe127ce9b8_41 : Cases norm_14fe127ce9b8_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　省人力资源社会保障部门应当会同省有关部门建立健全技能人才评价体系，完善职业资格评价、职业技能等级认定、专项职业能力考核等技能人才多元评价机制，支持社会培训评价组织开展职业技能等级认定，支持符合条件的用人单位结合生产经营特点和实际需要，按照有关规定自主开展技能人才评价。 -/
def norm_14fe127ce9b8_42 : Norm := ⟨"省人力资源社会保障部门", "会同省有关部门建立健全技能人才评价体系，完善职业资格评价、职业技能等级认定、专项职业能力考核等技能人才多元评价机制，支持社会培训评价组织开展职业技能等级认定，支持符合条件的用人单位结合生产经营特点和实际需要，按照有关规定自主开展技能人才评价", .require⟩
theorem cases_14fe127ce9b8_42 : Cases norm_14fe127ce9b8_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人力资源社会保障部门应当完善职业技能竞赛体系，建立健全竞赛保障激励机制，推行职业技能竞赛与展览、展会等相结合的办赛模式，推动用人单位、社会组织多方参与竞赛活动。 -/
def norm_14fe127ce9b8_43 : Norm := ⟨"省人力资源社会保障部门", "完善职业技能竞赛体系，建立健全竞赛保障激励机制，推行职业技能竞赛与展览、展会等相结合的办赛模式，推动用人单位、社会组织多方参与竞赛活动", .require⟩
theorem cases_14fe127ce9b8_43 : Cases norm_14fe127ce9b8_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当落实国家和省有关高等学校毕业生就业创业的税费优惠、补贴等扶持政策，并采取措施扩大托育服务、医疗卫生、社区服务、养老服务、乡村振兴等领域的就业空间，多渠道促进高等学校毕业生就业创业。 -/
def norm_14fe127ce9b8_44 : Norm := ⟨"县级以上人民政府", "落实国家和省有关高等学校毕业生就业创业的税费优惠、补贴等扶持政策，并采取措施扩大托育服务、医疗卫生、社区服务、养老服务、乡村振兴等领域的就业空间，多渠道促进高等学校毕业生就业创业", .require⟩
theorem cases_14fe127ce9b8_44 : Cases norm_14fe127ce9b8_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府及有关部门应当完善妇女就业保障政策措施，开展妇女就业服务专项活动，为就业困难的妇女提供必要的扶持。 -/
def norm_14fe127ce9b8_47 : Norm := ⟨"县级以上人民政府及有关部门", "完善妇女就业保障政策措施，开展妇女就业服务专项活动，为就业困难的妇女提供必要的扶持", .require⟩
theorem cases_14fe127ce9b8_47 : Cases norm_14fe127ce9b8_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当统筹城乡就业政策，建立健全城乡劳动者平等就业制度和城乡统一的公共就业创业服务体系，提供均等化公共就业服务，引导本省农业转移人口有序就业。 -/
def norm_14fe127ce9b8_48 : Norm := ⟨"县级以上人民政府", "统筹城乡就业政策，建立健全城乡劳动者平等就业制度和城乡统一的公共就业创业服务体系，提供均等化公共就业服务，引导本省农业转移人口有序就业", .require⟩
theorem cases_14fe127ce9b8_48 : Cases norm_14fe127ce9b8_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当建立健全残疾人就业扶持与保护措施，落实残疾人集中就业、按比例就业制度，按照规定将残疾人就业保障金优先用于支持残疾人就业，为残疾人就业创造条件。 -/
def norm_14fe127ce9b8_49 : Norm := ⟨"县级以上人民政府", "建立健全残疾人就业扶持与保护措施，落实残疾人集中就业、按比例就业制度，按照规定将残疾人就业保障金优先用于支持残疾人就业，为残疾人就业创造条件", .require⟩
theorem cases_14fe127ce9b8_49 : Cases norm_14fe127ce9b8_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府及有关部门应当按照国家和省有关规定，做好刑满释放人员、涉邪教人员、吸毒人员和社区矫正对象的就业指导、求职应聘、职业培训、权益保障等相关工作，支持用人单位申请成为安置帮教基地。 -/
def norm_14fe127ce9b8_50 : Norm := ⟨"县级以上人民政府及有关部门", "按照国家和省有关规定，做好刑满释放人员、涉邪教人员、吸毒人员和社区矫正对象的就业指导、求职应聘、职业培训、权益保障等相关工作，支持用人单位申请成为安置帮教基地", .require⟩
theorem cases_14fe127ce9b8_50 : Cases norm_14fe127ce9b8_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　各级人民政府应当建立健全就业援助制度，依法采取税费减免、贷款贴息、岗位补贴、公益性岗位安置等措施，对就业困难人员实行优先扶持和重点帮助。 -/
def norm_14fe127ce9b8_51 : Norm := ⟨"各级人民政府", "建立健全就业援助制度，依法采取税费减免、贷款贴息、岗位补贴、公益性岗位安置等措施，对就业困难人员实行优先扶持和重点帮助", .require⟩
theorem cases_14fe127ce9b8_51 : Cases norm_14fe127ce9b8_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　省人力资源社会保障部门应当建立统一的就业困难人员信息数据库。 -/
def norm_14fe127ce9b8_52 : Norm := ⟨"省人力资源社会保障部门", "建立统一的就业困难人员信息数据库", .require⟩
theorem cases_14fe127ce9b8_52 : Cases norm_14fe127ce9b8_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　各级人民政府及有关部门应当创造公平就业的环境，消除影响公平就业的不合理限制和就业歧视，保护劳动者合法权益。 -/
def norm_14fe127ce9b8_58 : Norm := ⟨"各级人民政府及有关部门", "创造公平就业的环境，消除影响公平就业的不合理限制和就业歧视，保护劳动者合法权益", .require⟩
theorem cases_14fe127ce9b8_58 : Cases norm_14fe127ce9b8_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　各级人民政府及有关部门应当平等保护妇女劳动权益，对女职工在产假期间用人单位缴纳的社会保险费按照规定予以补贴。 -/
def norm_14fe127ce9b8_60 : Norm := ⟨"各级人民政府及有关部门", "平等保护妇女劳动权益，对女职工在产假期间用人单位缴纳的社会保险费按照规定予以补贴", .require⟩
theorem cases_14fe127ce9b8_60 : Cases norm_14fe127ce9b8_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级以上人民政府及有关部门应当按照国家和省有关规定维护新就业形态劳动者的劳动保障权益，引导平台企业与新就业形态劳动者开展协商，明确工作内容、劳动报酬、劳动保护、职业伤害保障等内容，合理确定双方的权利义务。 -/
def norm_14fe127ce9b8_63 : Norm := ⟨"县级以上人民政府及有关部门", "按照国家和省有关规定维护新就业形态劳动者的劳动保障权益，引导平台企业与新就业形态劳动者开展协商，明确工作内容、劳动报酬、劳动保护、职业伤害保障等内容，合理确定双方的权利义务", .require⟩
theorem cases_14fe127ce9b8_63 : Cases norm_14fe127ce9b8_63 .aligned .opposed := obligation _ _

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
-/
/- 原文节选　第五条　县级以上人民政府应当将构建和谐劳动关系纳入国民经济和社会发展规划、政府目标责任考核体系，完善政府与同级工会联席会议制度，支持工会依法实施工会劳动法律监督。 -/
def norm_27b8b8410cb3_5 : Norm := ⟨"县级以上人民政府", "将构建和谐劳动关系纳入国民经济和社会发展规划、政府目标责任考核体系，完善政府与同级工会联席会议制度，支持工会依法实施工会劳动法律监督", .require⟩
theorem cases_27b8b8410cb3_5 : Cases norm_27b8b8410cb3_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　用人单位应当配合工会依法实施的工会劳动法律监督。 -/
def norm_27b8b8410cb3_8 : Norm := ⟨"用人单位", "配合工会依法实施的工会劳动法律监督", .require⟩
theorem cases_27b8b8410cb3_8 : Cases norm_27b8b8410cb3_8 .aligned .opposed := obligation _ _

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
-/
/- 原文节选　第四条　县级以上人民政府应当组织社会保险、卫生健康、医疗保障、应急管理、财政等部门和工会等组织建立工伤保险协调机制，建设信息共享平台，加强对策研究，协调解决相关重大事项，提高工伤保险水平。 -/
def norm_01e6c2befb13_4 : Norm := ⟨"县级以上人民政府", "组织社会保险、卫生健康、医疗保障、应急管理、财政等部门和工会等组织建立工伤保险协调机制，建设信息共享平台，加强对策研究，协调解决相关重大事项，提高工伤保险水平", .require⟩
theorem cases_01e6c2befb13_4 : Cases norm_01e6c2befb13_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府社会保险行政部门应当会同卫生健康、医疗保障、应急管理、财政等部门，根据当地工伤事故高发的行业、工种和岗位，统筹确定工伤预防的重点领域，建立工伤隐患排查机制和预警机制，依法开展工伤预防宣传、培训。 -/
def norm_01e6c2befb13_5 : Norm := ⟨"县级以上人民政府社会保险行政部门", "会同卫生健康、医疗保障、应急管理、财政等部门，根据当地工伤事故高发的行业、工种和岗位，统筹确定工伤预防的重点领域，建立工伤隐患排查机制和预警机制，依法开展工伤预防宣传、培训", .require⟩
theorem cases_01e6c2befb13_5 : Cases norm_01e6c2befb13_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　用人单位和职工应当遵守安全生产和职业病防治法律、法规，执行安全卫生规程和标准。 -/
def norm_01e6c2befb13_6 : Norm := ⟨"用人单位和职工", "遵守安全生产和职业病防治法律、法规，执行安全卫生规程和标准", .require⟩
theorem cases_01e6c2befb13_6 : Cases norm_01e6c2befb13_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　用人单位应当以全部职工工资总额为缴费基数，按时足额缴纳工伤保险费。 -/
def norm_01e6c2befb13_10 : Norm := ⟨"用人单位", "以全部职工工资总额为缴费基数，按时足额缴纳工伤保险费", .require⟩
theorem cases_01e6c2befb13_10 : Cases norm_01e6c2befb13_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　劳务派遣单位应当按照规定参加工伤保险，为被派遣劳动者缴纳工伤保险费。 -/
def norm_01e6c2befb13_30 : Norm := ⟨"劳务派遣单位", "按照规定参加工伤保险，为被派遣劳动者缴纳工伤保险费", .require⟩
theorem cases_01e6c2befb13_30 : Cases norm_01e6c2befb13_30 .aligned .opposed := obligation _ _

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
-/
/- 原文节选　第三条　县级以上人民政府应当加强本行政区域内广告监督管理工作的领导，建立健全整治违法广告联席会议制度，并将广告监督管理工作所需经费纳入财政预算。 -/
def norm_f88a3c505d39_3 : Norm := ⟨"县级以上人民政府", "加强本行政区域内广告监督管理工作的领导，建立健全整治违法广告联席会议制度，并将广告监督管理工作所需经费纳入财政预算", .require⟩
theorem cases_f88a3c505d39_3 : Cases norm_f88a3c505d39_3 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市场监督管理部门应当建立健全广告监测制度，自行或者通过购买服务等方式对本行政区域内广告开展随机监测。 -/
def norm_f88a3c505d39_25 : Norm := ⟨"市场监督管理部门", "建立健全广告监测制度，自行或者通过购买服务等方式对本行政区域内广告开展随机监测", .require⟩
theorem cases_f88a3c505d39_25 : Cases norm_f88a3c505d39_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市场监督管理部门和其他有关部门应当坚持监督管理与教育引导相结合，通过行业自律、信用评价、联合惩戒等措施，引导广告活动参与者依法从事广告活动，推动广告行业诚信建设。 -/
def norm_f88a3c505d39_29 : Norm := ⟨"市场监督管理部门和其他有关部门", "坚持监督管理与教育引导相结合，通过行业自律、信用评价、联合惩戒等措施，引导广告活动参与者依法从事广告活动，推动广告行业诚信建设", .require⟩
theorem cases_f88a3c505d39_29 : Cases norm_f88a3c505d39_29 .aligned .opposed := obligation _ _

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
-/
/- 原文节选　第五条　各级人民政府应当加强对广播电视事业的领导，把广播电视事业纳入本行政区域国民经济和社会发展规划，增加投入，加快广播电视工程和设施的建设。 -/
def norm_572cf33c114c_5 : Norm := ⟨"各级人民政府", "加强对广播电视事业的领导，把广播电视事业纳入本行政区域国民经济和社会发展规划，增加投入，加快广播电视工程和设施的建设", .require⟩
theorem cases_572cf33c114c_5 : Cases norm_572cf33c114c_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得干扰、侵占广播电视台（站）的频率、频道，影响公众的收听、收视。 -/
def norm_572cf33c114c_17 : Norm := ⟨"任何单位和个人", "干扰、侵占广播电视台（站）的频率、频道，影响公众的收听、收视", .forbid⟩
theorem cases_572cf33c114c_17 : Cases norm_572cf33c114c_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　广播电视主管部门应当建设专用的全省广播电视覆盖网。 -/
def norm_572cf33c114c_29 : Norm := ⟨"广播电视主管部门", "建设专用的全省广播电视覆盖网", .require⟩
theorem cases_572cf33c114c_29 : Cases norm_572cf33c114c_29 .aligned .opposed := obligation _ _

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
-/
/- 原文节选　第十三条　业主必须按合同约定和国家、省有关规定支付建设工程价款，办理竣工决算。 -/
def norm_f1f575bc8621_13 : Norm := ⟨"业主", "按合同约定和国家、省有关规定支付建设工程价款，办理竣工决算", .require⟩
theorem cases_f1f575bc8621_13 : Cases norm_f1f575bc8621_13 .aligned .opposed := obligation _ _

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
-/
/- 原文节选　第六条　工程勘察设计单位应当向建设行政主管部门申领工程勘察设计资质证书后，方可从事工程勘察设计业务。 -/
def norm_9a4dde59e5ff_6 : Norm := ⟨"工程勘察设计单位", "向建设行政主管部门申领工程勘察设计资质证书后，方可从事工程勘察设计业务", .require⟩
theorem cases_9a4dde59e5ff_6 : Cases norm_9a4dde59e5ff_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　工程勘察设计单位应当按核定的资质等级及规定的业务范围承接业务。 -/
def norm_9a4dde59e5ff_7 : Norm := ⟨"工程勘察设计单位", "按核定的资质等级及规定的业务范围承接业务", .require⟩
theorem cases_9a4dde59e5ff_7 : Cases norm_9a4dde59e5ff_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　工程勘察设计单位不得接受其他单位和个人的挂靠、许可其以本单位的名义从事工程勘察设计业务。 -/
def norm_9a4dde59e5ff_10 : Norm := ⟨"工程勘察设计单位", "接受其他单位和个人的挂靠、许可其以本单位的名义从事工程勘察设计业务", .forbid⟩
theorem cases_9a4dde59e5ff_10 : Cases norm_9a4dde59e5ff_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　业主和工程勘察设计单位应当签订工程勘察设计合同，明确双方的权利和义务。 -/
def norm_9a4dde59e5ff_16 : Norm := ⟨"业主和工程勘察设计单位", "签订工程勘察设计合同，明确双方的权利和义务", .require⟩
theorem cases_9a4dde59e5ff_16 : Cases norm_9a4dde59e5ff_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　工程勘察设计单位应当建立健全质量保证体系，建立责任制，严格执行各项规章制度。 -/
def norm_9a4dde59e5ff_18 : Norm := ⟨"工程勘察设计单位", "建立健全质量保证体系，建立责任制，严格执行各项规章制度", .require⟩
theorem cases_9a4dde59e5ff_18 : Cases norm_9a4dde59e5ff_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　工程勘察设计单位应当按规定的阶段要求编制勘察、设计文件。 -/
def norm_9a4dde59e5ff_19 : Norm := ⟨"工程勘察设计单位", "按规定的阶段要求编制勘察、设计文件", .require⟩
theorem cases_9a4dde59e5ff_19 : Cases norm_9a4dde59e5ff_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　工程勘察设计单位应当对提交给业主的工程勘察、设计文件负责。 -/
def norm_9a4dde59e5ff_26 : Norm := ⟨"工程勘察设计单位", "对提交给业主的工程勘察、设计文件负责", .require⟩
theorem cases_9a4dde59e5ff_26 : Cases norm_9a4dde59e5ff_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　工程勘察设计人员应当遵守职业道德，保守在执业中知悉的商业秘密。 -/
def norm_9a4dde59e5ff_28 : Norm := ⟨"工程勘察设计人员", "遵守职业道德，保守在执业中知悉的商业秘密", .require⟩
theorem cases_9a4dde59e5ff_28 : Cases norm_9a4dde59e5ff_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级建设行政主管部门应当加强对工程勘察设计单位的管理，对工程勘察设计单位接受其他单位和个人挂靠，转让、出租、出借本单位的资质证书、图签、印章，或者为其他单位和个人编制的工程勘察、设计文件代盖图签、印章的行为以及工程勘察设计人员在两个或者两个以上单位兼职从事业务等行为进行检查，依法处理。 -/
def norm_9a4dde59e5ff_31 : Norm := ⟨"各级建设行政主管部门", "加强对工程勘察设计单位的管理，对工程勘察设计单位接受其他单位和个人挂靠，转让、出租、出借本单位的资质证书、图签、印章，或者为其他单位和个人编制的工程勘察、设计文件代盖图签、印章的行为以及工程勘察设计人员在两个或者两个以上单位兼职从事业务等行为进行检查，依法处理", .require⟩
theorem cases_9a4dde59e5ff_31 : Cases norm_9a4dde59e5ff_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级建设行政主管部门应当会同有关部门加强对工程勘察设计市场的管理，制止不正当竞争，促进建立统一、开放、竞争、有序的工程勘察设计市场。 -/
def norm_9a4dde59e5ff_32 : Norm := ⟨"各级建设行政主管部门", "会同有关部门加强对工程勘察设计市场的管理，制止不正当竞争，促进建立统一、开放、竞争、有序的工程勘察设计市场", .require⟩
theorem cases_9a4dde59e5ff_32 : Cases norm_9a4dde59e5ff_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级建设行政主管部门应当建立健全工程勘察设计质量监督制度，对工程勘察、设计的质量进行监督、检查，并定期向社会公布检查结果。 -/
def norm_9a4dde59e5ff_33 : Norm := ⟨"各级建设行政主管部门", "建立健全工程勘察设计质量监督制度，对工程勘察、设计的质量进行监督、检查，并定期向社会公布检查结果", .require⟩
theorem cases_9a4dde59e5ff_33 : Cases norm_9a4dde59e5ff_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级建设行政主管部门应当建立健全工程勘察设计监督管理机构，配备具有相应技术水平和实践经验的监督管理人员，建立监督检查制度。 -/
def norm_9a4dde59e5ff_34 : Norm := ⟨"各级建设行政主管部门", "建立健全工程勘察设计监督管理机构，配备具有相应技术水平和实践经验的监督管理人员，建立监督检查制度", .require⟩
theorem cases_9a4dde59e5ff_34 : Cases norm_9a4dde59e5ff_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级建设行政主管部门应当采取措施，鼓励工程勘察设计单位创优创新，采用成熟的新技术、新工艺、新材料、新设备，保证工程勘察设计的先进性和可靠性。 -/
def norm_9a4dde59e5ff_35 : Norm := ⟨"各级建设行政主管部门", "采取措施，鼓励工程勘察设计单位创优创新，采用成熟的新技术、新工艺、新材料、新设备，保证工程勘察设计的先进性和可靠性", .require⟩
theorem cases_9a4dde59e5ff_35 : Cases norm_9a4dde59e5ff_35 .aligned .opposed := obligation _ _

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
-/
/- 已复核分支 · 原文节选　第三十九条　因依法履行职责、义务被投诉，或者发生电信网络诈骗案件但有证据证明其已经尽职尽责的，不予追究责任。 -/
/- 限条文所列单位及工作人员。因依法履职被投诉，或者发生电信网络诈骗案件且有证据证明已尽职尽责，均进入本款不予追责分支。未命中不推出应追责。各输入均为已查明事实，未命中不推出其他分支的结论。 -/
def diligenceException_45d0e196758b_39 (coveredPerson lawfulDutyComplaint fraudCase proofOfDiligence : Bool) : Bool :=
  coveredPerson && (lawfulDutyComplaint || (fraudCase && proofOfDiligence))
theorem diligenceException_45d0e196758b_39_iff (coveredPerson lawfulDutyComplaint fraudCase proofOfDiligence : Bool) :
    diligenceException_45d0e196758b_39 coveredPerson lawfulDutyComplaint fraudCase proofOfDiligence = true ↔
      coveredPerson = true ∧ (lawfulDutyComplaint = true ∨ (fraudCase = true ∧ proofOfDiligence = true)) := by
  simp [diligenceException_45d0e196758b_39]
example : diligenceException_45d0e196758b_39 true false true true = true := by decide
example : diligenceException_45d0e196758b_39 false false true true = false := by decide
example : diligenceException_45d0e196758b_39 true true false false = true := by decide
example : diligenceException_45d0e196758b_39 true false false false = false := by decide
example : diligenceException_45d0e196758b_39 true false false true = false := by decide
example : diligenceException_45d0e196758b_39 true false true false = false := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
-/
/- 已复核分支 · 原文节选　第三十八条　驻在农村的机关、团体、部队、国有及国有控股企业、事业单位及其人员不参加村民委员会组织，但应当通过多种形式参与农村社区建设。 -/
/- 只核对所列驻在农村的单位和人员未参与农村社区建设的情形，不参加村民委员会组织不能替代对参与社区建设事实的判断。各输入均为已查明事实，未命中不推出其他分支的结论。 -/
def communityParticipation_d911870738d1_38 (listedParty basedInVillage tookPart : Bool) : Bool :=
  listedParty && (basedInVillage && !tookPart)
theorem communityParticipation_d911870738d1_38_iff (listedParty basedInVillage tookPart : Bool) :
    communityParticipation_d911870738d1_38 listedParty basedInVillage tookPart = true ↔
      listedParty = true ∧ (basedInVillage = true ∧ tookPart = false) := by
  simp [communityParticipation_d911870738d1_38]
example : communityParticipation_d911870738d1_38 true true false = true := by decide
example : communityParticipation_d911870738d1_38 false true false = false := by decide
example : communityParticipation_d911870738d1_38 true false false = false := by decide
example : communityParticipation_d911870738d1_38 true true true = false := by decide

end LocalLaw.Duty

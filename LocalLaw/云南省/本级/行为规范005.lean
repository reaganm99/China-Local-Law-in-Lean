import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
-/
/- 原文节选　第六条　玉溪市人民政府应当按照划定的湖滨生态红线和湖泊生态黄线，确定生态保护核心区、生态保护缓冲区和绿色发展区。 -/
def norm_3987c82b6028_6 : Norm := ⟨"玉溪市人民政府", "按照划定的湖滨生态红线和湖泊生态黄线，确定生态保护核心区、生态保护缓冲区和绿色发展区", .require⟩
theorem cases_3987c82b6028_6 : Cases norm_3987c82b6028_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及有关部门应当加强杞麓湖保护宣传教育工作，普及相关法律法规、政策和科学知识，引导公民、法人和非法人组织践行生态文明理念，自觉履行杞麓湖保护义务，倡导绿色环保的生活方式和消费方式。 -/
def norm_3987c82b6028_8 : Norm := ⟨"各级人民政府及有关部门", "加强杞麓湖保护宣传教育工作，普及相关法律法规、政策和科学知识，引导公民、法人和非法人组织践行生态文明理念，自觉履行杞麓湖保护义务，倡导绿色环保的生活方式和消费方式", .require⟩
theorem cases_3987c82b6028_8 : Cases norm_3987c82b6028_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及其有关部门应当依法公开杞麓湖流域生态环境保护相关信息，完善公众参与程序，为公民、法人和非法人组织参与和监督杞麓湖保护提供便利。 -/
def norm_3987c82b6028_9 : Norm := ⟨"各级人民政府及其有关部门", "依法公开杞麓湖流域生态环境保护相关信息，完善公众参与程序，为公民、法人和非法人组织参与和监督杞麓湖保护提供便利", .require⟩
theorem cases_3987c82b6028_9 : Cases norm_3987c82b6028_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　通海县人民政府应当制定杞麓湖湖滨生态廊道管理规定，对生态廊道进行管理、保护。 -/
def norm_3987c82b6028_29 : Norm := ⟨"通海县人民政府", "制定杞麓湖湖滨生态廊道管理规定，对生态廊道进行管理、保护", .require⟩
theorem cases_3987c82b6028_29 : Cases norm_3987c82b6028_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　玉溪市人民政府生态环境主管部门应当会同水行政、湖泊管理等部门，建立健全杞麓湖及入湖河道、拦蓄带水质、水量动态监测预警体系和信息平台，统一监测标准和方法，统一布设监测站点和网络，统一发布监测预警信息，实现监测信息共享。 -/
def norm_3987c82b6028_31 : Norm := ⟨"玉溪市人民政府生态环境主管部门", "会同水行政、湖泊管理等部门，建立健全杞麓湖及入湖河道、拦蓄带水质、水量动态监测预警体系和信息平台，统一监测标准和方法，统一布设监测站点和网络，统一发布监测预警信息，实现监测信息共享", .require⟩
theorem cases_3987c82b6028_31 : Cases norm_3987c82b6028_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　通海县人民政府应当加强对杞麓湖藻类的监测、预测和预警，组织实施藻类水华防控处置。 -/
def norm_3987c82b6028_40 : Norm := ⟨"通海县人民政府", "加强对杞麓湖藻类的监测、预测和预警，组织实施藻类水华防控处置", .require⟩
theorem cases_3987c82b6028_40 : Cases norm_3987c82b6028_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府及其有关部门应当建立健全突发事件监测预警机制，完善应急预案，确保区域生态安全和水环境安全。 -/
def norm_3987c82b6028_41 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全突发事件监测预警机制，完善应急预案，确保区域生态安全和水环境安全", .require⟩
theorem cases_3987c82b6028_41 : Cases norm_3987c82b6028_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　通海县人民政府应当建立杞麓湖流域山水林田湖草沙一体化保护和系统治理协同推进工作机制，实行自然恢复为主、自然恢复和人工修复相结合的系统治理，推进杞麓湖流域绿化和生态修复，对湿地、荒山荒坡、历史遗留矿山、采石场等进行生态修复，提高森林覆盖率，减少水土流失，维护生态系统稳定。 -/
def norm_3987c82b6028_48 : Norm := ⟨"通海县人民政府", "建立杞麓湖流域山水林田湖草沙一体化保护和系统治理协同推进工作机制，实行自然恢复为主、自然恢复和人工修复相结合的系统治理，推进杞麓湖流域绿化和生态修复，对湿地、荒山荒坡、历史遗留矿山、采石场等进行生态修复，提高森林覆盖率，减少水土流失，维护生态系统稳定", .require⟩
theorem cases_3987c82b6028_48 : Cases norm_3987c82b6028_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　通海县人民政府应当加强杞麓湖流域内水库、坝塘生态系统修复，加强拦蓄带建设及管理，打通污水处理设施、农田灌溉设施、中水回用设施与拦蓄带协调联动通道，提升环湖拦蓄带生态功能。 -/
def norm_3987c82b6028_49 : Norm := ⟨"通海县人民政府", "加强杞麓湖流域内水库、坝塘生态系统修复，加强拦蓄带建设及管理，打通污水处理设施、农田灌溉设施、中水回用设施与拦蓄带协调联动通道，提升环湖拦蓄带生态功能", .require⟩
theorem cases_3987c82b6028_49 : Cases norm_3987c82b6028_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　各级人民政府应当加强对居民绿色消费的宣传教育，并采取有效措施，支持、引导居民绿色消费。 -/
def norm_3987c82b6028_54 : Norm := ⟨"各级人民政府", "加强对居民绿色消费的宣传教育，并采取有效措施，支持、引导居民绿色消费", .require⟩
theorem cases_3987c82b6028_54 : Cases norm_3987c82b6028_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府应当将杞麓湖保护工作纳入国民经济和社会发展规划，将保护和管理经费按照财政事权和支出责任划分原则列入本级财政预算，加大财政转移支付力度，建立长期稳定的保护投入和生态保护补偿等机制。 -/
def norm_3987c82b6028_55 : Norm := ⟨"县级以上人民政府", "将杞麓湖保护工作纳入国民经济和社会发展规划，将保护和管理经费按照财政事权和支出责任划分原则列入本级财政预算，加大财政转移支付力度，建立长期稳定的保护投入和生态保护补偿等机制", .require⟩
theorem cases_3987c82b6028_55 : Cases norm_3987c82b6028_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府应当科学制定生态保护补偿标准和范围，完善生态保护成效与资金分配挂钩的激励约束机制，逐步实行多元化生态保护补偿。 -/
def norm_3987c82b6028_56 : Norm := ⟨"县级以上人民政府", "科学制定生态保护补偿标准和范围，完善生态保护成效与资金分配挂钩的激励约束机制，逐步实行多元化生态保护补偿", .require⟩
theorem cases_3987c82b6028_56 : Cases norm_3987c82b6028_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府应当培养和引进科技人才，建设科研平台，组织开展杞麓湖保护的技术交流合作，推广应用先进技术、装备。 -/
def norm_3987c82b6028_58 : Norm := ⟨"县级以上人民政府", "培养和引进科技人才，建设科研平台，组织开展杞麓湖保护的技术交流合作，推广应用先进技术、装备", .require⟩
theorem cases_3987c82b6028_58 : Cases norm_3987c82b6028_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　玉溪市人民政府生态环境主管部门应当会同有关部门开展杞麓湖流域的污染源普查工作，建立健全重点污染源档案、信息数据库和环境统计平台。 -/
def norm_3987c82b6028_60 : Norm := ⟨"玉溪市人民政府生态环境主管部门", "会同有关部门开展杞麓湖流域的污染源普查工作，建立健全重点污染源档案、信息数据库和环境统计平台", .require⟩
theorem cases_3987c82b6028_60 : Cases norm_3987c82b6028_60 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　玉溪市人民政府应当根据本条例制定具体实施措施。 -/
def norm_3987c82b6028_73 : Norm := ⟨"玉溪市人民政府", "根据本条例制定具体实施措施", .require⟩
theorem cases_3987c82b6028_73 : Cases norm_3987c82b6028_73 .aligned .opposed := obligation _ _

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
-/
/- 原文节选　第五条　县级以上人民政府应当加强对林地保护、管理、开发和利用工作的领导，组织编制林地保护利用规划，实行林地用途管制制度。 -/
def norm_728fa0ad8392_5 : Norm := ⟨"县级以上人民政府", "加强对林地保护、管理、开发和利用工作的领导，组织编制林地保护利用规划，实行林地用途管制制度", .require⟩
theorem cases_728fa0ad8392_5 : Cases norm_728fa0ad8392_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当及时组织林业等有关部门对退耕还林建设项目进行检查验收。 -/
def norm_728fa0ad8392_11 : Norm := ⟨"县级以上人民政府", "及时组织林业等有关部门对退耕还林建设项目进行检查验收", .require⟩
theorem cases_728fa0ad8392_11 : Cases norm_728fa0ad8392_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府林业主管部门应当建立健全林地权属档案，配备必要的设施设备，确定专人管理。 -/
def norm_728fa0ad8392_16 : Norm := ⟨"县级以上人民政府林业主管部门", "建立健全林地权属档案，配备必要的设施设备，确定专人管理", .require⟩
theorem cases_728fa0ad8392_16 : Cases norm_728fa0ad8392_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府林业主管部门应当加强林地使用权流转的管理，提高服务意识和工作效率，建立健全林权流转服务体系，提供林权流转及林产品供求信息，鼓励交易双方在林权服务中心流转。 -/
def norm_728fa0ad8392_24 : Norm := ⟨"县级以上人民政府林业主管部门", "加强林地使用权流转的管理，提高服务意识和工作效率，建立健全林权流转服务体系，提供林权流转及林产品供求信息，鼓励交易双方在林权服务中心流转", .require⟩
theorem cases_728fa0ad8392_24 : Cases norm_728fa0ad8392_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府林业主管部门应当会同国土资源、发展改革等有关部门编制林地保护和利用规划，报本级人民政府批准后执行。 -/
def norm_728fa0ad8392_32 : Norm := ⟨"县级以上人民政府林业主管部门", "会同国土资源、发展改革等有关部门编制林地保护和利用规划，报本级人民政府批准后执行", .require⟩
theorem cases_728fa0ad8392_32 : Cases norm_728fa0ad8392_32 .aligned .opposed := obligation _ _

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
-/
/- 原文节选　第三条　县级以上人民政府应当安排专项资金用于林木种质资源调查和保护、品种选育、种子基地建设、良种繁育和推广、种子质量监督管理、种子加工储备等工作。 -/
def norm_b940776861cd_3 : Norm := ⟨"县级以上人民政府", "安排专项资金用于林木种质资源调查和保护、品种选育、种子基地建设、良种繁育和推广、种子质量监督管理、种子加工储备等工作", .require⟩
theorem cases_b940776861cd_3 : Cases norm_b940776861cd_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省人民政府应当建立林木种子储备制度。 -/
def norm_b940776861cd_5 : Norm := ⟨"省人民政府", "建立林木种子储备制度", .require⟩
theorem cases_b940776861cd_5 : Cases norm_b940776861cd_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府林业主管部门应当加强林木种质资源的保护和管理，定期确定并公布本省重点保护和可供利用的林木种质资源名录。 -/
def norm_b940776861cd_6 : Norm := ⟨"省人民政府林业主管部门", "加强林木种质资源的保护和管理，定期确定并公布本省重点保护和可供利用的林木种质资源名录", .require⟩
theorem cases_b940776861cd_6 : Cases norm_b940776861cd_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生产经营林木种子的单位和个人应当依法取得林木种子生产经营许可证。 -/
def norm_b940776861cd_17 : Norm := ⟨"生产经营林木种子的单位和个人", "依法取得林木种子生产经营许可证", .require⟩
theorem cases_b940776861cd_17 : Cases norm_b940776861cd_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级人民政府林业主管部门应当确定并适时公布当地主要林木种子的采种区和采种期。 -/
def norm_b940776861cd_25 : Norm := ⟨"县级人民政府林业主管部门", "确定并适时公布当地主要林木种子的采种区和采种期", .require⟩
theorem cases_b940776861cd_25 : Cases norm_b940776861cd_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府林业主管部门应当建立林木种子质量监督检查制度，对林木种子质量进行监督检查，并通报检查结果。 -/
def norm_b940776861cd_27 : Norm := ⟨"县级以上人民政府林业主管部门", "建立林木种子质量监督检查制度，对林木种子质量进行监督检查，并通报检查结果", .require⟩
theorem cases_b940776861cd_27 : Cases norm_b940776861cd_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　林木种子生产经营者应当建立种子质量的内部检验制度，配备必要的检验设备和人员，对林木种子进行质量检验。 -/
def norm_b940776861cd_28 : Norm := ⟨"林木种子生产经营者", "建立种子质量的内部检验制度，配备必要的检验设备和人员，对林木种子进行质量检验", .require⟩
theorem cases_b940776861cd_28 : Cases norm_b940776861cd_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府林业主管部门应当根据全省林业发展规划，定期公布推广的林木种子名录。 -/
def norm_b940776861cd_30 : Norm := ⟨"省人民政府林业主管部门", "根据全省林业发展规划，定期公布推广的林木种子名录", .require⟩
theorem cases_b940776861cd_30 : Cases norm_b940776861cd_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当组织林业和有关部门，加强对林木种子市场的监督管理和服务，依法查处林木种子生产、经营的违法行为，维护林木种子市场秩序。 -/
def norm_b940776861cd_32 : Norm := ⟨"县级以上人民政府", "组织林业和有关部门，加强对林木种子市场的监督管理和服务，依法查处林木种子生产、经营的违法行为，维护林木种子市场秩序", .require⟩
theorem cases_b940776861cd_32 : Cases norm_b940776861cd_32 .aligned .opposed := obligation _ _

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
-/
/- 原文节选　第十五条　县级以上档案主管部门应当加强档案工作人才培养，建设高素质档案工作人才队伍。 -/
def norm_771023c484ae_15 : Norm := ⟨"县级以上档案主管部门", "加强档案工作人才培养，建设高素质档案工作人才队伍", .require⟩
theorem cases_771023c484ae_15 : Cases norm_771023c484ae_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上档案主管部门应当组织开展蕴含党的初心使命的红色档案的调查、统计工作，加强对红色档案的保护和利用。 -/
def norm_771023c484ae_22 : Norm := ⟨"县级以上档案主管部门", "组织开展蕴含党的初心使命的红色档案的调查、统计工作，加强对红色档案的保护和利用", .require⟩
theorem cases_771023c484ae_22 : Cases norm_771023c484ae_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上档案主管部门应当会同有关部门建立重大活动和突发事件档案管理机制，完善档案收集、移交、保护、利用制度，做好监督指导，确保档案齐全完整。 -/
def norm_771023c484ae_23 : Norm := ⟨"县级以上档案主管部门", "会同有关部门建立重大活动和突发事件档案管理机制，完善档案收集、移交、保护、利用制度，做好监督指导，确保档案齐全完整", .require⟩
theorem cases_771023c484ae_23 : Cases norm_771023c484ae_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　档案保管单位应当配备环境控制设施设备，采用数字化、修复、仿真、缩微等方式，加强对重点档案的抢救和保护。 -/
def norm_771023c484ae_30 : Norm := ⟨"档案保管单位", "配备环境控制设施设备，采用数字化、修复、仿真、缩微等方式，加强对重点档案的抢救和保护", .require⟩
theorem cases_771023c484ae_30 : Cases norm_771023c484ae_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　档案馆和其他档案保管单位应当加强档案资源开发利用，根据经济社会发展和工作需要，通过提供资政信息、举办展览、编辑出版史料汇编和档案图书、拍摄制作音像制品等形式开展档案编辑研究、文化创意产品开发和档案文化宣传推广等工作。 -/
def norm_771023c484ae_39 : Norm := ⟨"档案馆和其他档案保管单位", "加强档案资源开发利用，根据经济社会发展和工作需要，通过提供资政信息、举办展览、编辑出版史料汇编和档案图书、拍摄制作音像制品等形式开展档案编辑研究、文化创意产品开发和档案文化宣传推广等工作", .require⟩
theorem cases_771023c484ae_39 : Cases norm_771023c484ae_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当将档案信息化建设纳入本行政区域信息化发展规划。 -/
def norm_771023c484ae_42 : Norm := ⟨"县级以上人民政府", "将档案信息化建设纳入本行政区域信息化发展规划", .require⟩
theorem cases_771023c484ae_42 : Cases norm_771023c484ae_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当加强政务服务电子档案管理，推动档案数字资源在民生服务、政务服务、社会治理等领域的应用。 -/
def norm_771023c484ae_49 : Norm := ⟨"县级以上人民政府", "加强政务服务电子档案管理，推动档案数字资源在民生服务、政务服务、社会治理等领域的应用", .require⟩
theorem cases_771023c484ae_49 : Cases norm_771023c484ae_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　省档案主管部门应当建立和推行档案数字资源共享利用制度，统筹建设全省档案数字资源共享服务平台，按照国家档案主管部门制定的数据共享标准推进全省档案数字资源跨区域、跨层级、跨部门共享利用工作。 -/
def norm_771023c484ae_51 : Norm := ⟨"省档案主管部门", "建立和推行档案数字资源共享利用制度，统筹建设全省档案数字资源共享服务平台，按照国家档案主管部门制定的数据共享标准推进全省档案数字资源跨区域、跨层级、跨部门共享利用工作", .require⟩
theorem cases_771023c484ae_51 : Cases norm_771023c484ae_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上档案主管部门应当加强档案行政执法队伍建设。 -/
def norm_771023c484ae_55 : Norm := ⟨"县级以上档案主管部门", "加强档案行政执法队伍建设", .require⟩
theorem cases_771023c484ae_55 : Cases norm_771023c484ae_55 .aligned .opposed := obligation _ _

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
-/
/- 原文节选　第三条　各级人民政府应当将林业发展规划纳入国民经济和社会发展计划，逐年增加对林业的投入，确保林业发展规划的实施。 -/
def norm_92400f06f3dc_3 : Norm := ⟨"各级人民政府", "将林业发展规划纳入国民经济和社会发展计划，逐年增加对林业的投入，确保林业发展规划的实施", .require⟩
theorem cases_92400f06f3dc_3 : Cases norm_92400f06f3dc_3 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上林业行政主管部门应当在保护生物多样性的前提下，科学指导单位和个人合理确定和调整林种、树种结构，发展竹林、速生丰产林、混交林、珍贵用材林和特色经济林，改造低效林。 -/
def norm_92400f06f3dc_14 : Norm := ⟨"县级以上林业行政主管部门", "在保护生物多样性的前提下，科学指导单位和个人合理确定和调整林种、树种结构，发展竹林、速生丰产林、混交林、珍贵用材林和特色经济林，改造低效林", .require⟩
theorem cases_92400f06f3dc_14 : Cases norm_92400f06f3dc_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上林业行政主管部门应当加强林木种苗质量的监督管理，建立优良种苗生产基地，提供优质种苗，保证植树造林所用种苗的质量。 -/
def norm_92400f06f3dc_16 : Norm := ⟨"县级以上林业行政主管部门", "加强林木种苗质量的监督管理，建立优良种苗生产基地，提供优质种苗，保证植树造林所用种苗的质量", .require⟩
theorem cases_92400f06f3dc_16 : Cases norm_92400f06f3dc_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当加强森林生态环境保护、森林防火和森林病虫害防治工作，完善森林保护责任制。 -/
def norm_92400f06f3dc_17 : Norm := ⟨"各级人民政府", "加强森林生态环境保护、森林防火和森林病虫害防治工作，完善森林保护责任制", .require⟩
theorem cases_92400f06f3dc_17 : Cases norm_92400f06f3dc_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当制定减少生产生活用材消耗计划，推广节柴改灶，加强沼气、太阳能、风能、水电等农村能源建设、推广和服务工作。 -/
def norm_92400f06f3dc_19 : Norm := ⟨"各级人民政府", "制定减少生产生活用材消耗计划，推广节柴改灶，加强沼气、太阳能、风能、水电等农村能源建设、推广和服务工作", .require⟩
theorem cases_92400f06f3dc_19 : Cases norm_92400f06f3dc_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当在典型的森林生态地区、珍稀动物和珍贵植物栖息生长集中的地区、生态脆弱的地区以及其他具有特殊保护价值的地区，建立自然保护区、保护小区或者保护点，设立管理机构，加强生物多样性保护。 -/
def norm_92400f06f3dc_20 : Norm := ⟨"县级以上人民政府", "在典型的森林生态地区、珍稀动物和珍贵植物栖息生长集中的地区、生态脆弱的地区以及其他具有特殊保护价值的地区，建立自然保护区、保护小区或者保护点，设立管理机构，加强生物多样性保护", .require⟩
theorem cases_92400f06f3dc_20 : Cases norm_92400f06f3dc_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　采伐林木的单位和个人必须按照采伐许可证规定的面积、株数、树种、期限进行采伐并及时更新造林。 -/
def norm_92400f06f3dc_27 : Norm := ⟨"采伐林木的单位和个人", "按照采伐许可证规定的面积、株数、树种、期限进行采伐并及时更新造林", .require⟩
theorem cases_92400f06f3dc_27 : Cases norm_92400f06f3dc_27 .aligned .opposed := obligation _ _

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
-/
/- 原文节选　第四条　各级人民政府应当加强对森林防火工作的领导，建立健全政府负总责的森林防火工作目标管理责任制，实行行政首长负责制。 -/
def norm_329dec0875f5_4 : Norm := ⟨"各级人民政府", "加强对森林防火工作的领导，建立健全政府负总责的森林防火工作目标管理责任制，实行行政首长负责制", .require⟩
theorem cases_329dec0875f5_4 : Cases norm_329dec0875f5_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当设立由本级人民政府分管负责人担任指挥长，政府有关部门、当地驻军、武装警察部队、森林航空消防机构等组成的森林防火指挥机构，负责组织、协调、指导本行政区域内的森林防火工作。 -/
def norm_329dec0875f5_5 : Norm := ⟨"县级以上人民政府", "设立由本级人民政府分管负责人担任指挥长，政府有关部门、当地驻军、武装警察部队、森林航空消防机构等组成的森林防火指挥机构，负责组织、协调、指导本行政区域内的森林防火工作", .require⟩
theorem cases_329dec0875f5_5 : Cases norm_329dec0875f5_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当将森林防火工作纳入国民经济和社会发展规划，将森林防火经费纳入本级财政预算，加强预防、扑救和基础保障等工作。 -/
def norm_329dec0875f5_6 : Norm := ⟨"县级以上人民政府", "将森林防火工作纳入国民经济和社会发展规划，将森林防火经费纳入本级财政预算，加强预防、扑救和基础保障等工作", .require⟩
theorem cases_329dec0875f5_6 : Cases norm_329dec0875f5_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　相邻行政区域的人民政府应当确定森林防火联防区域，建立联防组织和联防制度，共同做好联防区内的森林防火工作。 -/
def norm_329dec0875f5_9 : Norm := ⟨"相邻行政区域的人民政府", "确定森林防火联防区域，建立联防组织和联防制度，共同做好联防区内的森林防火工作", .require⟩
theorem cases_329dec0875f5_9 : Cases norm_329dec0875f5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　边境地区各级人民政府应当积极防御境外山火入境，保护人民生命财产和国土生态安全。 -/
def norm_329dec0875f5_10 : Norm := ⟨"边境地区各级人民政府", "积极防御境外山火入境，保护人民生命财产和国土生态安全", .require⟩
theorem cases_329dec0875f5_10 : Cases norm_329dec0875f5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当建立和完善森林火险预警监测及信息发布系统，加强森林火险气象自动监测站建设，提高森林火险天气预报、警报的准确率和时效性。 -/
def norm_329dec0875f5_14 : Norm := ⟨"县级以上人民政府", "建立和完善森林火险预警监测及信息发布系统，加强森林火险气象自动监测站建设，提高森林火险天气预报、警报的准确率和时效性", .require⟩
theorem cases_329dec0875f5_14 : Cases norm_329dec0875f5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府和森林防火指挥机构应当按照森林火险天气预警预报，做好森林火灾的预防和应急处置的各项准备工作。 -/
def norm_329dec0875f5_15 : Norm := ⟨"各级人民政府和森林防火指挥机构", "按照森林火险天气预警预报，做好森林火灾的预防和应急处置的各项准备工作", .require⟩
theorem cases_329dec0875f5_15 : Cases norm_329dec0875f5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府和森林防火指挥机构以及林业行政主管部门应当组织开展经常性的森林防火宣传工作，普及森林防火法律、法规和森林防火安全知识，提高全民的森林防火意识和素质，增强自防自救能力。 -/
def norm_329dec0875f5_16 : Norm := ⟨"各级人民政府和森林防火指挥机构以及林业行政主管部门", "组织开展经常性的森林防火宣传工作，普及森林防火法律、法规和森林防火安全知识，提高全民的森林防火意识和素质，增强自防自救能力", .require⟩
theorem cases_329dec0875f5_16 : Cases norm_329dec0875f5_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当建立森林防火物资储备制度，储备必要的防火扑火物资，保证应对突发森林火灾的需要。 -/
def norm_329dec0875f5_31 : Norm := ⟨"各级人民政府", "建立森林防火物资储备制度，储备必要的防火扑火物资，保证应对突发森林火灾的需要", .require⟩
theorem cases_329dec0875f5_31 : Cases norm_329dec0875f5_31 .aligned .opposed := obligation _ _

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
-/
/- 原文节选　第四条　各级人民政府应当加强对殡葬工作的领导，建立殡葬管理目标责任制，将殡仪馆、火化场、公墓、骨灰堂（塔）及树葬等殡葬设施和场所的建设纳入城乡建设总体规划，逐步增加对殡葬事业的财政投入。 -/
def norm_4491ad461c80_4 : Norm := ⟨"各级人民政府", "加强对殡葬工作的领导，建立殡葬管理目标责任制，将殡仪馆、火化场、公墓、骨灰堂（塔）及树葬等殡葬设施和场所的建设纳入城乡建设总体规划，逐步增加对殡葬事业的财政投入", .require⟩
theorem cases_4491ad461c80_4 : Cases norm_4491ad461c80_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及其民政部门应当加强殡葬工作队伍建设，加强对殡葬服务机构的管理与监督，提高殡葬服务质量。 -/
def norm_4491ad461c80_7 : Norm := ⟨"各级人民政府及其民政部门", "加强殡葬工作队伍建设，加强对殡葬服务机构的管理与监督，提高殡葬服务质量", .require⟩
theorem cases_4491ad461c80_7 : Cases norm_4491ad461c80_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级人民政府应当在辖区内的荒山、荒坡、非耕地或者不宜耕种的瘠地上规划公墓以及树葬用地。 -/
def norm_4491ad461c80_19 : Norm := ⟨"县级人民政府", "在辖区内的荒山、荒坡、非耕地或者不宜耕种的瘠地上规划公墓以及树葬用地", .require⟩
theorem cases_4491ad461c80_19 : Cases norm_4491ad461c80_19 .aligned .opposed := obligation _ _

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
-/
/- 原文节选　第三条　各级人民政府应当加强对母婴保健工作的领导，将其纳入本地区国民经济和社会发展计划，并逐步增加对母婴保健事业的投入，保障母婴保健工作的顺利开展。 -/
def norm_edad8907ec2f_3 : Norm := ⟨"各级人民政府", "加强对母婴保健工作的领导，将其纳入本地区国民经济和社会发展计划，并逐步增加对母婴保健事业的投入，保障母婴保健工作的顺利开展", .require⟩
theorem cases_edad8907ec2f_3 : Cases norm_edad8907ec2f_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府和卫生健康行政主管部门对在母婴保健工作中做出显著成绩的单位和个人应当给予表彰、奖励。 -/
def norm_edad8907ec2f_5 : Norm := ⟨"各级人民政府和卫生健康行政主管部门对在母婴保健工作中做出显著成绩的单位和个人", "给予表彰、奖励", .require⟩
theorem cases_edad8907ec2f_5 : Cases norm_edad8907ec2f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上妇幼保健机构应当在边远山区、民族地区开展巡回婚前保健服务，指导、帮助经批准的乡（镇）医疗机构做好婚前保健工作。 -/
def norm_edad8907ec2f_10 : Norm := ⟨"县级以上妇幼保健机构", "在边远山区、民族地区开展巡回婚前保健服务，指导、帮助经批准的乡（镇）医疗机构做好婚前保健工作", .require⟩
theorem cases_edad8907ec2f_10 : Cases norm_edad8907ec2f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级各类医疗保健机构必须按照职责，负责对育龄妇女和孕产妇提供医疗保健服务。 -/
def norm_edad8907ec2f_11 : Norm := ⟨"各级各类医疗保健机构", "按照职责，负责对育龄妇女和孕产妇提供医疗保健服务", .require⟩
theorem cases_edad8907ec2f_11 : Cases norm_edad8907ec2f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位不得辞退处在妊娠期、哺乳期的女职工，并按国家有关法律法规的规定，给予特殊保护。 -/
def norm_edad8907ec2f_15 : Norm := ⟨"任何单位", "辞退处在妊娠期、哺乳期的女职工，并按国家有关法律法规的规定，给予特殊保护", .forbid⟩
theorem cases_edad8907ec2f_15 : Cases norm_edad8907ec2f_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　医疗保健机构应当宣传母乳喂养及科学育儿知识，为婴幼儿生长发育提供医疗保健服务。 -/
def norm_edad8907ec2f_18 : Norm := ⟨"医疗保健机构", "宣传母乳喂养及科学育儿知识，为婴幼儿生长发育提供医疗保健服务", .require⟩
theorem cases_edad8907ec2f_18 : Cases norm_edad8907ec2f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　医疗保健机构应当为婴幼儿定期进行体格检查和预防接种，并逐步开展婴幼儿疾病筛查，对常见病进行防治和分类指导。 -/
def norm_edad8907ec2f_20 : Norm := ⟨"医疗保健机构", "为婴幼儿定期进行体格检查和预防接种，并逐步开展婴幼儿疾病筛查，对常见病进行防治和分类指导", .require⟩
theorem cases_edad8907ec2f_20 : Cases norm_edad8907ec2f_20 .aligned .opposed := obligation _ _

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
-/
/- 原文节选　第四条　县级以上人民政府应当制定民办教育发展规划，并纳入国民经济和社会发展总体规划。 -/
def norm_3235798723b2_4 : Norm := ⟨"县级以上人民政府", "制定民办教育发展规划，并纳入国民经济和社会发展总体规划", .require⟩
theorem cases_3235798723b2_4 : Cases norm_3235798723b2_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当加大公共财政对民办教育的投入力度，并随着民办教育事业的发展，逐步增长。 -/
def norm_3235798723b2_13 : Norm := ⟨"县级以上人民政府", "加大公共财政对民办教育的投入力度，并随着民办教育事业的发展，逐步增长", .require⟩
theorem cases_3235798723b2_13 : Cases norm_3235798723b2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当建立义务教育阶段政府购买服务的机制。 -/
def norm_3235798723b2_19 : Norm := ⟨"县级以上人民政府", "建立义务教育阶段政府购买服务的机制", .require⟩
theorem cases_3235798723b2_19 : Cases norm_3235798723b2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　民办学校应当依法保障教职工的工资、福利等待遇，按时足额支付教职工工资，依法为本校教职工办理社会保险、缴纳住房公积金。 -/
def norm_3235798723b2_22 : Norm := ⟨"民办学校", "依法保障教职工的工资、福利等待遇，按时足额支付教职工工资，依法为本校教职工办理社会保险、缴纳住房公积金", .require⟩
theorem cases_3235798723b2_22 : Cases norm_3235798723b2_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　民办学校应当依法建立健全财务会计制度。 -/
def norm_3235798723b2_27 : Norm := ⟨"民办学校", "依法建立健全财务会计制度", .require⟩
theorem cases_3235798723b2_27 : Cases norm_3235798723b2_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　民办学校应当按照学校章程、办学许可证核定的内容以及招生简章和广告的承诺，组织开展教育教学活动。 -/
def norm_3235798723b2_29 : Norm := ⟨"民办学校", "按照学校章程、办学许可证核定的内容以及招生简章和广告的承诺，组织开展教育教学活动", .require⟩
theorem cases_3235798723b2_29 : Cases norm_3235798723b2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　民办学校应当根据办学成本，合理确定收取费用的项目和标准。 -/
def norm_3235798723b2_30 : Norm := ⟨"民办学校", "根据办学成本，合理确定收取费用的项目和标准", .require⟩
theorem cases_3235798723b2_30 : Cases norm_3235798723b2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　民办学校应当按照不低于年度净收益25％的比例提取发展基金，用于学校的建设、维护和添置、更新教学设施设备。 -/
def norm_3235798723b2_31 : Norm := ⟨"民办学校", "按照不低于年度净收益25％的比例提取发展基金，用于学校的建设、维护和添置、更新教学设施设备", .require⟩
theorem cases_3235798723b2_31 : Cases norm_3235798723b2_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　审批机关应当对民办学校依法管理和监督，实行综合年检制度，并向社会公开。 -/
def norm_3235798723b2_33 : Norm := ⟨"审批机关", "对民办学校依法管理和监督，实行综合年检制度，并向社会公开", .require⟩
theorem cases_3235798723b2_33 : Cases norm_3235798723b2_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当对民办学校定期开展教育督导，并向社会发布督导公报。 -/
def norm_3235798723b2_34 : Norm := ⟨"县级以上人民政府", "对民办学校定期开展教育督导，并向社会发布督导公报", .require⟩
theorem cases_3235798723b2_34 : Cases norm_3235798723b2_34 .aligned .opposed := obligation _ _

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
-/
/- 原文节选　第六条　省人民政府应当建立和完善统筹推进示范区建设的体制机制。 -/
def norm_2591f34581ed_6 : Norm := ⟨"省人民政府", "建立和完善统筹推进示范区建设的体制机制", .require⟩
theorem cases_2591f34581ed_6 : Cases norm_2591f34581ed_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府应当制定示范区建设规划，并组织实施。 -/
def norm_2591f34581ed_8 : Norm := ⟨"省人民政府", "制定示范区建设规划，并组织实施", .require⟩
theorem cases_2591f34581ed_8 : Cases norm_2591f34581ed_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当制定示范区建设的测评指标，建立考评体系。 -/
def norm_2591f34581ed_10 : Norm := ⟨"省人民政府", "制定示范区建设的测评指标，建立考评体系", .require⟩
theorem cases_2591f34581ed_10 : Cases norm_2591f34581ed_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府和有关部门应当加大推广国家通用语言文字力度，提倡和鼓励各民族公民相互学习语言文字。 -/
def norm_2591f34581ed_16 : Norm := ⟨"各级人民政府和有关部门", "加大推广国家通用语言文字力度，提倡和鼓励各民族公民相互学习语言文字", .require⟩
theorem cases_2591f34581ed_16 : Cases norm_2591f34581ed_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级国家机关应当加强干部和人才队伍建设，把少数民族干部和人才培养纳入人才发展规划，完善培养、选拔、使用和交流机制。 -/
def norm_2591f34581ed_21 : Norm := ⟨"各级国家机关", "加强干部和人才队伍建设，把少数民族干部和人才培养纳入人才发展规划，完善培养、选拔、使用和交流机制", .require⟩
theorem cases_2591f34581ed_21 : Cases norm_2591f34581ed_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府应当主动争取国家部委的支持和帮助，建立示范区建设省部联席会议制度。 -/
def norm_2591f34581ed_26 : Norm := ⟨"省人民政府", "主动争取国家部委的支持和帮助，建立示范区建设省部联席会议制度", .require⟩
theorem cases_2591f34581ed_26 : Cases norm_2591f34581ed_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当保障示范区建设经费，纳入本级财政预算。 -/
def norm_2591f34581ed_28 : Norm := ⟨"县级以上人民政府", "保障示范区建设经费，纳入本级财政预算", .require⟩
theorem cases_2591f34581ed_28 : Cases norm_2591f34581ed_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省级有关部门应当优先安排民族地区基础设施、产业发展、民生保障、公共服务、文化建设、生态环境保护等项目。 -/
def norm_2591f34581ed_29 : Norm := ⟨"省级有关部门", "优先安排民族地区基础设施、产业发展、民生保障、公共服务、文化建设、生态环境保护等项目", .require⟩
theorem cases_2591f34581ed_29 : Cases norm_2591f34581ed_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当推动民族团结进步创建活动进机关、企业、社区、乡镇、学校、宗教活动场所等，组织开展民族团结进步示范州（市）、示范县（市、区）和示范乡（镇）、示范村（社区）、示范单位等创建活动。 -/
def norm_2591f34581ed_31 : Norm := ⟨"各级人民政府", "推动民族团结进步创建活动进机关、企业、社区、乡镇、学校、宗教活动场所等，组织开展民族团结进步示范州（市）、示范县（市、区）和示范乡（镇）、示范村（社区）、示范单位等创建活动", .require⟩
theorem cases_2591f34581ed_31 : Cases norm_2591f34581ed_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　上级人民政府及其有关部门应当对自治州、自治县成立逢10周年的庆祝活动给予支持。 -/
def norm_2591f34581ed_33 : Norm := ⟨"上级人民政府及其有关部门", "对自治州、自治县成立逢10周年的庆祝活动给予支持", .require⟩
theorem cases_2591f34581ed_33 : Cases norm_2591f34581ed_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　学校应当将民族基本知识纳入教学内容，对师生进行中华民族共同体意识和民族团结的宣传教育。 -/
def norm_2591f34581ed_34 : Norm := ⟨"学校", "将民族基本知识纳入教学内容，对师生进行中华民族共同体意识和民族团结的宣传教育", .require⟩
theorem cases_2591f34581ed_34 : Cases norm_2591f34581ed_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当建立健全领导干部联系少数民族代表人士工作机制，做好少数民族代表人士团结、教育、服务、引导工作，发挥其在示范区建设中的积极作用。 -/
def norm_2591f34581ed_36 : Norm := ⟨"县级以上人民政府", "建立健全领导干部联系少数民族代表人士工作机制，做好少数民族代表人士团结、教育、服务、引导工作，发挥其在示范区建设中的积极作用", .require⟩
theorem cases_2591f34581ed_36 : Cases norm_2591f34581ed_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当全面贯彻宗教工作方针，维护宗教和睦与社会和谐，支持宗教界对教义教规作出符合时代进步要求的阐释，开展和谐寺观教堂创建活动，发挥宗教界人士和信教公民在示范区建设中的积极作用。 -/
def norm_2591f34581ed_37 : Norm := ⟨"各级人民政府", "全面贯彻宗教工作方针，维护宗教和睦与社会和谐，支持宗教界对教义教规作出符合时代进步要求的阐释，开展和谐寺观教堂创建活动，发挥宗教界人士和信教公民在示范区建设中的积极作用", .require⟩
theorem cases_2591f34581ed_37 : Cases norm_2591f34581ed_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　省人民政府应当根据本条例制定实施细则。 -/
def norm_2591f34581ed_47 : Norm := ⟨"省人民政府", "根据本条例制定实施细则", .require⟩
theorem cases_2591f34581ed_47 : Cases norm_2591f34581ed_47 .aligned .opposed := obligation _ _

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
-/
/- 原文节选　第三条　省人民政府应当加强对机场保护工作的领导和监督，建立联席会议制度，协调解决机场的建设、管理和保护中的重大问题，并对保护经费予以保障。 -/
def norm_bbc689f75d0d_3 : Norm := ⟨"省人民政府", "加强对机场保护工作的领导和监督，建立联席会议制度，协调解决机场的建设、管理和保护中的重大问题，并对保护经费予以保障", .require⟩
theorem cases_bbc689f75d0d_3 : Cases norm_bbc689f75d0d_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　有关机场管理部门应当会同民航云南安全监管机构、机场管理机构编制机场保护规划，经省机场管理部门审查后，报上一级人民政府批准实施。 -/
def norm_bbc689f75d0d_9 : Norm := ⟨"有关机场管理部门", "会同民航云南安全监管机构、机场管理机构编制机场保护规划，经省机场管理部门审查后，报上一级人民政府批准实施", .require⟩
theorem cases_bbc689f75d0d_9 : Cases norm_bbc689f75d0d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　有关人民政府应当将机场保护规划纳入城乡总体规划。 -/
def norm_bbc689f75d0d_10 : Norm := ⟨"有关人民政府", "将机场保护规划纳入城乡总体规划", .require⟩
theorem cases_bbc689f75d0d_10 : Cases norm_bbc689f75d0d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　有关人民政府应当会同省机场管理部门、民航云南安全监管机构、民航云南空管机构和机场管理机构，按照国家有关规定划定机场净空保护区域，确定该区域内的建筑物、构筑物和树木限制高度，并向社会公布。 -/
def norm_bbc689f75d0d_12 : Norm := ⟨"有关人民政府", "会同省机场管理部门、民航云南安全监管机构、民航云南空管机构和机场管理机构，按照国家有关规定划定机场净空保护区域，确定该区域内的建筑物、构筑物和树木限制高度，并向社会公布", .require⟩
theorem cases_bbc689f75d0d_12 : Cases norm_bbc689f75d0d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　机场管理机构应当对净空保护区域内、外存在的可能影响飞行安全的建筑物、构筑物依法组织航行评估。 -/
def norm_bbc689f75d0d_14 : Norm := ⟨"机场管理机构", "对净空保护区域内、外存在的可能影响飞行安全的建筑物、构筑物依法组织航行评估", .require⟩
theorem cases_bbc689f75d0d_14 : Cases norm_bbc689f75d0d_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　机场所在地的州（市）无线电管理机构应当组织有关单位编制机场无线电电磁环境保护规划，经省无线电管理机构审查后，由有关人民政府批准实施。 -/
def norm_bbc689f75d0d_21 : Norm := ⟨"机场所在地的州（市）无线电管理机构", "组织有关单位编制机场无线电电磁环境保护规划，经省无线电管理机构审查后，由有关人民政府批准实施", .require⟩
theorem cases_bbc689f75d0d_21 : Cases norm_bbc689f75d0d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　机场所在地的州（市）无线电管理机构应当会同机场管理机构、民航云南安全监管机构、民航云南空管机构等单位，按照有关规定和标准划定并公布机场电磁环境保护区域，设置保护标志。 -/
def norm_bbc689f75d0d_22 : Norm := ⟨"机场所在地的州（市）无线电管理机构", "会同机场管理机构、民航云南安全监管机构、民航云南空管机构等单位，按照有关规定和标准划定并公布机场电磁环境保护区域，设置保护标志", .require⟩
theorem cases_bbc689f75d0d_22 : Cases norm_bbc689f75d0d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　机场管理机构应当根据运营安全需要和国家有关规定，划定机场控制区和机场公共区，并设置标志、标识，配备相应的服务设施。 -/
def norm_bbc689f75d0d_27 : Norm := ⟨"机场管理机构", "根据运营安全需要和国家有关规定，划定机场控制区和机场公共区，并设置标志、标识，配备相应的服务设施", .require⟩
theorem cases_bbc689f75d0d_27 : Cases norm_bbc689f75d0d_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　有关人民政府应当依法制定机场突发事件应急救援预案，组织机场管理机构和有关部门开展应急救援演练、人员培训，并对应急救援工作给予人力、物力、财力支持和技术支援。 -/
def norm_bbc689f75d0d_36 : Norm := ⟨"有关人民政府", "依法制定机场突发事件应急救援预案，组织机场管理机构和有关部门开展应急救援演练、人员培训，并对应急救援工作给予人力、物力、财力支持和技术支援", .require⟩
theorem cases_bbc689f75d0d_36 : Cases norm_bbc689f75d0d_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　航空运输企业以及其他机场驻场单位应当按照各自的职责，共同保障机场的安全运营并承担相应的责任。 -/
def norm_bbc689f75d0d_39 : Norm := ⟨"航空运输企业以及其他机场驻场单位", "按照各自的职责，共同保障机场的安全运营并承担相应的责任", .require⟩
theorem cases_bbc689f75d0d_39 : Cases norm_bbc689f75d0d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省机场管理部门应当会同建设规划、国土资源、机场管理机构等部门和单位，依据有关规定划定机场控制用地保护范围，报省人民政府批准后公布。 -/
def norm_bbc689f75d0d_41 : Norm := ⟨"省机场管理部门", "会同建设规划、国土资源、机场管理机构等部门和单位，依据有关规定划定机场控制用地保护范围，报省人民政府批准后公布", .require⟩
theorem cases_bbc689f75d0d_41 : Cases norm_bbc689f75d0d_41 .aligned .opposed := obligation _ _

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
-/
/- 原文节选　第五条　县级以上人民政府应当加强对气候资源保护和开发利用工作的领导和组织协调，将气候资源保护和开发利用工作纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算。 -/
def norm_4ee527aa9bcb_5 : Norm := ⟨"县级以上人民政府", "加强对气候资源保护和开发利用工作的领导和组织协调，将气候资源保护和开发利用工作纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算", .require⟩
theorem cases_4ee527aa9bcb_5 : Cases norm_4ee527aa9bcb_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其科学技术等部门应当鼓励气候资源保护和开发利用的科学研究，加强对气候资源科研成果推广应用的支持，促进产业化发展和科学技术进步。 -/
def norm_4ee527aa9bcb_7 : Norm := ⟨"县级以上人民政府及其科学技术等部门", "鼓励气候资源保护和开发利用的科学研究，加强对气候资源科研成果推广应用的支持，促进产业化发展和科学技术进步", .require⟩
theorem cases_4ee527aa9bcb_7 : Cases norm_4ee527aa9bcb_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当组织气象主管机构和有关部门，向社会公众普及气候资源保护和开发利用基本知识，宣传气候资源保护和开发利用法律法规以及气候变化应对措施。 -/
def norm_4ee527aa9bcb_8 : Norm := ⟨"县级以上人民政府", "组织气象主管机构和有关部门，向社会公众普及气候资源保护和开发利用基本知识，宣传气候资源保护和开发利用法律法规以及气候变化应对措施", .require⟩
theorem cases_4ee527aa9bcb_8 : Cases norm_4ee527aa9bcb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当根据气候资源保护和开发利用的需要，加强气候资源探测站（网）建设，为气候资源监测评估提供必要保障。 -/
def norm_4ee527aa9bcb_10 : Norm := ⟨"县级以上人民政府", "根据气候资源保护和开发利用的需要，加强气候资源探测站（网）建设，为气候资源监测评估提供必要保障", .require⟩
theorem cases_4ee527aa9bcb_10 : Cases norm_4ee527aa9bcb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省气象主管机构应当根据气候资源探测资料建立气候资源数据库，为气候资源保护和开发利用提供科学依据，并按照国家规定向社会提供有关资料。 -/
def norm_4ee527aa9bcb_14 : Norm := ⟨"省气象主管机构", "根据气候资源探测资料建立气候资源数据库，为气候资源保护和开发利用提供科学依据，并按照国家规定向社会提供有关资料", .require⟩
theorem cases_4ee527aa9bcb_14 : Cases norm_4ee527aa9bcb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省气象主管机构应当根据全省气候资源监测、调查情况，定期向社会公开发布包括基本气候概况、主要气候事件、气候影响评价等内容的气候公报。 -/
def norm_4ee527aa9bcb_15 : Norm := ⟨"省气象主管机构", "根据全省气候资源监测、调查情况，定期向社会公开发布包括基本气候概况、主要气候事件、气候影响评价等内容的气候公报", .require⟩
theorem cases_4ee527aa9bcb_15 : Cases norm_4ee527aa9bcb_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上气象主管机构应当组织开展本行政区域内的气候资源调查，依据气候资源调查结果和气候风险研究成果，组织开展气候资源评估，编制气候资源区划，为政府、社会提供服务。 -/
def norm_4ee527aa9bcb_16 : Norm := ⟨"县级以上气象主管机构", "组织开展本行政区域内的气候资源调查，依据气候资源调查结果和气候风险研究成果，组织开展气候资源评估，编制气候资源区划，为政府、社会提供服务", .require⟩
theorem cases_4ee527aa9bcb_16 : Cases norm_4ee527aa9bcb_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当根据气候资源区划组织编制并实施本行政区域内的气候资源保护和开发利用规划。 -/
def norm_4ee527aa9bcb_17 : Norm := ⟨"县级以上人民政府", "根据气候资源区划组织编制并实施本行政区域内的气候资源保护和开发利用规划", .require⟩
theorem cases_4ee527aa9bcb_17 : Cases norm_4ee527aa9bcb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当采取生态修复、资源保护、节能减排、城乡绿化等生态环境保护措施，加强森林、江河、湖泊、湿地、草地等生态环境的保护与修复，改善气候环境。 -/
def norm_4ee527aa9bcb_18 : Norm := ⟨"县级以上人民政府", "采取生态修复、资源保护、节能减排、城乡绿化等生态环境保护措施，加强森林、江河、湖泊、湿地、草地等生态环境的保护与修复，改善气候环境", .require⟩
theorem cases_4ee527aa9bcb_18 : Cases norm_4ee527aa9bcb_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当组织气象、生态环境、发展改革、水利、自然资源、农业农村等机构或者部门，对本行政区域及其重点区域的气候承载力、气候资源可开发利用潜力进行评估。 -/
def norm_4ee527aa9bcb_19 : Norm := ⟨"县级以上人民政府", "组织气象、生态环境、发展改革、水利、自然资源、农业农村等机构或者部门，对本行政区域及其重点区域的气候承载力、气候资源可开发利用潜力进行评估", .require⟩
theorem cases_4ee527aa9bcb_19 : Cases norm_4ee527aa9bcb_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上气象主管机构应当加强对气候变化和极端气候事件的监测及其对水资源、生态环境和敏感行业的影响评估，向本级人民政府提出气候资源保护的建议。 -/
def norm_4ee527aa9bcb_20 : Norm := ⟨"县级以上气象主管机构", "加强对气候变化和极端气候事件的监测及其对水资源、生态环境和敏感行业的影响评估，向本级人民政府提出气候资源保护的建议", .require⟩
theorem cases_4ee527aa9bcb_20 : Cases norm_4ee527aa9bcb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当根据本地气候资源特点、气候资源区划、评估和论证结果，规划气候资源保护重点，制定保护措施，合理规划产业布局、产业聚集区域和重点建设工程项目。 -/
def norm_4ee527aa9bcb_25 : Norm := ⟨"县级以上人民政府", "根据本地气候资源特点、气候资源区划、评估和论证结果，规划气候资源保护重点，制定保护措施，合理规划产业布局、产业聚集区域和重点建设工程项目", .require⟩
theorem cases_4ee527aa9bcb_25 : Cases norm_4ee527aa9bcb_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当根据气候资源区划、气候资源保护和利用规划，因地制宜选择气候资源利用项目，为项目的立项、用地、基础设施建设等提供支持，促进气候资源的科学合理利用。 -/
def norm_4ee527aa9bcb_26 : Norm := ⟨"县级以上人民政府", "根据气候资源区划、气候资源保护和利用规划，因地制宜选择气候资源利用项目，为项目的立项、用地、基础设施建设等提供支持，促进气候资源的科学合理利用", .require⟩
theorem cases_4ee527aa9bcb_26 : Cases norm_4ee527aa9bcb_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上气象主管机构应当向本级人民政府及有关部门提出开发利用气候资源和推广应用气候资源区划成果的建议，为开发利用气候资源项目的勘察选址、建设和运营提供气象监测、评估、预报等服务。 -/
def norm_4ee527aa9bcb_27 : Norm := ⟨"县级以上气象主管机构", "向本级人民政府及有关部门提出开发利用气候资源和推广应用气候资源区划成果的建议，为开发利用气候资源项目的勘察选址、建设和运营提供气象监测、评估、预报等服务", .require⟩
theorem cases_4ee527aa9bcb_27 : Cases norm_4ee527aa9bcb_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府及有关部门应当科学规划和合理布局大型风能利用项目，促进风能资源规范有序利用，鼓励引导风能利用企业开展风电功率预报，提高风电利用效率。 -/
def norm_4ee527aa9bcb_28 : Norm := ⟨"县级以上人民政府及有关部门", "科学规划和合理布局大型风能利用项目，促进风能资源规范有序利用，鼓励引导风能利用企业开展风电功率预报，提高风电利用效率", .require⟩
theorem cases_4ee527aa9bcb_28 : Cases norm_4ee527aa9bcb_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及有关部门应当科学规划和合理布局大中型太阳能开发利用项目，鼓励引导单位和个人安装使用小型太阳能利用系统。 -/
def norm_4ee527aa9bcb_29 : Norm := ⟨"县级以上人民政府及有关部门", "科学规划和合理布局大中型太阳能开发利用项目，鼓励引导单位和个人安装使用小型太阳能利用系统", .require⟩
theorem cases_4ee527aa9bcb_29 : Cases norm_4ee527aa9bcb_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当加强人工影响天气作业单位、作业站点设施和装备建设，合理利用空中云水资源。 -/
def norm_4ee527aa9bcb_31 : Norm := ⟨"县级以上人民政府", "加强人工影响天气作业单位、作业站点设施和装备建设，合理利用空中云水资源", .require⟩
theorem cases_4ee527aa9bcb_31 : Cases norm_4ee527aa9bcb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当根据当地气候资源特点，采取扶持政策和措施，鼓励引导有关市场主体合理开发利用雨雪景观、云雾景观、物候景观和避暑、御寒、康养等气候资源，发展旅游度假、健康养老等产业。 -/
def norm_4ee527aa9bcb_32 : Norm := ⟨"县级以上人民政府", "根据当地气候资源特点，采取扶持政策和措施，鼓励引导有关市场主体合理开发利用雨雪景观、云雾景观、物候景观和避暑、御寒、康养等气候资源，发展旅游度假、健康养老等产业", .require⟩
theorem cases_4ee527aa9bcb_32 : Cases norm_4ee527aa9bcb_32 .aligned .opposed := obligation _ _

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
-/
/- 原文节选　第三条　各级人民政府应当加强对气象工作的领导，把气象事业纳入当地国民经济和社会发展计划，支持气象基础设施建设和气象科学研究，建立健全防御和减轻气象灾害的工作体系，促进气象事业的发展。 -/
def norm_c062fce615cc_3 : Norm := ⟨"各级人民政府", "加强对气象工作的领导，把气象事业纳入当地国民经济和社会发展计划，支持气象基础设施建设和气象科学研究，建立健全防御和减轻气象灾害的工作体系，促进气象事业的发展", .require⟩
theorem cases_c062fce615cc_3 : Cases norm_c062fce615cc_3 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　电信部门应当按照国家有关规定，确保气象通信畅通，准确、及时传递天气预报、灾害性天气警报等气象信息。 -/
def norm_c062fce615cc_16 : Norm := ⟨"电信部门", "按照国家有关规定，确保气象通信畅通，准确、及时传递天气预报、灾害性天气警报等气象信息", .require⟩
theorem cases_c062fce615cc_16 : Cases norm_c062fce615cc_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　气象主管部门应当组织对灾害性天气规律及其防御的研究，确定当地气象灾害类型，制定灾害标准，提出防灾减灾措施。 -/
def norm_c062fce615cc_17 : Norm := ⟨"气象主管部门", "组织对灾害性天气规律及其防御的研究，确定当地气象灾害类型，制定灾害标准，提出防灾减灾措施", .require⟩
theorem cases_c062fce615cc_17 : Cases norm_c062fce615cc_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当根据防灾减灾需要，组织开展人工增雨（雪）、防雹、消雨、消雾、防霜和预防、扑救森林火灾等人工影响局部天气工作，其日常工作由同级气象主管部门负责。 -/
def norm_c062fce615cc_18 : Norm := ⟨"各级人民政府", "根据防灾减灾需要，组织开展人工增雨（雪）、防雹、消雨、消雾、防霜和预防、扑救森林火灾等人工影响局部天气工作，其日常工作由同级气象主管部门负责", .require⟩
theorem cases_c062fce615cc_18 : Cases norm_c062fce615cc_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级气象主管部门应当按照同级人民政府的要求，制定人工影响局部天气工作计划并组织实施。 -/
def norm_c062fce615cc_19 : Norm := ⟨"各级气象主管部门", "按照同级人民政府的要求，制定人工影响局部天气工作计划并组织实施", .require⟩
theorem cases_c062fce615cc_19 : Cases norm_c062fce615cc_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级气象主管部门应当组织对本地区气候资源的综合调查，制定气候资源区划，提出利用、保护气候资源的建议，参与气候资源开发利用项目的实施。 -/
def norm_c062fce615cc_22 : Norm := ⟨"各级气象主管部门", "组织对本地区气候资源的综合调查，制定气候资源区划，提出利用、保护气候资源的建议，参与气候资源开发利用项目的实施", .require⟩
theorem cases_c062fce615cc_22 : Cases norm_c062fce615cc_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　气象主管部门应当组织对城镇建设规划、重点建设工程、重大经济开发项目和大型太阳能、风能等气候资源的开发利用项目的气候可行性论证。 -/
def norm_c062fce615cc_23 : Norm := ⟨"气象主管部门", "组织对城镇建设规划、重点建设工程、重大经济开发项目和大型太阳能、风能等气候资源的开发利用项目的气候可行性论证", .require⟩
theorem cases_c062fce615cc_23 : Cases norm_c062fce615cc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　防雷装置检测机构应当按照国家公布的有关标准和规范，对建筑物、构筑物和其他设施安装的防雷装置进行检测。 -/
def norm_c062fce615cc_28 : Norm := ⟨"防雷装置检测机构", "按照国家公布的有关标准和规范，对建筑物、构筑物和其他设施安装的防雷装置进行检测", .require⟩
theorem cases_c062fce615cc_28 : Cases norm_c062fce615cc_28 .aligned .opposed := obligation _ _

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
-/
/- 原文节选　第四条　县级以上人民政府应当加强对气象灾害防御工作的领导，将气象灾害的防御纳入国民经济和社会发展规划，加快建立健全气象防灾减灾体系，所需经费列入本级财政预算。 -/
def norm_f9edccf1ee61_4 : Norm := ⟨"县级以上人民政府", "加强对气象灾害防御工作的领导，将气象灾害的防御纳入国民经济和社会发展规划，加快建立健全气象防灾减灾体系，所需经费列入本级财政预算", .require⟩
theorem cases_f9edccf1ee61_4 : Cases norm_f9edccf1ee61_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当建立气象灾害防御工作协调机制，解决相关重大问题，督促有关部门履行职责，并将气象灾害防御工作纳入政府绩效考核。 -/
def norm_f9edccf1ee61_5 : Norm := ⟨"县级以上人民政府", "建立气象灾害防御工作协调机制，解决相关重大问题，督促有关部门履行职责，并将气象灾害防御工作纳入政府绩效考核", .require⟩
theorem cases_f9edccf1ee61_5 : Cases norm_f9edccf1ee61_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　教育行政主管部门应当将气象灾害防御知识纳入中小学教学内容，增强学生的防灾意识和自救互救能力。 -/
def norm_f9edccf1ee61_7 : Norm := ⟨"教育行政主管部门", "将气象灾害防御知识纳入中小学教学内容，增强学生的防灾意识和自救互救能力", .require⟩
theorem cases_f9edccf1ee61_7 : Cases norm_f9edccf1ee61_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府和有关部门应当对在气象灾害防御工作中做出突出贡献的单位和个人，给予表彰和奖励。 -/
def norm_f9edccf1ee61_8 : Norm := ⟨"县级以上人民政府和有关部门", "对在气象灾害防御工作中做出突出贡献的单位和个人，给予表彰和奖励", .require⟩
theorem cases_f9edccf1ee61_8 : Cases norm_f9edccf1ee61_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当组织气象等有关部门开展气象灾害普查，建立气象灾害数据库，按照气象灾害种类进行气象灾害风险评估，划定气象灾害风险区域，统筹规划气象灾害防御应急基础工程建设。 -/
def norm_f9edccf1ee61_9 : Norm := ⟨"县级以上人民政府", "组织气象等有关部门开展气象灾害普查，建立气象灾害数据库，按照气象灾害种类进行气象灾害风险评估，划定气象灾害风险区域，统筹规划气象灾害防御应急基础工程建设", .require⟩
theorem cases_f9edccf1ee61_9 : Cases norm_f9edccf1ee61_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　气象主管机构应当会同有关部门，根据上一级人民政府的气象灾害防御规划，结合当地灾害分布情况、易发区域、主要致灾因素，编制本行政区域的气象灾害防御规划，报本级人民政府批准后实施。 -/
def norm_f9edccf1ee61_10 : Norm := ⟨"气象主管机构", "会同有关部门，根据上一级人民政府的气象灾害防御规划，结合当地灾害分布情况、易发区域、主要致灾因素，编制本行政区域的气象灾害防御规划，报本级人民政府批准后实施", .require⟩
theorem cases_f9edccf1ee61_10 : Cases norm_f9edccf1ee61_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当将气象灾害防御基础设施建设纳入城乡规划。 -/
def norm_f9edccf1ee61_11 : Norm := ⟨"县级以上人民政府", "将气象灾害防御基础设施建设纳入城乡规划", .require⟩
theorem cases_f9edccf1ee61_11 : Cases norm_f9edccf1ee61_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当根据气象灾害防御规划，制定并公布气象灾害应急预案。 -/
def norm_f9edccf1ee61_12 : Norm := ⟨"县级以上人民政府", "根据气象灾害防御规划，制定并公布气象灾害应急预案", .require⟩
theorem cases_f9edccf1ee61_12 : Cases norm_f9edccf1ee61_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当加强气象灾害防御的综合监测、预测预报、预警信息发布和应急气象服务等系统的基础设施建设。 -/
def norm_f9edccf1ee61_13 : Norm := ⟨"县级以上人民政府", "加强气象灾害防御的综合监测、预测预报、预警信息发布和应急气象服务等系统的基础设施建设", .require⟩
theorem cases_f9edccf1ee61_13 : Cases norm_f9edccf1ee61_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当组织气象、国土资源、交通运输、农业、林业、水利、旅游等有关部门，在气象灾害易发区域、重点防御区域设立警示标识或者建立监测点。 -/
def norm_f9edccf1ee61_14 : Norm := ⟨"县级以上人民政府", "组织气象、国土资源、交通运输、农业、林业、水利、旅游等有关部门，在气象灾害易发区域、重点防御区域设立警示标识或者建立监测点", .require⟩
theorem cases_f9edccf1ee61_14 : Cases norm_f9edccf1ee61_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及其有关部门应当加大干旱监测设施及水利工程建设力度，完善蓄水、抽水、灌溉等抗旱工程，改进农作物种植结构，选育耐旱品种，并适时开展人工增雨作业。 -/
def norm_f9edccf1ee61_15 : Norm := ⟨"县级以上人民政府及其有关部门", "加大干旱监测设施及水利工程建设力度，完善蓄水、抽水、灌溉等抗旱工程，改进农作物种植结构，选育耐旱品种，并适时开展人工增雨作业", .require⟩
theorem cases_f9edccf1ee61_15 : Cases norm_f9edccf1ee61_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当建立健全指挥协调机制，明确管理人员，配备必要的设施设备，在灾情出现之前及早安排气象主管机构组织实施人工影响天气作业。 -/
def norm_f9edccf1ee61_22 : Norm := ⟨"县级以上人民政府", "建立健全指挥协调机制，明确管理人员，配备必要的设施设备，在灾情出现之前及早安排气象主管机构组织实施人工影响天气作业", .require⟩
theorem cases_f9edccf1ee61_22 : Cases norm_f9edccf1ee61_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级人民政府应当建立乡（镇）人民政府、街道办事处、村（居）民委员会的气象灾害防御协理员、信息员制度，组织相关培训，配备必要设备，给予必要经费补助。 -/
def norm_f9edccf1ee61_24 : Norm := ⟨"县级人民政府", "建立乡（镇）人民政府、街道办事处、村（居）民委员会的气象灾害防御协理员、信息员制度，组织相关培训，配备必要设备，给予必要经费补助", .require⟩
theorem cases_f9edccf1ee61_24 : Cases norm_f9edccf1ee61_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当组织气象、公安、民政、国土资源、环境保护、住房城乡建设、交通运输、农业、林业、水利、卫生、安全生产监管、旅游、铁路、通信、民航、电力等部门和单位，建立气象灾害监测信息共享机制。 -/
def norm_f9edccf1ee61_27 : Norm := ⟨"县级以上人民政府", "组织气象、公安、民政、国土资源、环境保护、住房城乡建设、交通运输、农业、林业、水利、卫生、安全生产监管、旅游、铁路、通信、民航、电力等部门和单位，建立气象灾害监测信息共享机制", .require⟩
theorem cases_f9edccf1ee61_27 : Cases norm_f9edccf1ee61_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当建立重大气象灾害应急机制。 -/
def norm_f9edccf1ee61_32 : Norm := ⟨"县级以上人民政府", "建立重大气象灾害应急机制", .require⟩
theorem cases_f9edccf1ee61_32 : Cases norm_f9edccf1ee61_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当建立气象灾害应急处置协调机制。 -/
def norm_f9edccf1ee61_34 : Norm := ⟨"县级以上人民政府", "建立气象灾害应急处置协调机制", .require⟩
theorem cases_f9edccf1ee61_34 : Cases norm_f9edccf1ee61_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当按照有关规定，统一、准确、及时发布重大气象灾害的发生、发展和应急处置工作信息。 -/
def norm_f9edccf1ee61_36 : Norm := ⟨"县级以上人民政府", "按照有关规定，统一、准确、及时发布重大气象灾害的发生、发展和应急处置工作信息", .require⟩
theorem cases_f9edccf1ee61_36 : Cases norm_f9edccf1ee61_36 .aligned .opposed := obligation _ _

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
-/
/- 原文节选　第三条　县级以上人民政府应当加强对水利工程管理和保护工作的领导，建立以公共财政为主的投入机制，加大对水利工程管理的投入。 -/
def norm_9b95c1a0a03f_3 : Norm := ⟨"县级以上人民政府", "加强对水利工程管理和保护工作的领导，建立以公共财政为主的投入机制，加大对水利工程管理的投入", .require⟩
theorem cases_9b95c1a0a03f_3 : Cases norm_9b95c1a0a03f_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　水利工程管理单位应当按照档案管理的有关规定，收集、整理、保存有关工程资料和电子图文，建立工程档案。 -/
def norm_9b95c1a0a03f_7 : Norm := ⟨"水利工程管理单位", "按照档案管理的有关规定，收集、整理、保存有关工程资料和电子图文，建立工程档案", .require⟩
theorem cases_9b95c1a0a03f_7 : Cases norm_9b95c1a0a03f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　水利工程管理单位的负责人和技术人员应当具备相应的管理能力和专业技能，接受县级以上人民政府水行政主管部门的业务指导和培训。 -/
def norm_9b95c1a0a03f_15 : Norm := ⟨"水利工程管理单位的负责人和技术人员", "具备相应的管理能力和专业技能，接受县级以上人民政府水行政主管部门的业务指导和培训", .require⟩
theorem cases_9b95c1a0a03f_15 : Cases norm_9b95c1a0a03f_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　水利工程管理单位应当建立年度安全报告制度，依法组织水利工程安全鉴定工作。 -/
def norm_9b95c1a0a03f_21 : Norm := ⟨"水利工程管理单位", "建立年度安全报告制度，依法组织水利工程安全鉴定工作", .require⟩
theorem cases_9b95c1a0a03f_21 : Cases norm_9b95c1a0a03f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水利工程管理单位应当编制年度供水计划，报有管辖权的水行政主管部门同意后实施。 -/
def norm_9b95c1a0a03f_24 : Norm := ⟨"水利工程管理单位", "编制年度供水计划，报有管辖权的水行政主管部门同意后实施", .require⟩
theorem cases_9b95c1a0a03f_24 : Cases norm_9b95c1a0a03f_24 .aligned .opposed := obligation _ _

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
-/
/- 原文节选　第三条　县级以上人民政府应当将水土保持工作纳入本级国民经济和社会发展规划，建立水土保持目标责任制，协调重大水土保持工作，对水土保持规划确定的任务安排专项资金，并组织实施。 -/
def norm_abd02babb14d_3 : Norm := ⟨"县级以上人民政府", "将水土保持工作纳入本级国民经济和社会发展规划，建立水土保持目标责任制，协调重大水土保持工作，对水土保持规划确定的任务安排专项资金，并组织实施", .require⟩
theorem cases_abd02babb14d_3 : Cases norm_abd02babb14d_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府水行政主管部门应当会同同级人民政府有关部门依法编制水土保持规划，报本级人民政府或者其授权的部门批准后向社会公告，并负责组织实施。 -/
def norm_abd02babb14d_6 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同同级人民政府有关部门依法编制水土保持规划，报本级人民政府或者其授权的部门批准后向社会公告，并负责组织实施", .require⟩
theorem cases_abd02babb14d_6 : Cases norm_abd02babb14d_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府水行政主管部门应当根据水土保持规划，制定年度实施计划，并对实施情况进行动态跟踪管理。 -/
def norm_abd02babb14d_7 : Norm := ⟨"县级以上人民政府水行政主管部门", "根据水土保持规划，制定年度实施计划，并对实施情况进行动态跟踪管理", .require⟩
theorem cases_abd02babb14d_7 : Cases norm_abd02babb14d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当按照水土保持规划，采取封育保护、自然修复、植树种草、圈养轮牧等措施，预防和减轻水土流失。 -/
def norm_abd02babb14d_12 : Norm := ⟨"县级以上人民政府", "按照水土保持规划，采取封育保护、自然修复、植树种草、圈养轮牧等措施，预防和减轻水土流失", .require⟩
theorem cases_abd02babb14d_12 : Cases norm_abd02babb14d_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当根据水土保持规划，有计划地开展以小流域为单元的水土流失综合治理。 -/
def norm_abd02babb14d_22 : Norm := ⟨"县级以上人民政府", "根据水土保持规划，有计划地开展以小流域为单元的水土流失综合治理", .require⟩
theorem cases_abd02babb14d_22 : Cases norm_abd02babb14d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府水行政主管部门应当编制水土流失监测网络规划，建设水土流失监测站点，开展水土流失动态监测。 -/
def norm_abd02babb14d_28 : Norm := ⟨"县级以上人民政府水行政主管部门", "编制水土流失监测网络规划，建设水土流失监测站点，开展水土流失动态监测", .require⟩
theorem cases_abd02babb14d_28 : Cases norm_abd02babb14d_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当划定水土流失监测站点保护范围，并设置标志。 -/
def norm_abd02babb14d_29 : Norm := ⟨"县级以上人民政府", "划定水土流失监测站点保护范围，并设置标志", .require⟩
theorem cases_abd02babb14d_29 : Cases norm_abd02babb14d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当对下一级人民政府水土保持年度目标落实情况进行考核，并将考核结果向社会公开。 -/
def norm_abd02babb14d_32 : Norm := ⟨"县级以上人民政府", "对下一级人民政府水土保持年度目标落实情况进行考核，并将考核结果向社会公开", .require⟩
theorem cases_abd02babb14d_32 : Cases norm_abd02babb14d_32 .aligned .opposed := obligation _ _

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
-/
/- 原文节选　第三条　省人民政府应当将水文事业纳入国民经济和社会发展规划，所需经费纳入省级财政预算。 -/
def norm_233b9ca539c8_3 : Norm := ⟨"省人民政府", "将水文事业纳入国民经济和社会发展规划，所需经费纳入省级财政预算", .require⟩
theorem cases_233b9ca539c8_3 : Cases norm_233b9ca539c8_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省人民政府水行政主管部门应当根据国家水文事业发展规划、流域水文事业发展规划和本省经济社会发展的需要，组织编制省水文事业发展规划，征求省级有关部门及有关州（市）人民政府意见后，报省人民政府批准实施，并报国务院水行政主管部门备案。 -/
def norm_233b9ca539c8_5 : Norm := ⟨"省人民政府水行政主管部门", "根据国家水文事业发展规划、流域水文事业发展规划和本省经济社会发展的需要，组织编制省水文事业发展规划，征求省级有关部门及有关州（市）人民政府意见后，报省人民政府批准实施，并报国务院水行政主管部门备案", .require⟩
theorem cases_233b9ca539c8_5 : Cases norm_233b9ca539c8_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　水文机构应当加强饮用水源区、地下和重要湖泊的水资源动态监测工作。 -/
def norm_233b9ca539c8_12 : Norm := ⟨"水文机构", "加强饮用水源区、地下和重要湖泊的水资源动态监测工作", .require⟩
theorem cases_233b9ca539c8_12 : Cases norm_233b9ca539c8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　水文机构应当加强水文、水资源基础研究，为社会公众、政府决策和经济社会发展提供服务。 -/
def norm_233b9ca539c8_16 : Norm := ⟨"水文机构", "加强水文、水资源基础研究，为社会公众、政府决策和经济社会发展提供服务", .require⟩
theorem cases_233b9ca539c8_16 : Cases norm_233b9ca539c8_16 .aligned .opposed := obligation _ _

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
-/
/- 原文节选　第四条　县级以上人民政府应当将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，保障法律援助事业与经济社会协调发展。 -/
def norm_88ed7bdd31cf_4 : Norm := ⟨"县级以上人民政府", "将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，保障法律援助事业与经济社会协调发展", .require⟩
theorem cases_88ed7bdd31cf_4 : Cases norm_88ed7bdd31cf_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府司法行政部门应当设立法律援助机构，配备与工作任务相适应的工作人员。 -/
def norm_88ed7bdd31cf_7 : Norm := ⟨"县级以上人民政府司法行政部门", "设立法律援助机构，配备与工作任务相适应的工作人员", .require⟩
theorem cases_88ed7bdd31cf_7 : Cases norm_88ed7bdd31cf_7 .aligned .opposed := obligation _ _

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
-/
/- 原文节选　第六条　市人民政府应当按照划定的湖滨生态红线和湖泊生态黄线，确定生态保护核心区、生态保护缓冲区和绿色发展区。 -/
def norm_73344a18beca_6 : Norm := ⟨"市人民政府", "按照划定的湖滨生态红线和湖泊生态黄线，确定生态保护核心区、生态保护缓冲区和绿色发展区", .require⟩
theorem cases_73344a18beca_6 : Cases norm_73344a18beca_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府生态环境主管部门应当会同泸沽湖管理机构建立健全泸沽湖水环境质量和水污染物排放监测网络，加强对泸沽湖及其入湖河道水量、水质、水生态等的监测、研判和预警分析，开展日常监测工作，实现数据信息共享，并将监测结果及时报市人民政府及有关主管部门。 -/
def norm_73344a18beca_32 : Norm := ⟨"市人民政府生态环境主管部门", "会同泸沽湖管理机构建立健全泸沽湖水环境质量和水污染物排放监测网络，加强对泸沽湖及其入湖河道水量、水质、水生态等的监测、研判和预警分析，开展日常监测工作，实现数据信息共享，并将监测结果及时报市人民政府及有关主管部门", .require⟩
theorem cases_73344a18beca_32 : Cases norm_73344a18beca_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县人民政府应当加强入湖河道综合治理，采取截污、清淤、补水、生态修复等措施，实现清污分流，改善水环境质量。 -/
def norm_73344a18beca_33 : Norm := ⟨"县人民政府", "加强入湖河道综合治理，采取截污、清淤、补水、生态修复等措施，实现清污分流，改善水环境质量", .require⟩
theorem cases_73344a18beca_33 : Cases norm_73344a18beca_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县人民政府应当加强畜禽散养监管，指导畜禽散养户科学养殖，收集利用畜禽粪污，鼓励圈养和减少养殖数量。 -/
def norm_73344a18beca_37 : Norm := ⟨"县人民政府", "加强畜禽散养监管，指导畜禽散养户科学养殖，收集利用畜禽粪污，鼓励圈养和减少养殖数量", .require⟩
theorem cases_73344a18beca_37 : Cases norm_73344a18beca_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　任何单位和个人不得破坏或者擅自占用泸沽湖的人文景观以及土地、水域、滩涂、森林、动植物等自然资源。 -/
def norm_73344a18beca_40 : Norm := ⟨"任何单位和个人", "破坏或者擅自占用泸沽湖的人文景观以及土地、水域、滩涂、森林、动植物等自然资源", .forbid⟩
theorem cases_73344a18beca_40 : Cases norm_73344a18beca_40 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　县人民政府应当严格实行水资源管理制度，加强水资源刚性约束，实施农业和城乡节水技术改造。 -/
def norm_73344a18beca_42 : Norm := ⟨"县人民政府", "严格实行水资源管理制度，加强水资源刚性约束，实施农业和城乡节水技术改造", .require⟩
theorem cases_73344a18beca_42 : Cases norm_73344a18beca_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当加强对城乡居民绿色消费的宣传教育，并采取有效措施，支持、引导居民绿色消费。 -/
def norm_73344a18beca_49 : Norm := ⟨"各级人民政府", "加强对城乡居民绿色消费的宣传教育，并采取有效措施，支持、引导居民绿色消费", .require⟩
theorem cases_73344a18beca_49 : Cases norm_73344a18beca_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市人民政府生态环境主管部门应当会同有关部门开展流域污染源普查工作，建立健全重点污染源档案、污染源信息数据库和环境统计平台。 -/
def norm_73344a18beca_56 : Norm := ⟨"市人民政府生态环境主管部门", "会同有关部门开展流域污染源普查工作，建立健全重点污染源档案、污染源信息数据库和环境统计平台", .require⟩
theorem cases_73344a18beca_56 : Cases norm_73344a18beca_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县人民政府应当组织泸沽湖管理机构和公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草等部门建立泸沽湖保护联合执法协作机制，根据需要开展联合执法。 -/
def norm_73344a18beca_58 : Norm := ⟨"县人民政府", "组织泸沽湖管理机构和公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草等部门建立泸沽湖保护联合执法协作机制，根据需要开展联合执法", .require⟩
theorem cases_73344a18beca_58 : Cases norm_73344a18beca_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　省人民政府应当与四川省人民政府协商统一泸沽湖流域生态环境质量、风险管控和污染物排放等地方生态环境标准。 -/
def norm_73344a18beca_66 : Norm := ⟨"省人民政府", "与四川省人民政府协商统一泸沽湖流域生态环境质量、风险管控和污染物排放等地方生态环境标准", .require⟩
theorem cases_73344a18beca_66 : Cases norm_73344a18beca_66 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　市人民政府应当根据本条例制定具体实施措施。 -/
def norm_73344a18beca_76 : Norm := ⟨"市人民政府", "根据本条例制定具体实施措施", .require⟩
theorem cases_73344a18beca_76 : Cases norm_73344a18beca_76 .aligned .opposed := obligation _ _

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
-/
/- 原文节选　第四条　县级以上人民政府应当加强对本行政区域内流动人口服务管理工作的领导，将流动人口服务管理工作纳入国民经济和社会发展规划，所需经费纳入财政预算予以保障。 -/
def norm_9b5ad3b45515_4 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内流动人口服务管理工作的领导，将流动人口服务管理工作纳入国民经济和社会发展规划，所需经费纳入财政预算予以保障", .require⟩
theorem cases_9b5ad3b45515_4 : Cases norm_9b5ad3b45515_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当建立健全流动人口服务管理协调工作机制，负责组织、协调、指导、督促有关部门做好流动人口服务管理工作。 -/
def norm_9b5ad3b45515_5 : Norm := ⟨"县级以上人民政府", "建立健全流动人口服务管理协调工作机制，负责组织、协调、指导、督促有关部门做好流动人口服务管理工作", .require⟩
theorem cases_9b5ad3b45515_5 : Cases norm_9b5ad3b45515_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　流动人口服务机构和公安机关应当通过电话、传真、网络等渠道，拓展流动人口信息采集方式，方便流动人口和有关单位办理居住登记和居住证相关手续。 -/
def norm_9b5ad3b45515_12 : Norm := ⟨"流动人口服务机构和公安机关", "通过电话、传真、网络等渠道，拓展流动人口信息采集方式，方便流动人口和有关单位办理居住登记和居住证相关手续", .require⟩
theorem cases_9b5ad3b45515_12 : Cases norm_9b5ad3b45515_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　用人单位应当在录用、聘用流动人口之日起5个工作日内，将录用、聘用的流动人口信息报送辖区流动人口服务机构或者公安派出所。 -/
def norm_9b5ad3b45515_15 : Norm := ⟨"用人单位", "在录用、聘用流动人口之日起5个工作日内，将录用、聘用的流动人口信息报送辖区流动人口服务机构或者公安派出所", .require⟩
theorem cases_9b5ad3b45515_15 : Cases norm_9b5ad3b45515_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　政府有关部门应当确保流动人口个人信息安全。 -/
def norm_9b5ad3b45515_19 : Norm := ⟨"政府有关部门", "确保流动人口个人信息安全", .require⟩
theorem cases_9b5ad3b45515_19 : Cases norm_9b5ad3b45515_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得伪造、变造或者买卖《云南省居住证》。 -/
def norm_9b5ad3b45515_20 : Norm := ⟨"任何单位和个人", "伪造、变造或者买卖《云南省居住证》", .forbid⟩
theorem cases_9b5ad3b45515_20 : Cases norm_9b5ad3b45515_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　县级以上人民政府应当建立完善流动人口的公共服务网络、社会保障体系和权益保障机制，逐步将《云南省居住证》持证人纳入居住地常住居民同等的社会保障和公共服务范围。 -/
def norm_9b5ad3b45515_21 : Norm := ⟨"县级以上人民政府", "建立完善流动人口的公共服务网络、社会保障体系和权益保障机制，逐步将《云南省居住证》持证人纳入居住地常住居民同等的社会保障和公共服务范围", .require⟩
theorem cases_9b5ad3b45515_21 : Cases norm_9b5ad3b45515_21 .aligned .opposed := obligation _ _

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
-/
/- 原文节选　第三条　各级人民政府应当加强对测绘工作的领导，鼓励测绘科学技术的创新和进步，加强基础测绘管理，促进测绘成果的应用，推进地理信息资源共享，鼓励发展地理信息产业。 -/
def norm_b472300564e1_3 : Norm := ⟨"各级人民政府", "加强对测绘工作的领导，鼓励测绘科学技术的创新和进步，加强基础测绘管理，促进测绘成果的应用，推进地理信息资源共享，鼓励发展地理信息产业", .require⟩
theorem cases_b472300564e1_3 : Cases norm_b472300564e1_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府测绘地理信息主管部门应当会同本级人民政府其他有关部门，按照统筹建设、资源共享的原则，建立全省统一的卫星导航定位基准服务系统，并向社会提供服务。 -/
def norm_b472300564e1_7 : Norm := ⟨"省人民政府测绘地理信息主管部门", "会同本级人民政府其他有关部门，按照统筹建设、资源共享的原则，建立全省统一的卫星导航定位基准服务系统，并向社会提供服务", .require⟩
theorem cases_b472300564e1_7 : Cases norm_b472300564e1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当将基础测绘纳入本级国民经济和社会发展年度计划，将基础测绘工作所需经费列入本级政府预算。 -/
def norm_b472300564e1_10 : Norm := ⟨"县级以上人民政府", "将基础测绘纳入本级国民经济和社会发展年度计划，将基础测绘工作所需经费列入本级政府预算", .require⟩
theorem cases_b472300564e1_10 : Cases norm_b472300564e1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及其测绘地理信息主管部门应当加强本行政区域基础地理信息资源、地理信息公共服务平台及地理信息系统建设、更新和管理。 -/
def norm_b472300564e1_15 : Norm := ⟨"县级以上人民政府及其测绘地理信息主管部门", "加强本行政区域基础地理信息资源、地理信息公共服务平台及地理信息系统建设、更新和管理", .require⟩
theorem cases_b472300564e1_15 : Cases norm_b472300564e1_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　测绘单位应当健全技术和质量保证体系，对其完成的测绘成果质量负责。 -/
def norm_b472300564e1_22 : Norm := ⟨"测绘单位", "健全技术和质量保证体系，对其完成的测绘成果质量负责", .require⟩
theorem cases_b472300564e1_22 : Cases norm_b472300564e1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府和有关部门应当加强对国家版图意识的宣传教育，增强公民的国家版图意识。 -/
def norm_b472300564e1_23 : Norm := ⟨"各级人民政府和有关部门", "加强对国家版图意识的宣传教育，增强公民的国家版图意识", .require⟩
theorem cases_b472300564e1_23 : Cases norm_b472300564e1_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府测绘地理信息主管部门应当建立健全测绘基础设施信息数据档案，提供本行政区域分布信息查询服务。 -/
def norm_b472300564e1_34 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "建立健全测绘基础设施信息数据档案，提供本行政区域分布信息查询服务", .require⟩
theorem cases_b472300564e1_34 : Cases norm_b472300564e1_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府测绘地理信息主管部门应当加强测绘基础设施的保护，对设置在本行政区域内的测绘基础设施进行检查、维护，执行永久性测量标志的普查规划和维修规划。 -/
def norm_b472300564e1_36 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "加强测绘基础设施的保护，对设置在本行政区域内的测绘基础设施进行检查、维护，执行永久性测量标志的普查规划和维修规划", .require⟩
theorem cases_b472300564e1_36 : Cases norm_b472300564e1_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府测绘地理信息主管部门应当建立应急测绘保障机制，配备必要的应急测绘装备，制定应急测绘保障预案，加强应急测绘演练，根据突发事件应对工作需要，及时提供地图、基础地理信息数据等测绘成果，做好遥感监测、导航定位等应急测绘保障工作。 -/
def norm_b472300564e1_39 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "建立应急测绘保障机制，配备必要的应急测绘装备，制定应急测绘保障预案，加强应急测绘演练，根据突发事件应对工作需要，及时提供地图、基础地理信息数据等测绘成果，做好遥感监测、导航定位等应急测绘保障工作", .require⟩
theorem cases_b472300564e1_39 : Cases norm_b472300564e1_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府测绘地理信息主管部门应当会同本级人民政府其他有关部门依法开展地理国情监测，发布地理国情监测信息并按照国家有关规定严格管理、规范使用地理国情监测成果。 -/
def norm_b472300564e1_40 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "会同本级人民政府其他有关部门依法开展地理国情监测，发布地理国情监测信息并按照国家有关规定严格管理、规范使用地理国情监测成果", .require⟩
theorem cases_b472300564e1_40 : Cases norm_b472300564e1_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府测绘地理信息主管部门应当积极推进测绘与不动产登记信息平台的数据共享，及时更新不动产登记所需测绘成果，优化不动产登记的测绘成果提供使用方式，为不动产登记提供准确、便捷的测绘服务。 -/
def norm_b472300564e1_41 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "积极推进测绘与不动产登记信息平台的数据共享，及时更新不动产登记所需测绘成果，优化不动产登记的测绘成果提供使用方式，为不动产登记提供准确、便捷的测绘服务", .require⟩
theorem cases_b472300564e1_41 : Cases norm_b472300564e1_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府测绘地理信息主管部门应当向社会公布并定期更新公益性标准地图，供无偿使用。 -/
def norm_b472300564e1_42 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "向社会公布并定期更新公益性标准地图，供无偿使用", .require⟩
theorem cases_b472300564e1_42 : Cases norm_b472300564e1_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府测绘地理信息主管部门应当建立健全随机抽查机制，依法履行测绘成果质量、资质等级许可、地理信息安全监督检查等职责。 -/
def norm_b472300564e1_43 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "建立健全随机抽查机制，依法履行测绘成果质量、资质等级许可、地理信息安全监督检查等职责", .require⟩
theorem cases_b472300564e1_43 : Cases norm_b472300564e1_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　测绘地理信息主管部门应当加强测绘项目招标投标活动的监督管理，对投标单位测绘资质和市场信用、测绘成果质量以及测绘评标专家资格、评标方法和中标价等进行监督检查。 -/
def norm_b472300564e1_45 : Norm := ⟨"测绘地理信息主管部门", "加强测绘项目招标投标活动的监督管理，对投标单位测绘资质和市场信用、测绘成果质量以及测绘评标专家资格、评标方法和中标价等进行监督检查", .require⟩
theorem cases_b472300564e1_45 : Cases norm_b472300564e1_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府测绘地理信息主管部门应当会同其他有关部门和单位加强地图编制、出版、展示、登载、生产、销售、进口、出口以及互联网地图服务等活动的监督检查，保证地图质量，规范互联网地图服务，维护国家主权、安全和利益。 -/
def norm_b472300564e1_46 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "会同其他有关部门和单位加强地图编制、出版、展示、登载、生产、销售、进口、出口以及互联网地图服务等活动的监督检查，保证地图质量，规范互联网地图服务，维护国家主权、安全和利益", .require⟩
theorem cases_b472300564e1_46 : Cases norm_b472300564e1_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府测绘地理信息主管部门应当对测绘单位实行信用管理，及时采集、审核并依法公示信用信息，提供公众查询服务。 -/
def norm_b472300564e1_47 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "对测绘单位实行信用管理，及时采集、审核并依法公示信用信息，提供公众查询服务", .require⟩
theorem cases_b472300564e1_47 : Cases norm_b472300564e1_47 .aligned .opposed := obligation _ _

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
-/
/- 原文节选　第四条　各级人民政府应当加强消防工作，将消防工作纳入国民经济和社会发展规划。 -/
def norm_0495550ab552_4 : Norm := ⟨"各级人民政府", "加强消防工作，将消防工作纳入国民经济和社会发展规划", .require⟩
theorem cases_0495550ab552_4 : Cases norm_0495550ab552_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及其有关部门应当对在消防工作中作出突出贡献的单位和个人予以表彰奖励。 -/
def norm_0495550ab552_7 : Norm := ⟨"各级人民政府及其有关部门", "对在消防工作中作出突出贡献的单位和个人予以表彰奖励", .require⟩
theorem cases_0495550ab552_7 : Cases norm_0495550ab552_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　发展改革部门应当将公共消防基础设施（含消防站）和规划内的消防装备建设等列入固定资产投资计划，并督促落实。 -/
def norm_0495550ab552_11 : Norm := ⟨"发展改革部门", "将公共消防基础设施（含消防站）和规划内的消防装备建设等列入固定资产投资计划，并督促落实", .require⟩
theorem cases_0495550ab552_11 : Cases norm_0495550ab552_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学校应当将消防安全知识纳入教学内容，至少确定一名熟悉消防知识的教师担任消防安全课教员，对学生开展有针对性的消防安全教育，每学年至少开展1次消防安全教育活动和组织1次应急疏散演练。 -/
def norm_0495550ab552_15 : Norm := ⟨"学校", "将消防安全知识纳入教学内容，至少确定一名熟悉消防知识的教师担任消防安全课教员，对学生开展有针对性的消防安全教育，每学年至少开展1次消防安全教育活动和组织1次应急疏散演练", .require⟩
theorem cases_0495550ab552_15 : Cases norm_0495550ab552_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　建筑消防设施施工安装单位应当按照核准的资质许可范围承接建筑消防工程，施工时按照规定配备建造师和工程技术人员。 -/
def norm_0495550ab552_27 : Norm := ⟨"建筑消防设施施工安装单位", "按照核准的资质许可范围承接建筑消防工程，施工时按照规定配备建造师和工程技术人员", .require⟩
theorem cases_0495550ab552_27 : Cases norm_0495550ab552_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当按照国家规定的消防站建设标准建立国家综合性消防救援队。 -/
def norm_0495550ab552_33 : Norm := ⟨"县级以上人民政府", "按照国家规定的消防站建设标准建立国家综合性消防救援队", .require⟩
theorem cases_0495550ab552_33 : Cases norm_0495550ab552_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上消防救援机构应当根据需要将单位组建的专职消防队纳入消防执勤序列。 -/
def norm_0495550ab552_35 : Norm := ⟨"县级以上消防救援机构", "根据需要将单位组建的专职消防队纳入消防执勤序列", .require⟩
theorem cases_0495550ab552_35 : Cases norm_0495550ab552_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当落实国家综合性消防救援队员、政府招收的消防队员的生活补助经费。 -/
def norm_0495550ab552_36 : Norm := ⟨"各级人民政府", "落实国家综合性消防救援队员、政府招收的消防队员的生活补助经费", .require⟩
theorem cases_0495550ab552_36 : Cases norm_0495550ab552_36 .aligned .opposed := obligation _ _

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
-/
/- 原文节选　第五条　县级以上人民政府应当加强对清洁生产工作的领导，将清洁生产纳入国民经济和社会发展规划以及环境保护、资源利用、产业发展和区域开发等专项规划，根据国家和省的产业政策、技术开发和推广政策，制定有利于实施清洁生产的政策措施，引导从事生产和服务活动的单位按照清洁生产的要求实施清洁生产。 -/
def norm_a63e96a1814e_5 : Norm := ⟨"县级以上人民政府", "加强对清洁生产工作的领导，将清洁生产纳入国民经济和社会发展规划以及环境保护、资源利用、产业发展和区域开发等专项规划，根据国家和省的产业政策、技术开发和推广政策，制定有利于实施清洁生产的政策措施，引导从事生产和服务活动的单位按照清洁生产的要求实施清洁生产", .require⟩
theorem cases_a63e96a1814e_5 : Cases norm_a63e96a1814e_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府有关行政主管部门应当加强清洁生产的宣传工作，对企业管理人员和技术人员进行清洁生产知识及技能的培训。 -/
def norm_a63e96a1814e_8 : Norm := ⟨"县级以上人民政府有关行政主管部门", "加强清洁生产的宣传工作，对企业管理人员和技术人员进行清洁生产知识及技能的培训", .require⟩
theorem cases_a63e96a1814e_8 : Cases norm_a63e96a1814e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当采取措施引导、鼓励公众购买和使用节能、节水、废物再生利用等有利于环境与资源保护的产品。 -/
def norm_a63e96a1814e_9 : Norm := ⟨"各级人民政府", "采取措施引导、鼓励公众购买和使用节能、节水、废物再生利用等有利于环境与资源保护的产品", .require⟩
theorem cases_a63e96a1814e_9 : Cases norm_a63e96a1814e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上工业经济等行政主管部门应当加强对清洁生产中介服务机构的指导监督，督促其规范执业、诚信服务。 -/
def norm_a63e96a1814e_11 : Norm := ⟨"县级以上工业经济等行政主管部门", "加强对清洁生产中介服务机构的指导监督，督促其规范执业、诚信服务", .require⟩
theorem cases_a63e96a1814e_11 : Cases norm_a63e96a1814e_11 .aligned .opposed := obligation _ _

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
-/
/- 原文节选　第三条　县级以上人民政府应当将渔业生产纳入国民经济和社会发展规划，加强渔业资源、渔业生态环境的保护和渔业基础设施建设，扶持规模化、特色化养殖，推广标准化、健康养殖技术，发展水产品加工，促进渔业产业化发展。 -/
def norm_2d2efe5c1d31_3 : Norm := ⟨"县级以上人民政府", "将渔业生产纳入国民经济和社会发展规划，加强渔业资源、渔业生态环境的保护和渔业基础设施建设，扶持规模化、特色化养殖，推广标准化、健康养殖技术，发展水产品加工，促进渔业产业化发展", .require⟩
theorem cases_2d2efe5c1d31_3 : Cases norm_2d2efe5c1d31_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当根据社会发展需要，按照统筹兼顾原则，依法把本行政区域内的江河、湖泊、水库（含电站库区水面）等水域纳入当地渔业发展规划。 -/
def norm_2d2efe5c1d31_4 : Norm := ⟨"县级以上人民政府", "根据社会发展需要，按照统筹兼顾原则，依法把本行政区域内的江河、湖泊、水库（含电站库区水面）等水域纳入当地渔业发展规划", .require⟩
theorem cases_2d2efe5c1d31_4 : Cases norm_2d2efe5c1d31_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当建立和完善渔业生产风险防范机制，加强风险预测和风险提示，鼓励渔业生产者参加互助保险、商业保险。 -/
def norm_2d2efe5c1d31_8 : Norm := ⟨"县级以上人民政府及其有关部门", "建立和完善渔业生产风险防范机制，加强风险预测和风险提示，鼓励渔业生产者参加互助保险、商业保险", .require⟩
theorem cases_2d2efe5c1d31_8 : Cases norm_2d2efe5c1d31_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府渔业行政主管部门应当根据渔业发展规划，确定用于养殖的水域、滩涂，报同级人民政府批准后向社会公布。 -/
def norm_2d2efe5c1d31_9 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "根据渔业发展规划，确定用于养殖的水域、滩涂，报同级人民政府批准后向社会公布", .require⟩
theorem cases_2d2efe5c1d31_9 : Cases norm_2d2efe5c1d31_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当支持农村集体经济组织、渔业合作经济组织和个人建立渔业养殖场。 -/
def norm_2d2efe5c1d31_13 : Norm := ⟨"县级以上人民政府", "支持农村集体经济组织、渔业合作经济组织和个人建立渔业养殖场", .require⟩
theorem cases_2d2efe5c1d31_13 : Cases norm_2d2efe5c1d31_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府渔业行政主管部门应当制定水产养殖档案管理制度。 -/
def norm_2d2efe5c1d31_15 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "制定水产养殖档案管理制度", .require⟩
theorem cases_2d2efe5c1d31_15 : Cases norm_2d2efe5c1d31_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府标准化行政主管部门应当会同安全生产监督、渔业等有关部门制定渔业船舶安全设施配备标准。 -/
def norm_2d2efe5c1d31_26 : Norm := ⟨"省人民政府标准化行政主管部门", "会同安全生产监督、渔业等有关部门制定渔业船舶安全设施配备标准", .require⟩
theorem cases_2d2efe5c1d31_26 : Cases norm_2d2efe5c1d31_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及其渔业行政主管部门应当加强水产种质资源、本省特有水生生物资源及其生存环境的保护和管理。 -/
def norm_2d2efe5c1d31_29 : Norm := ⟨"县级以上人民政府及其渔业行政主管部门", "加强水产种质资源、本省特有水生生物资源及其生存环境的保护和管理", .require⟩
theorem cases_2d2efe5c1d31_29 : Cases norm_2d2efe5c1d31_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当根据本行政区域内渔业资源和渔业生产的实际情况，依法确定并公布禁渔区、禁渔期。 -/
def norm_2d2efe5c1d31_32 : Norm := ⟨"县级以上人民政府", "根据本行政区域内渔业资源和渔业生产的实际情况，依法确定并公布禁渔区、禁渔期", .require⟩
theorem cases_2d2efe5c1d31_32 : Cases norm_2d2efe5c1d31_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府渔业行政主管部门应当加强水生生物产卵场、索饵场、越冬场、洄游通道等重要渔业水域的保护。 -/
def norm_2d2efe5c1d31_33 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "加强水生生物产卵场、索饵场、越冬场、洄游通道等重要渔业水域的保护", .require⟩
theorem cases_2d2efe5c1d31_33 : Cases norm_2d2efe5c1d31_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当加强对水产品质量安全监督管理工作的领导，并设置专项资金予以保障。 -/
def norm_2d2efe5c1d31_36 : Norm := ⟨"县级以上人民政府", "加强对水产品质量安全监督管理工作的领导，并设置专项资金予以保障", .require⟩
theorem cases_2d2efe5c1d31_36 : Cases norm_2d2efe5c1d31_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当加强对渔用药品、饲料管理的统筹协调，督促渔用药品、饲料管理部门及相关部门相互配合，共同做好渔用药品、饲料的质量和水产品质量安全的监督检查工作。 -/
def norm_2d2efe5c1d31_37 : Norm := ⟨"县级以上人民政府", "加强对渔用药品、饲料管理的统筹协调，督促渔用药品、饲料管理部门及相关部门相互配合，共同做好渔用药品、饲料的质量和水产品质量安全的监督检查工作", .require⟩
theorem cases_2d2efe5c1d31_37 : Cases norm_2d2efe5c1d31_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　水产品养殖企业应当建立水产品质量检验制度，保证水产品质量安全。 -/
def norm_2d2efe5c1d31_39 : Norm := ⟨"水产品养殖企业", "建立水产品质量检验制度，保证水产品质量安全", .require⟩
theorem cases_2d2efe5c1d31_39 : Cases norm_2d2efe5c1d31_39 .aligned .opposed := obligation _ _

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
-/
/- 原文节选　第六条　县级以上人民政府及有关单位应当支持和鼓励开展湿地保护科学技术研究开发和应用推广，加强专业技术人才引进和培养，加强湿地保护交流合作，提高湿地保护的科学技术水平。 -/
def norm_bef07a7c59a9_6 : Norm := ⟨"县级以上人民政府及有关单位", "支持和鼓励开展湿地保护科学技术研究开发和应用推广，加强专业技术人才引进和培养，加强湿地保护交流合作，提高湿地保护的科学技术水平", .require⟩
theorem cases_bef07a7c59a9_6 : Cases norm_bef07a7c59a9_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当建立湿地保护的激励机制，鼓励单位和个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动。 -/
def norm_bef07a7c59a9_8 : Norm := ⟨"县级以上人民政府", "建立湿地保护的激励机制，鼓励单位和个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动", .require⟩
theorem cases_bef07a7c59a9_8 : Cases norm_bef07a7c59a9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府自然资源主管部门应当会同省人民政府林业草原、水行政、住房城乡建设等有关部门定期开展全省湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查，建立健全统一的信息发布和共享机制。 -/
def norm_bef07a7c59a9_10 : Norm := ⟨"省人民政府自然资源主管部门", "会同省人民政府林业草原、水行政、住房城乡建设等有关部门定期开展全省湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查，建立健全统一的信息发布和共享机制", .require⟩
theorem cases_bef07a7c59a9_10 : Cases norm_bef07a7c59a9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府林业草原等主管部门应当将重要湿地、一般湿地边界范围矢量数据交同级人民政府自然资源主管部门纳入国土空间规划。 -/
def norm_bef07a7c59a9_14 : Norm := ⟨"县级以上人民政府林业草原等主管部门", "将重要湿地、一般湿地边界范围矢量数据交同级人民政府自然资源主管部门纳入国土空间规划", .require⟩
theorem cases_bef07a7c59a9_14 : Cases norm_bef07a7c59a9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府林业草原主管部门应当会同有关部门，依据本级国土空间规划和上一级湿地保护规划编制本行政区域内的湿地保护规划，并与国土空间规划“一张图”进行一致性核对，报同级人民政府批准后组织实施。 -/
def norm_bef07a7c59a9_16 : Norm := ⟨"县级以上人民政府林业草原主管部门", "会同有关部门，依据本级国土空间规划和上一级湿地保护规划编制本行政区域内的湿地保护规划，并与国土空间规划“一张图”进行一致性核对，报同级人民政府批准后组织实施", .require⟩
theorem cases_bef07a7c59a9_16 : Cases norm_bef07a7c59a9_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府林业草原主管部门应当按照监测技术规范开展省级重要湿地动态监测，依据监测数据对省级重要湿地生态状况进行评估，按照有关规定发布预警信息。 -/
def norm_bef07a7c59a9_20 : Norm := ⟨"省人民政府林业草原主管部门", "按照监测技术规范开展省级重要湿地动态监测，依据监测数据对省级重要湿地生态状况进行评估，按照有关规定发布预警信息", .require⟩
theorem cases_bef07a7c59a9_20 : Cases norm_bef07a7c59a9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府及水行政等主管部门应当加强对河流、湖泊范围内湿地的管理和保护，因地制宜采取水系连通、清淤疏浚、水源涵养与水土保持等治理修复措施，严格控制河流源头和蓄滞洪区、水土流失严重区等区域的湿地开发利用活动，减轻对湿地及其生物多样性的不利影响。 -/
def norm_bef07a7c59a9_23 : Norm := ⟨"各级人民政府及水行政等主管部门", "加强对河流、湖泊范围内湿地的管理和保护，因地制宜采取水系连通、清淤疏浚、水源涵养与水土保持等治理修复措施，严格控制河流源头和蓄滞洪区、水土流失严重区等区域的湿地开发利用活动，减轻对湿地及其生物多样性的不利影响", .require⟩
theorem cases_bef07a7c59a9_23 : Cases norm_bef07a7c59a9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府及住房城乡建设等主管部门应当加强对城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能。 -/
def norm_bef07a7c59a9_24 : Norm := ⟨"各级人民政府及住房城乡建设等主管部门", "加强对城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能", .require⟩
theorem cases_bef07a7c59a9_24 : Cases norm_bef07a7c59a9_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府应当按照事权划分原则加大对重要湿地保护的财政投入，加大对重要湿地所在地区的财政转移支付力度。 -/
def norm_bef07a7c59a9_31 : Norm := ⟨"省人民政府", "按照事权划分原则加大对重要湿地保护的财政投入，加大对重要湿地所在地区的财政转移支付力度", .require⟩
theorem cases_bef07a7c59a9_31 : Cases norm_bef07a7c59a9_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当建立健全人工湿地管护机制，加大对人工湿地的维护和修复，保障人工湿地功能可持续发挥。 -/
def norm_bef07a7c59a9_35 : Norm := ⟨"县级以上人民政府", "建立健全人工湿地管护机制，加大对人工湿地的维护和修复，保障人工湿地功能可持续发挥", .require⟩
theorem cases_bef07a7c59a9_35 : Cases norm_bef07a7c59a9_35 .aligned .opposed := obligation _ _

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
-/
/- 原文节选　第七条　昆明市人民政府应当按照划定的湖滨生态红线和湖泊生态黄线，确定生态保护核心区、生态保护缓冲区和绿色发展区。 -/
def norm_d6c95ee6fdca_7 : Norm := ⟨"昆明市人民政府", "按照划定的湖滨生态红线和湖泊生态黄线，确定生态保护核心区、生态保护缓冲区和绿色发展区", .require⟩
theorem cases_d6c95ee6fdca_7 : Cases norm_d6c95ee6fdca_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府及有关部门应当加强滇池保护的宣传教育工作，普及相关法律法规、政策和科学知识，引导公民、法人和非法人组织践行生态文明理念，自觉履行滇池保护义务，倡导绿色环保的生活方式和消费方式。 -/
def norm_d6c95ee6fdca_10 : Norm := ⟨"各级人民政府及有关部门", "加强滇池保护的宣传教育工作，普及相关法律法规、政策和科学知识，引导公民、法人和非法人组织践行生态文明理念，自觉履行滇池保护义务，倡导绿色环保的生活方式和消费方式", .require⟩
theorem cases_d6c95ee6fdca_10 : Cases norm_d6c95ee6fdca_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府及其有关部门应当依法公开滇池流域生态环境保护相关信息，完善公众参与程序，为公民、法人和非法人组织参与和监督滇池保护提供便利。 -/
def norm_d6c95ee6fdca_11 : Norm := ⟨"各级人民政府及其有关部门", "依法公开滇池流域生态环境保护相关信息，完善公众参与程序，为公民、法人和非法人组织参与和监督滇池保护提供便利", .require⟩
theorem cases_d6c95ee6fdca_11 : Cases norm_d6c95ee6fdca_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　昆明市生态环境主管部门应当会同昆明市滇池管理、水行政等主管部门建立健全滇池水环境质量和水污染物排放监测网络，开展日常监测工作，实现数据信息共享，并将监测结果及时报昆明市人民政府和省生态环境、水行政主管部门。 -/
def norm_d6c95ee6fdca_36 : Norm := ⟨"昆明市生态环境主管部门", "会同昆明市滇池管理、水行政等主管部门建立健全滇池水环境质量和水污染物排放监测网络，开展日常监测工作，实现数据信息共享，并将监测结果及时报昆明市人民政府和省生态环境、水行政主管部门", .require⟩
theorem cases_d6c95ee6fdca_36 : Cases norm_d6c95ee6fdca_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级生态环境主管部门应当加强入河排污口监督管理，开展入河排污口排查、整治，严格规范入河排污口设置审批，建立健全责任明晰、设置合理、管理规范的长效监督管理机制。 -/
def norm_d6c95ee6fdca_38 : Norm := ⟨"各级生态环境主管部门", "加强入河排污口监督管理，开展入河排污口排查、整治，严格规范入河排污口设置审批，建立健全责任明晰、设置合理、管理规范的长效监督管理机制", .require⟩
theorem cases_d6c95ee6fdca_38 : Cases norm_d6c95ee6fdca_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　有关县级人民政府应当加强入湖河道综合治理，采取截污、清淤、生态修复等措施，实现清污分流，改善水环境质量。 -/
def norm_d6c95ee6fdca_44 : Norm := ⟨"有关县级人民政府", "加强入湖河道综合治理，采取截污、清淤、生态修复等措施，实现清污分流，改善水环境质量", .require⟩
theorem cases_d6c95ee6fdca_44 : Cases norm_d6c95ee6fdca_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府及其有关部门应当建立健全突发事件监测预警机制，完善应急预案，确保滇池流域生态安全和水环境安全。 -/
def norm_d6c95ee6fdca_47 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全突发事件监测预警机制，完善应急预案，确保滇池流域生态安全和水环境安全", .require⟩
theorem cases_d6c95ee6fdca_47 : Cases norm_d6c95ee6fdca_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府应当加强湖库、入湖河道、滇池面山生态保护与修复。 -/
def norm_d6c95ee6fdca_58 : Norm := ⟨"县级以上人民政府", "加强湖库、入湖河道、滇池面山生态保护与修复", .require⟩
theorem cases_d6c95ee6fdca_58 : Cases norm_d6c95ee6fdca_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　各级人民政府应当加强对居民绿色消费的宣传教育，并采取有效措施，支持、引导居民绿色消费。 -/
def norm_d6c95ee6fdca_65 : Norm := ⟨"各级人民政府", "加强对居民绿色消费的宣传教育，并采取有效措施，支持、引导居民绿色消费", .require⟩
theorem cases_d6c95ee6fdca_65 : Cases norm_d6c95ee6fdca_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　县级以上人民政府应当将滇池保护工作纳入国民经济和社会发展规划，将保护和管理经费按照财政事权和支出责任划分原则列入本级财政预算，加大财政转移支付力度，建立健全长期稳定的保护投入机制。 -/
def norm_d6c95ee6fdca_66 : Norm := ⟨"县级以上人民政府", "将滇池保护工作纳入国民经济和社会发展规划，将保护和管理经费按照财政事权和支出责任划分原则列入本级财政预算，加大财政转移支付力度，建立健全长期稳定的保护投入机制", .require⟩
theorem cases_d6c95ee6fdca_66 : Cases norm_d6c95ee6fdca_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　县级以上人民政府应当建立健全滇池流域生态产品价值实现机制、生态保护补偿制度，健全生态环境质量监测评价、生态补偿、考核奖惩等机制。 -/
def norm_d6c95ee6fdca_69 : Norm := ⟨"县级以上人民政府", "建立健全滇池流域生态产品价值实现机制、生态保护补偿制度，健全生态环境质量监测评价、生态补偿、考核奖惩等机制", .require⟩
theorem cases_d6c95ee6fdca_69 : Cases norm_d6c95ee6fdca_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　昆明市生态环境主管部门应当会同有关部门开展流域污染源普查工作，建立健全重点污染源档案、污染源信息数据库和环境统计平台。 -/
def norm_d6c95ee6fdca_73 : Norm := ⟨"昆明市生态环境主管部门", "会同有关部门开展流域污染源普查工作，建立健全重点污染源档案、污染源信息数据库和环境统计平台", .require⟩
theorem cases_d6c95ee6fdca_73 : Cases norm_d6c95ee6fdca_73 .aligned .opposed := obligation _ _

/- 原文节选　第八十七条　昆明市人民政府应当根据本条例制定具体实施措施。 -/
def norm_d6c95ee6fdca_87 : Norm := ⟨"昆明市人民政府", "根据本条例制定具体实施措施", .require⟩
theorem cases_d6c95ee6fdca_87 : Cases norm_d6c95ee6fdca_87 .aligned .opposed := obligation _ _

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
-/
/- 原文节选　第五条　省人民政府应当加强对澄江化石地保护工作的领导，并按照规定对澄江化石地保护工作给予必要的资金支持。 -/
def norm_f3783eef4937_5 : Norm := ⟨"省人民政府", "加强对澄江化石地保护工作的领导，并按照规定对澄江化石地保护工作给予必要的资金支持", .require⟩
theorem cases_f3783eef4937_5 : Cases norm_f3783eef4937_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　澄江化石地管理机构应当建立澄江化石地保护监测制度，对澄江化石地保护规划实施和资源的保护状况进行监测，并将监测情况报省国土资源、住房城乡建设行政部门备案。 -/
def norm_f3783eef4937_10 : Norm := ⟨"澄江化石地管理机构", "建立澄江化石地保护监测制度，对澄江化石地保护规划实施和资源的保护状况进行监测，并将监测情况报省国土资源、住房城乡建设行政部门备案", .require⟩
theorem cases_f3783eef4937_10 : Cases norm_f3783eef4937_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　澄江化石地管理机构应当建立边界重要拐点坐标系统，根据划定的保护范围设置界桩和标识。 -/
def norm_f3783eef4937_11 : Norm := ⟨"澄江化石地管理机构", "建立边界重要拐点坐标系统，根据划定的保护范围设置界桩和标识", .require⟩
theorem cases_f3783eef4937_11 : Cases norm_f3783eef4937_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　澄江化石地管理机构应当组织对保护范围内的澄江化石层位分布进行详细勘查或者根据科学研究机构、高等院校等单位的研究成果，确定并公布已发掘化石层位点和潜在化石发掘点。 -/
def norm_f3783eef4937_13 : Norm := ⟨"澄江化石地管理机构", "组织对保护范围内的澄江化石层位分布进行详细勘查或者根据科学研究机构、高等院校等单位的研究成果，确定并公布已发掘化石层位点和潜在化石发掘点", .require⟩
theorem cases_f3783eef4937_13 : Cases norm_f3783eef4937_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　澄江化石地管理机构应当建立澄江化石地质遗迹和地质景观信息库，公示相关信息，并检查澄江化石地质遗迹和地质景观的保护状况，完善保护管理措施。 -/
def norm_f3783eef4937_14 : Norm := ⟨"澄江化石地管理机构", "建立澄江化石地质遗迹和地质景观信息库，公示相关信息，并检查澄江化石地质遗迹和地质景观的保护状况，完善保护管理措施", .require⟩
theorem cases_f3783eef4937_14 : Cases norm_f3783eef4937_14 .aligned .opposed := obligation _ _

end LocalLaw.Duty

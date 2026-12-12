import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
-/
/- 原文节选　第十二条　知识产权相关管理部门应当会同有关部门引导高等院校、科研机构、企业等建立健全知识产权管理制度，落实知识产权管理规范。 -/
def norm_e20ebd3c05f8_12 : Norm := ⟨"知识产权相关管理部门", "会同有关部门引导高等院校、科研机构、企业等建立健全知识产权管理制度，落实知识产权管理规范", .require⟩
theorem cases_e20ebd3c05f8_12 : Cases norm_e20ebd3c05f8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市知识产权部门应当推动专利快速审查机制建设，按照有关规定，为国家重点发展产业和本市战略性新兴产业等提供专利申请和确权的快速通道。 -/
def norm_e20ebd3c05f8_13 : Norm := ⟨"市知识产权部门", "推动专利快速审查机制建设，按照有关规定，为国家重点发展产业和本市战略性新兴产业等提供专利申请和确权的快速通道", .require⟩
theorem cases_e20ebd3c05f8_13 : Cases norm_e20ebd3c05f8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级机关应当将计算机软件购置经费纳入财政预算，对通用软件实行政府集中采购。 -/
def norm_e20ebd3c05f8_17 : Norm := ⟨"各级机关", "将计算机软件购置经费纳入财政预算，对通用软件实行政府集中采购", .require⟩
theorem cases_e20ebd3c05f8_17 : Cases norm_e20ebd3c05f8_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市知识产权部门应当建立健全本市重点商标保护名录制度，将在本市享有较高知名度、具有较大市场影响力、容易被侵权假冒的注册商标纳入重点保护范围。 -/
def norm_e20ebd3c05f8_21 : Norm := ⟨"市知识产权部门", "建立健全本市重点商标保护名录制度，将在本市享有较高知名度、具有较大市场影响力、容易被侵权假冒的注册商标纳入重点保护范围", .require⟩
theorem cases_e20ebd3c05f8_21 : Cases norm_e20ebd3c05f8_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　电子商务平台经营者应当建立知识产权内部管理机制和侵权快速反应机制，及时处理相关知识产权纠纷，维护电子商务领域知识产权权利人的合法权益。 -/
def norm_e20ebd3c05f8_40 : Norm := ⟨"电子商务平台经营者", "建立知识产权内部管理机制和侵权快速反应机制，及时处理相关知识产权纠纷，维护电子商务领域知识产权权利人的合法权益", .require⟩
theorem cases_e20ebd3c05f8_40 : Cases norm_e20ebd3c05f8_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　知识产权相关管理部门应当加强与电子商务平台经营者、行业组织、社会专业机构等合作，借助大数据、人工智能和区块链等数字新技术，在涉案线索和信息核查、重点商品流向追踪、重点作品网络传播、知识产权流转、侵权监测与识别、取证存证和在线纠纷解决等方面，推动知识产权治理创新。 -/
def norm_e20ebd3c05f8_45 : Norm := ⟨"知识产权相关管理部门", "加强与电子商务平台经营者、行业组织、社会专业机构等合作，借助大数据、人工智能和区块链等数字新技术，在涉案线索和信息核查、重点商品流向追踪、重点作品网络传播、知识产权流转、侵权监测与识别、取证存证和在线纠纷解决等方面，推动知识产权治理创新", .require⟩
theorem cases_e20ebd3c05f8_45 : Cases norm_e20ebd3c05f8_45 .aligned .opposed := obligation _ _

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
-/
/- 原文节选　第四条　市和区人民政府应当设立社会信用体系建设议事协调机构，将社会信用体系建设纳入国民经济和社会发展规划，统筹推进本行政区域社会信用体系建设工作。 -/
def norm_a75a1106ebe2_4 : Norm := ⟨"市和区人民政府", "设立社会信用体系建设议事协调机构，将社会信用体系建设纳入国民经济和社会发展规划，统筹推进本行政区域社会信用体系建设工作", .require⟩
theorem cases_a75a1106ebe2_4 : Cases norm_a75a1106ebe2_4 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市社会信用管理部门应当与司法机关、中央驻沪单位等加强沟通与协作，推动市公共信用信息服务平台与金融信用信息基础数据库等相关信用信息系统的开放合作，与本市网上政务大厅、事中事后综合监管平台、企业信用信息公示系统等信息系统的互通共享，满足社会应用需求。 -/
def norm_a75a1106ebe2_16 : Norm := ⟨"市社会信用管理部门", "与司法机关、中央驻沪单位等加强沟通与协作，推动市公共信用信息服务平台与金融信用信息基础数据库等相关信用信息系统的开放合作，与本市网上政务大厅、事中事后综合监管平台、企业信用信息公示系统等信息系统的互通共享，满足社会应用需求", .require⟩
theorem cases_a75a1106ebe2_16 : Cases norm_a75a1106ebe2_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市社会信用管理部门应当依照法律法规和国家有关规定，编制应用清单，列明联合激励和惩戒的具体事项、实施对象、实施手段、实施主体、实施依据等内容，并向社会公布。 -/
def norm_a75a1106ebe2_22 : Norm := ⟨"市社会信用管理部门", "依照法律法规和国家有关规定，编制应用清单，列明联合激励和惩戒的具体事项、实施对象、实施手段、实施主体、实施依据等内容，并向社会公布", .require⟩
theorem cases_a75a1106ebe2_22 : Cases norm_a75a1106ebe2_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　本市各行业协会应当加强行业信用管理建设，鼓励行业协会与信用服务机构合作，开展信用等级分类和信用评价，依据协会章程对守信主体采取重点推荐、提升会员级别等激励措施，对失信主体采取业内警告、通报批评、降低会员级别、取消会员资格等惩戒措施。 -/
def norm_a75a1106ebe2_27 : Norm := ⟨"本市各行业协会", "加强行业信用管理建设，鼓励行业协会与信用服务机构合作，开展信用等级分类和信用评价，依据协会章程对守信主体采取重点推荐、提升会员级别等激励措施，对失信主体采取业内警告、通报批评、降低会员级别、取消会员资格等惩戒措施", .require⟩
theorem cases_a75a1106ebe2_27 : Cases norm_a75a1106ebe2_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府有关部门应当制定相关政策，规范和支持信用服务机构发展，支持信用服务机构积极参与国际合作，增强信用服务机构的国际影响力。 -/
def norm_a75a1106ebe2_39 : Norm := ⟨"市人民政府有关部门", "制定相关政策，规范和支持信用服务机构发展，支持信用服务机构积极参与国际合作，增强信用服务机构的国际影响力", .require⟩
theorem cases_a75a1106ebe2_39 : Cases norm_a75a1106ebe2_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　信用行业协会应当加强行业自律管理，组织制定并推行行业规范，编制行业统计报告，开展宣传培训、政策建议以及行业信息发布等，提升行业服务能力和公信力。 -/
def norm_a75a1106ebe2_43 : Norm := ⟨"信用行业协会", "加强行业自律管理，组织制定并推行行业规范，编制行业统计报告，开展宣传培训、政策建议以及行业信息发布等，提升行业服务能力和公信力", .require⟩
theorem cases_a75a1106ebe2_43 : Cases norm_a75a1106ebe2_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　本市各级国家机关应当健全权力运行制约和监督体系，加强自身信用建设和对本单位工作人员的守信教育，建立国家机关工作人员信用档案制度。 -/
def norm_a75a1106ebe2_45 : Norm := ⟨"本市各级国家机关", "健全权力运行制约和监督体系，加强自身信用建设和对本单位工作人员的守信教育，建立国家机关工作人员信用档案制度", .require⟩
theorem cases_a75a1106ebe2_45 : Cases norm_a75a1106ebe2_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　本市有关部门应当结合精神文明、道德模范的评选和各行业的诚信创建活动,树立诚信典范,弘扬诚实守信的传统文化和现代契约精神。 -/
def norm_a75a1106ebe2_48 : Norm := ⟨"本市有关部门", "结合精神文明、道德模范的评选和各行业的诚信创建活动,树立诚信典范,弘扬诚实守信的传统文化和现代契约精神", .require⟩
theorem cases_a75a1106ebe2_48 : Cases norm_a75a1106ebe2_48 .aligned .opposed := obligation _ _

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
-/
/- 原文节选　第八条　各级人民政府及其社会救助管理部门应当通过各种形式，开展社会救助法律、法规、规章和政策的宣传。 -/
def norm_f63336d1b683_8 : Norm := ⟨"各级人民政府及其社会救助管理部门", "通过各种形式，开展社会救助法律、法规、规章和政策的宣传", .require⟩
theorem cases_f63336d1b683_8 : Cases norm_f63336d1b683_8 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　社会救助管理部门及相关机构应当建立社会力量参与社会救助的机制和渠道，做好信息发布、政策咨询、业务指导、项目指引、公益服务记录等工作，为社会力量参与社会救助创造条件、提供便利。 -/
def norm_f63336d1b683_41 : Norm := ⟨"社会救助管理部门及相关机构", "建立社会力量参与社会救助的机制和渠道，做好信息发布、政策咨询、业务指导、项目指引、公益服务记录等工作，为社会力量参与社会救助创造条件、提供便利", .require⟩
theorem cases_f63336d1b683_41 : Cases norm_f63336d1b683_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　社会救助工作人员应当依法落实各项社会救助政策，公平公正实施社会救助，主动接受社会监督。 -/
def norm_f63336d1b683_51 : Norm := ⟨"社会救助工作人员", "依法落实各项社会救助政策，公平公正实施社会救助，主动接受社会监督", .require⟩
theorem cases_f63336d1b683_51 : Cases norm_f63336d1b683_51 .aligned .opposed := obligation _ _

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
-/
/- 原文节选　第五条　各级人民政府应当加强对社会治安综合治理工作的领导，建立健全社会治安综合治理工作机构，并将社会治安综合治理工作经费列入本级财政预算。 -/
def norm_b665fd80fd95_5 : Norm := ⟨"各级人民政府", "加强对社会治安综合治理工作的领导，建立健全社会治安综合治理工作机构，并将社会治安综合治理工作经费列入本级财政预算", .require⟩
theorem cases_b665fd80fd95_5 : Cases norm_b665fd80fd95_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各综治委成员单位应当根据综治委的工作部署，制定工作计划并组织实施，建立健全各项工作制度，在各自职责范围内，依法履行社会治安综合治理的各项职责，落实内部安全防范和教育管理措施，参与所在地区社会治安综合治理工作。 -/
def norm_b665fd80fd95_11 : Norm := ⟨"各综治委成员单位", "根据综治委的工作部署，制定工作计划并组织实施，建立健全各项工作制度，在各自职责范围内，依法履行社会治安综合治理的各项职责，落实内部安全防范和教育管理措施，参与所在地区社会治安综合治理工作", .require⟩
theorem cases_b665fd80fd95_11 : Cases norm_b665fd80fd95_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当把社会治安技术防范体系建设纳入城乡建设规划，推广运用技术防范设施设备，完善社会治安技术防范网络。 -/
def norm_b665fd80fd95_18 : Norm := ⟨"各级人民政府", "把社会治安技术防范体系建设纳入城乡建设规划，推广运用技术防范设施设备，完善社会治安技术防范网络", .require⟩
theorem cases_b665fd80fd95_18 : Cases norm_b665fd80fd95_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当建立公共应急体系，完善公共突发事件预警机制，制定应急预案，依法、稳妥处置各类公共突发事件，维护社会稳定。 -/
def norm_b665fd80fd95_22 : Norm := ⟨"各级人民政府", "建立公共应急体系，完善公共突发事件预警机制，制定应急预案，依法、稳妥处置各类公共突发事件，维护社会稳定", .require⟩
theorem cases_b665fd80fd95_22 : Cases norm_b665fd80fd95_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当制定相应的政策和目标要求，营造有利于青少年健康成长的社会环境，维护青少年的合法权益。 -/
def norm_b665fd80fd95_29 : Norm := ⟨"各级人民政府", "制定相应的政策和目标要求，营造有利于青少年健康成长的社会环境，维护青少年的合法权益", .require⟩
theorem cases_b665fd80fd95_29 : Cases norm_b665fd80fd95_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当将社会治安综合治理相关法律法规的宣传纳入法制宣传教育规划。 -/
def norm_b665fd80fd95_30 : Norm := ⟨"各级人民政府", "将社会治安综合治理相关法律法规的宣传纳入法制宣传教育规划", .require⟩
theorem cases_b665fd80fd95_30 : Cases norm_b665fd80fd95_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各类保安组织应当接受公安机关的指导和管理，完善岗位职责要求，加强技能培训，协助维护社会治安秩序。 -/
def norm_b665fd80fd95_33 : Norm := ⟨"各类保安组织", "接受公安机关的指导和管理，完善岗位职责要求，加强技能培训，协助维护社会治安秩序", .require⟩
theorem cases_b665fd80fd95_33 : Cases norm_b665fd80fd95_33 .aligned .opposed := obligation _ _

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
-/
/- 原文节选　第十一条　市文化行政部门应当制定社区公共文化服务规范和标准。 -/
def norm_4634fbdddd88_11 : Norm := ⟨"市文化行政部门", "制定社区公共文化服务规范和标准", .require⟩
theorem cases_4634fbdddd88_11 : Cases norm_4634fbdddd88_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府及其文化等有关行政部门应当加强社区公共文化服务人员队伍建设。 -/
def norm_4634fbdddd88_24 : Norm := ⟨"各级人民政府及其文化等有关行政部门", "加强社区公共文化服务人员队伍建设", .require⟩
theorem cases_4634fbdddd88_24 : Cases norm_4634fbdddd88_24 .aligned .opposed := obligation _ _

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
-/
/- 原文节选　第十一条　国家机关和有关单位应当组织公务员及其他工作人员接受禁毒形势与任务等教育培训。 -/
def norm_65323869b786_11 : Norm := ⟨"国家机关和有关单位", "组织公务员及其他工作人员接受禁毒形势与任务等教育培训", .require⟩
theorem cases_65323869b786_11 : Cases norm_65323869b786_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公安机关应当建立健全毒品日常查缉机制，在交通要道、口岸和机场、车站、码头以及其他重点区域，对来往人员、物品、货物以及交通工具等进行毒品和易制毒化学品检查，海关、民航、铁路、交通等部门依法予以配合。 -/
def norm_65323869b786_22 : Norm := ⟨"公安机关", "建立健全毒品日常查缉机制，在交通要道、口岸和机场、车站、码头以及其他重点区域，对来往人员、物品、货物以及交通工具等进行毒品和易制毒化学品检查，海关、民航、铁路、交通等部门依法予以配合", .require⟩
theorem cases_65323869b786_22 : Cases norm_65323869b786_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得制作、发布、传播、转载、链接包括吸毒、制毒、贩毒的方法、技术、工艺、经验、工具等在内的任何涉毒违法有害信息。 -/
def norm_65323869b786_26 : Norm := ⟨"任何单位和个人", "制作、发布、传播、转载、链接包括吸毒、制毒、贩毒的方法、技术、工艺、经验、工具等在内的任何涉毒违法有害信息", .forbid⟩
theorem cases_65323869b786_26 : Cases norm_65323869b786_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　禁毒委员会应当根据实际情况，确定毒品问题重点整治地区和单位，明确整治要求。 -/
def norm_65323869b786_28 : Norm := ⟨"禁毒委员会", "根据实际情况，确定毒品问题重点整治地区和单位，明确整治要求", .require⟩
theorem cases_65323869b786_28 : Cases norm_65323869b786_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当根据禁毒工作需要，保障禁毒宣传教育、禁毒执法、戒毒康复、禁毒科研、设施建设、队伍建设、表彰奖励等经费支出。 -/
def norm_65323869b786_43 : Norm := ⟨"各级人民政府", "根据禁毒工作需要，保障禁毒宣传教育、禁毒执法、戒毒康复、禁毒科研、设施建设、队伍建设、表彰奖励等经费支出", .require⟩
theorem cases_65323869b786_43 : Cases norm_65323869b786_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市禁毒委员会应当推进大数据、人工智能、云计算等信息技术在禁毒工作中的应用，提升禁毒工作信息化、智能化水平。 -/
def norm_65323869b786_45 : Norm := ⟨"市禁毒委员会", "推进大数据、人工智能、云计算等信息技术在禁毒工作中的应用，提升禁毒工作信息化、智能化水平", .require⟩
theorem cases_65323869b786_45 : Cases norm_65323869b786_45 .aligned .opposed := obligation _ _

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
-/
/- 原文节选　第六条　市人民政府应当按照乡村振兴战略部署，根据农业、林业发展的需要，制定本市种业发展规划，并组织实施。 -/
def norm_9e25e61ea8fc_6 : Norm := ⟨"市人民政府", "按照乡村振兴战略部署，根据农业、林业发展的需要，制定本市种业发展规划，并组织实施", .require⟩
theorem cases_9e25e61ea8fc_6 : Cases norm_9e25e61ea8fc_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得侵占和破坏种质资源。 -/
def norm_9e25e61ea8fc_16 : Norm := ⟨"任何单位和个人", "侵占和破坏种质资源", .forbid⟩
theorem cases_9e25e61ea8fc_16 : Cases norm_9e25e61ea8fc_16 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　种子生产经营者应当按照规定建立和保存生产经营档案，记录种子来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容，并保证可追溯。 -/
def norm_9e25e61ea8fc_32 : Norm := ⟨"种子生产经营者", "按照规定建立和保存生产经营档案，记录种子来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容，并保证可追溯", .require⟩
theorem cases_9e25e61ea8fc_32 : Cases norm_9e25e61ea8fc_32 .aligned .opposed := obligation _ _

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
-/
/- 原文节选　第十四条　医疗卫生机构应当根据本单位工作特点以及业务特长，通过健康讲座、宣传栏、网络媒体等方式，开展疾病防治和健康生活等方面的知识普及，推动面向公众的卫生健康科普。 -/
def norm_0001d21d3106_14 : Norm := ⟨"医疗卫生机构", "根据本单位工作特点以及业务特长，通过健康讲座、宣传栏、网络媒体等方式，开展疾病防治和健康生活等方面的知识普及，推动面向公众的卫生健康科普", .require⟩
theorem cases_0001d21d3106_14 : Cases norm_0001d21d3106_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　企业应当结合本单位技术创新和职工技能培训组织开展科普活动，重点普及与其生产经营、生态环保、职业健康、安全防护等有关的科技知识。 -/
def norm_0001d21d3106_15 : Norm := ⟨"企业", "结合本单位技术创新和职工技能培训组织开展科普活动，重点普及与其生产经营、生态环保、职业健康、安全防护等有关的科技知识", .require⟩
theorem cases_0001d21d3106_15 : Cases norm_0001d21d3106_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市科技部门应当开展科普资源调查，建设本区域科普资源库，将科普资源种类、数量、内容、分布等情况进行汇总，并实行动态管理。 -/
def norm_0001d21d3106_22 : Norm := ⟨"市科技部门", "开展科普资源调查，建设本区域科普资源库，将科普资源种类、数量、内容、分布等情况进行汇总，并实行动态管理", .require⟩
theorem cases_0001d21d3106_22 : Cases norm_0001d21d3106_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　科技人员应当积极参与和支持科普活动。 -/
def norm_0001d21d3106_35 : Norm := ⟨"科技人员", "积极参与和支持科普活动", .require⟩
theorem cases_0001d21d3106_35 : Cases norm_0001d21d3106_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市科技部门应当会同相关部门建立科普评估制度，完善科普评估指标体系，构建科普监测工作网络，定期对市民的科学素质进行测评，对科普场馆运行情况、科普项目和重大科普活动的开展情况进行考核、评估。 -/
def norm_0001d21d3106_42 : Norm := ⟨"市科技部门", "会同相关部门建立科普评估制度，完善科普评估指标体系，构建科普监测工作网络，定期对市民的科学素质进行测评，对科普场馆运行情况、科普项目和重大科普活动的开展情况进行考核、评估", .require⟩
theorem cases_0001d21d3106_42 : Cases norm_0001d21d3106_42 .aligned .opposed := obligation _ _

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
-/
/- 原文节选　第八条　市人民政府及其相关部门应当加强统筹协调，推动目标导向和自由探索相结合，围绕基础前沿领域和经济社会发展需求，凝练重大科学问题，强化前瞻性、战略性、系统性、带动性基础研究布局。 -/
def norm_c4b09f2502ad_8 : Norm := ⟨"市人民政府及其相关部门", "加强统筹协调，推动目标导向和自由探索相结合，围绕基础前沿领域和经济社会发展需求，凝练重大科学问题，强化前瞻性、战略性、系统性、带动性基础研究布局", .require⟩
theorem cases_c4b09f2502ad_8 : Cases norm_c4b09f2502ad_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立稳定支持和竞争性支持相结合的基础研究投入机制，逐步提高基础研究经费投入水平。 -/
def norm_c4b09f2502ad_9 : Norm := ⟨"市人民政府", "建立稳定支持和竞争性支持相结合的基础研究投入机制，逐步提高基础研究经费投入水平", .require⟩
theorem cases_c4b09f2502ad_9 : Cases norm_c4b09f2502ad_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　使用财政性资金设立的科学技术研究开发机构和高等学校应当按照规定对完成、转化科技成果做出重要贡献的人员给予奖励。 -/
def norm_c4b09f2502ad_14 : Norm := ⟨"使用财政性资金设立的科学技术研究开发机构和高等学校", "按照规定对完成、转化科技成果做出重要贡献的人员给予奖励", .require⟩
theorem cases_c4b09f2502ad_14 : Cases norm_c4b09f2502ad_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　使用财政性资金设立的科学技术研究开发机构应当建立现代院所制度，按照国家及本市相关规定落实选人用人、科研立项、成果转化、薪酬分配等方面的自主权。 -/
def norm_c4b09f2502ad_23 : Norm := ⟨"使用财政性资金设立的科学技术研究开发机构", "建立现代院所制度，按照国家及本市相关规定落实选人用人、科研立项、成果转化、薪酬分配等方面的自主权", .require⟩
theorem cases_c4b09f2502ad_23 : Cases norm_c4b09f2502ad_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府及其相关部门应当制定措施，加强前瞻性、针对性、储备性重大科技基础设施的谋划布局，支持重大科技基础设施的建设发展。 -/
def norm_c4b09f2502ad_38 : Norm := ⟨"市人民政府及其相关部门", "制定措施，加强前瞻性、针对性、储备性重大科技基础设施的谋划布局，支持重大科技基础设施的建设发展", .require⟩
theorem cases_c4b09f2502ad_38 : Cases norm_c4b09f2502ad_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市科技行政部门应当会同相关部门定期开展科学技术基础条件资源调查，建立科技报告制度，及时向社会公布科学技术资源的分布、使用情况，为各类创新主体提供科学技术资源信息查询、推介等服务。 -/
def norm_c4b09f2502ad_39 : Norm := ⟨"市科技行政部门", "会同相关部门定期开展科学技术基础条件资源调查，建立科技报告制度，及时向社会公布科学技术资源的分布、使用情况，为各类创新主体提供科学技术资源信息查询、推介等服务", .require⟩
theorem cases_c4b09f2502ad_39 : Cases norm_c4b09f2502ad_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当建立科技战略决策咨询机制，推进高水平科技智库建设，为政府科技战略决策提供服务。 -/
def norm_c4b09f2502ad_40 : Norm := ⟨"市人民政府", "建立科技战略决策咨询机制，推进高水平科技智库建设，为政府科技战略决策提供服务", .require⟩
theorem cases_c4b09f2502ad_40 : Cases norm_c4b09f2502ad_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市科技行政部门应当按照国家和本市有关规定，将科学技术活动信用信息向本市公共信用信息平台归集。 -/
def norm_c4b09f2502ad_42 : Norm := ⟨"市科技行政部门", "按照国家和本市有关规定，将科学技术活动信用信息向本市公共信用信息平台归集", .require⟩
theorem cases_c4b09f2502ad_42 : Cases norm_c4b09f2502ad_42 .aligned .opposed := obligation _ _

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
-/
/- 原文节选　第十四条　农村集体经济组织应当依法发包耕地，监督承包方依照承包合同约定的用途合理利用和保护耕地。 -/
def norm_184b7bdb6999_14 : Norm := ⟨"农村集体经济组织", "依法发包耕地，监督承包方依照承包合同约定的用途合理利用和保护耕地", .require⟩
theorem cases_184b7bdb6999_14 : Cases norm_184b7bdb6999_14 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　粮食物资储备部门应当会同发展改革等部门，推动粮食储存、加工、配送、供应等经营者通过功能整合等方式建设粮食应急保障中心，提高本行政区域内粮食应急保障效能。 -/
def norm_184b7bdb6999_44 : Norm := ⟨"粮食物资储备部门", "会同发展改革等部门，推动粮食储存、加工、配送、供应等经营者通过功能整合等方式建设粮食应急保障中心，提高本行政区域内粮食应急保障效能", .require⟩
theorem cases_184b7bdb6999_44 : Cases norm_184b7bdb6999_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　餐饮服务经营者应当建立健全食材采购、储存管理、加工制作、就餐服务等各环节管理制度、服务流程和操作规范，制定、实施反浪费措施。 -/
def norm_184b7bdb6999_53 : Norm := ⟨"餐饮服务经营者", "建立健全食材采购、储存管理、加工制作、就餐服务等各环节管理制度、服务流程和操作规范，制定、实施反浪费措施", .require⟩
theorem cases_184b7bdb6999_53 : Cases norm_184b7bdb6999_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　粮食物资储备部门应当依托粮食信息管理平台，对政府粮食储备品种、数量、质量、仓储保管状况等，实施全过程监管，及时识别、预警、处置粮食储备安全风险，确保政府粮食储备安全。 -/
def norm_184b7bdb6999_57 : Norm := ⟨"粮食物资储备部门", "依托粮食信息管理平台，对政府粮食储备品种、数量、质量、仓储保管状况等，实施全过程监管，及时识别、预警、处置粮食储备安全风险，确保政府粮食储备安全", .require⟩
theorem cases_184b7bdb6999_57 : Cases norm_184b7bdb6999_57 .aligned .opposed := obligation _ _

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
-/
/- 原文节选　第八条　各级人民政府及其有关部门应当组织医疗机构和专业人员开展精神卫生宣传活动，鼓励和支持各类团体和社会组织普及精神卫生知识，引导公众关注心理健康，提高公众对精神障碍的认知和预防能力。 -/
def norm_fa1fa3a5574d_8 : Norm := ⟨"各级人民政府及其有关部门", "组织医疗机构和专业人员开展精神卫生宣传活动，鼓励和支持各类团体和社会组织普及精神卫生知识，引导公众关注心理健康，提高公众对精神障碍的认知和预防能力", .require⟩
theorem cases_fa1fa3a5574d_8 : Cases norm_fa1fa3a5574d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　教育部门应当会同卫生计生部门将学生心理健康教育纳入学校整体教育工作，开展学生心理问题和精神障碍的评估和干预。 -/
def norm_fa1fa3a5574d_17 : Norm := ⟨"教育部门", "会同卫生计生部门将学生心理健康教育纳入学校整体教育工作，开展学生心理问题和精神障碍的评估和干预", .require⟩
theorem cases_fa1fa3a5574d_17 : Cases norm_fa1fa3a5574d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　用人单位应当创造有益于职工身心健康的工作环境，关注职工的心理健康，对处于职业发展特定时期或者在易引发心理健康问题的特殊岗位工作的职工，组织社会力量和专业心理咨询人员，有针对性地开展心理健康教育和服务。 -/
def norm_fa1fa3a5574d_18 : Norm := ⟨"用人单位", "创造有益于职工身心健康的工作环境，关注职工的心理健康，对处于职业发展特定时期或者在易引发心理健康问题的特殊岗位工作的职工，组织社会力量和专业心理咨询人员，有针对性地开展心理健康教育和服务", .require⟩
theorem cases_fa1fa3a5574d_18 : Cases norm_fa1fa3a5574d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市卫生计生部门应当设立心理危机干预服务平台，组织开展心理危机干预的服务、监测、教育、培训、技术研究和评估等工作，并为公安、民政、司法行政、教育等行政部门和工会、共产主义青年团、妇女联合会、红十字会等团体以及慈善组织、志愿者组织等社会组织开展相关工作提供技术支持。 -/
def norm_fa1fa3a5574d_19 : Norm := ⟨"市卫生计生部门", "设立心理危机干预服务平台，组织开展心理危机干预的服务、监测、教育、培训、技术研究和评估等工作，并为公安、民政、司法行政、教育等行政部门和工会、共产主义青年团、妇女联合会、红十字会等团体以及慈善组织、志愿者组织等社会组织开展相关工作提供技术支持", .require⟩
theorem cases_fa1fa3a5574d_19 : Cases norm_fa1fa3a5574d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府及其有关部门应当建立心理危机干预应急处置的协调机制，将心理危机干预列入突发事件应急预案，组建应急处置队伍，开展心理危机干预应急处置工作。 -/
def norm_fa1fa3a5574d_20 : Norm := ⟨"各级人民政府及其有关部门", "建立心理危机干预应急处置的协调机制，将心理危机干预列入突发事件应急预案，组建应急处置队伍，开展心理危机干预应急处置工作", .require⟩
theorem cases_fa1fa3a5574d_20 : Cases norm_fa1fa3a5574d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　心理咨询机构应当建立健全内部管理制度，加强自律，依法开展心理咨询服务。 -/
def norm_fa1fa3a5574d_25 : Norm := ⟨"心理咨询机构", "建立健全内部管理制度，加强自律，依法开展心理咨询服务", .require⟩
theorem cases_fa1fa3a5574d_25 : Cases norm_fa1fa3a5574d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　卫生计生部门应当规范和促进心理咨询行业协会建设，指导行业协会开展工作。 -/
def norm_fa1fa3a5574d_27 : Norm := ⟨"卫生计生部门", "规范和促进心理咨询行业协会建设，指导行业协会开展工作", .require⟩
theorem cases_fa1fa3a5574d_27 : Cases norm_fa1fa3a5574d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　卫生计生部门应当对心理咨询机构提供心理咨询服务进行业务指导，加强监督检查，定期公布检查结果，并根据检查结果实施分类管理。 -/
def norm_fa1fa3a5574d_28 : Norm := ⟨"卫生计生部门", "对心理咨询机构提供心理咨询服务进行业务指导，加强监督检查，定期公布检查结果，并根据检查结果实施分类管理", .require⟩
theorem cases_fa1fa3a5574d_28 : Cases norm_fa1fa3a5574d_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　精神卫生医疗机构应当为经门诊、急诊诊断的精神障碍患者制定相应的治疗方案，并告知其监护人有关注意事项。 -/
def norm_fa1fa3a5574d_34 : Norm := ⟨"精神卫生医疗机构", "为经门诊、急诊诊断的精神障碍患者制定相应的治疗方案，并告知其监护人有关注意事项", .require⟩
theorem cases_fa1fa3a5574d_34 : Cases norm_fa1fa3a5574d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　精神卫生医疗机构应当根据患者的不同病情提供相适宜的设施、设备，并为患者创造接近正常生活的环境和条件。 -/
def norm_fa1fa3a5574d_39 : Norm := ⟨"精神卫生医疗机构", "根据患者的不同病情提供相适宜的设施、设备，并为患者创造接近正常生活的环境和条件", .require⟩
theorem cases_fa1fa3a5574d_39 : Cases norm_fa1fa3a5574d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　精神卫生医疗机构应当严格执行住院治疗管理制度，保护精神障碍患者的安全，避免住院治疗的精神障碍患者擅自离院。 -/
def norm_fa1fa3a5574d_47 : Norm := ⟨"精神卫生医疗机构", "严格执行住院治疗管理制度，保护精神障碍患者的安全，避免住院治疗的精神障碍患者擅自离院", .require⟩
theorem cases_fa1fa3a5574d_47 : Cases norm_fa1fa3a5574d_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　精神卫生医疗机构及其医务人员应当将精神障碍患者在诊断、治疗以及其他相关服务过程中享有的权利和承担的义务，以书面形式告知精神障碍患者及其监护人。 -/
def norm_fa1fa3a5574d_48 : Norm := ⟨"精神卫生医疗机构及其医务人员", "将精神障碍患者在诊断、治疗以及其他相关服务过程中享有的权利和承担的义务，以书面形式告知精神障碍患者及其监护人", .require⟩
theorem cases_fa1fa3a5574d_48 : Cases norm_fa1fa3a5574d_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　精神障碍患者社区康复机构应当配备康复治疗专业人员，为精神障碍患者提供专业化的精神康复服务，并安排精神障碍患者参加有利于康复的职业技能训练、文化娱乐、体育等活动，提供工作能力、社交技巧、日常生活能力等方面的康复训练，增强精神障碍患者生活自理能力和社会适应能力，帮助精神障碍患者参与社会生活。 -/
def norm_fa1fa3a5574d_52 : Norm := ⟨"精神障碍患者社区康复机构", "配备康复治疗专业人员，为精神障碍患者提供专业化的精神康复服务，并安排精神障碍患者参加有利于康复的职业技能训练、文化娱乐、体育等活动，提供工作能力、社交技巧、日常生活能力等方面的康复训练，增强精神障碍患者生活自理能力和社会适应能力，帮助精神障碍患者参与社会生活", .require⟩
theorem cases_fa1fa3a5574d_52 : Cases norm_fa1fa3a5574d_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　精神卫生医疗机构应当为接受治疗的精神障碍患者提供康复服务，帮助精神障碍患者进行自我管理能力和社会适应能力的训练。 -/
def norm_fa1fa3a5574d_53 : Norm := ⟨"精神卫生医疗机构", "为接受治疗的精神障碍患者提供康复服务，帮助精神障碍患者进行自我管理能力和社会适应能力的训练", .require⟩
theorem cases_fa1fa3a5574d_53 : Cases norm_fa1fa3a5574d_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　各级人民政府应当根据精神卫生工作需要，加大财政投入力度，将精神卫生工作经费列入本级财政预算，促进精神卫生事业持续健康发展。 -/
def norm_fa1fa3a5574d_54 : Norm := ⟨"各级人民政府", "根据精神卫生工作需要，加大财政投入力度，将精神卫生工作经费列入本级财政预算，促进精神卫生事业持续健康发展", .require⟩
theorem cases_fa1fa3a5574d_54 : Cases norm_fa1fa3a5574d_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　各级人民政府应当完善政策措施，建立健全购买精神卫生相关服务的机制，及时向社会公布购买服务信息。 -/
def norm_fa1fa3a5574d_55 : Norm := ⟨"各级人民政府", "完善政策措施，建立健全购买精神卫生相关服务的机制，及时向社会公布购买服务信息", .require⟩
theorem cases_fa1fa3a5574d_55 : Cases norm_fa1fa3a5574d_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　市卫生计生部门应当会同相关部门，按照国家和本市有关规定，对严重精神障碍患者实施医疗费用减免。 -/
def norm_fa1fa3a5574d_59 : Norm := ⟨"市卫生计生部门", "会同相关部门，按照国家和本市有关规定，对严重精神障碍患者实施医疗费用减免", .require⟩
theorem cases_fa1fa3a5574d_59 : Cases norm_fa1fa3a5574d_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　市卫生计生部门应当会同公安、民政等有关部门建立精神卫生工作信息共享机制，并按照各自职责，负责相关信息的录入和更新，实现信息互联互通、交流共享。 -/
def norm_fa1fa3a5574d_64 : Norm := ⟨"市卫生计生部门", "会同公安、民政等有关部门建立精神卫生工作信息共享机制，并按照各自职责，负责相关信息的录入和更新，实现信息互联互通、交流共享", .require⟩
theorem cases_fa1fa3a5574d_64 : Cases norm_fa1fa3a5574d_64 .aligned .opposed := obligation _ _

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
-/
/- 原文节选　第四条　本市各级人民政府应当将红十字事业纳入国民经济和社会发展规划。 -/
def norm_ed8919f13dc8_4 : Norm := ⟨"本市各级人民政府", "将红十字事业纳入国民经济和社会发展规划", .require⟩
theorem cases_ed8919f13dc8_4 : Cases norm_ed8919f13dc8_4 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　卫生健康部门应当加强对无偿献血、造血干细胞捐献、遗体和人体器官捐献工作的统筹协调，支持红十字会依法推进捐献的相关工作。 -/
def norm_ed8919f13dc8_19 : Norm := ⟨"卫生健康部门", "加强对无偿献血、造血干细胞捐献、遗体和人体器官捐献工作的统筹协调，支持红十字会依法推进捐献的相关工作", .require⟩
theorem cases_ed8919f13dc8_19 : Cases norm_ed8919f13dc8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　教育部门应当将红十字青少年工作纳入未成年人思想道德建设体系和大学生思想政治教育整体规划，推动各级各类学校建立学校红十字会，开展红十字青少年工作。 -/
def norm_ed8919f13dc8_22 : Norm := ⟨"教育部门", "将红十字青少年工作纳入未成年人思想道德建设体系和大学生思想政治教育整体规划，推动各级各类学校建立学校红十字会，开展红十字青少年工作", .require⟩
theorem cases_ed8919f13dc8_22 : Cases norm_ed8919f13dc8_22 .aligned .opposed := obligation _ _

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
-/
/- 原文节选　第二十一条　新闻出版等部门应当支持红色资源理论研究成果、红色主题出版物的出版发行。 -/
def norm_37432314a98e_21 : Norm := ⟨"新闻出版等部门", "支持红色资源理论研究成果、红色主题出版物的出版发行", .require⟩
theorem cases_37432314a98e_21 : Cases norm_37432314a98e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府和相关部门应当组织开展形式多样的群众性主题宣传教育活动，讲好红色故事，引导公众参与红色资源传承弘扬。 -/
def norm_37432314a98e_24 : Norm := ⟨"各级人民政府和相关部门", "组织开展形式多样的群众性主题宣传教育活动，讲好红色故事，引导公众参与红色资源传承弘扬", .require⟩
theorem cases_37432314a98e_24 : Cases norm_37432314a98e_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　教育部门应当推动红色文化进校园，将红色文化融入思想道德、文化知识、社会实践等教育教学内容。 -/
def norm_37432314a98e_30 : Norm := ⟨"教育部门", "推动红色文化进校园，将红色文化融入思想道德、文化知识、社会实践等教育教学内容", .require⟩
theorem cases_37432314a98e_30 : Cases norm_37432314a98e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　文化旅游部门应当指导开发红色旅游线路、经典景区，培育红色旅游品牌，深化红色旅游区域合作，提升红色旅游与都市旅游、乡村旅游、研学旅游、科技旅游等业态融合发展。 -/
def norm_37432314a98e_32 : Norm := ⟨"文化旅游部门", "指导开发红色旅游线路、经典景区，培育红色旅游品牌，深化红色旅游区域合作，提升红色旅游与都市旅游、乡村旅游、研学旅游、科技旅游等业态融合发展", .require⟩
theorem cases_37432314a98e_32 : Cases norm_37432314a98e_32 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　检察机关应当依法在英雄烈士保护、历史风貌区和优秀历史建筑保护等红色资源保护利用相关领域开展公益诉讼工作。 -/
def norm_37432314a98e_52 : Norm := ⟨"检察机关", "依法在英雄烈士保护、历史风貌区和优秀历史建筑保护等红色资源保护利用相关领域开展公益诉讼工作", .require⟩
theorem cases_37432314a98e_52 : Cases norm_37432314a98e_52 .aligned .opposed := obligation _ _

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
-/
/- 原文节选　第四条　市和区人民政府应当加强对终身教育工作的领导，将终身教育工作纳入同级国民经济和社会发展规划，采取扶持鼓励措施，促进终身教育事业的发展。 -/
def norm_8d9c19d30985_4 : Norm := ⟨"市和区人民政府", "加强对终身教育工作的领导，将终身教育工作纳入同级国民经济和社会发展规划，采取扶持鼓励措施，促进终身教育事业的发展", .require⟩
theorem cases_8d9c19d30985_4 : Cases norm_8d9c19d30985_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当将终身教育经费列入本级政府教育经费预算，保证终身教育经费逐步增长。 -/
def norm_8d9c19d30985_7 : Norm := ⟨"各级人民政府", "将终身教育经费列入本级政府教育经费预算，保证终身教育经费逐步增长", .require⟩
theorem cases_8d9c19d30985_7 : Cases norm_8d9c19d30985_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　区人民政府应当加强本辖区内的社区教育工作。 -/
def norm_8d9c19d30985_17 : Norm := ⟨"区人民政府", "加强本辖区内的社区教育工作", .require⟩
theorem cases_8d9c19d30985_17 : Cases norm_8d9c19d30985_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　普通学校应当发挥师资、科研、课程开发、场地、教学设备等方面的优势，在不影响正常教育教学情况下，为开展终身教育提供服务。 -/
def norm_8d9c19d30985_22 : Norm := ⟨"普通学校", "发挥师资、科研、课程开发、场地、教学设备等方面的优势，在不影响正常教育教学情况下，为开展终身教育提供服务", .require⟩
theorem cases_8d9c19d30985_22 : Cases norm_8d9c19d30985_22 .aligned .opposed := obligation _ _

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
-/
/- 原文节选　第十三条　外商投资企业必须在上海市境内设置完整的会计帐簿，进行独立核算，按照规定报送会计报表，并接受财政税务部门的监督。 -/
def norm_7e9c7fa3b794_13 : Norm := ⟨"外商投资企业", "在上海市境内设置完整的会计帐簿，进行独立核算，按照规定报送会计报表，并接受财政税务部门的监督", .require⟩
theorem cases_7e9c7fa3b794_13 : Cases norm_7e9c7fa3b794_13 .aligned .opposed := obligation _ _

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
-/
/- 原文节选　第三条　市和区人民政府应当加强对统计工作的组织领导，将统计工作纳入本地区国民经济和社会发展规划，保障统计机构和统计人员依法履行职责。 -/
def norm_09241ef1afe9_3 : Norm := ⟨"市和区人民政府", "加强对统计工作的组织领导，将统计工作纳入本地区国民经济和社会发展规划，保障统计机构和统计人员依法履行职责", .require⟩
theorem cases_09241ef1afe9_3 : Cases norm_09241ef1afe9_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和区人民政府统计机构及有关部门应当在统计活动过程中实施质量控制，制定统计数据质量控制工作规程，加强统计数据质量监管。 -/
def norm_09241ef1afe9_6 : Norm := ⟨"市和区人民政府统计机构及有关部门", "在统计活动过程中实施质量控制，制定统计数据质量控制工作规程，加强统计数据质量监管", .require⟩
theorem cases_09241ef1afe9_6 : Cases norm_09241ef1afe9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　乡镇人民政府应当设置统计工作岗位，配备统计人员，负责本区域的统计工作。 -/
def norm_09241ef1afe9_13 : Norm := ⟨"乡镇人民政府", "设置统计工作岗位，配备统计人员，负责本区域的统计工作", .require⟩
theorem cases_09241ef1afe9_13 : Cases norm_09241ef1afe9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府统计机构应当与编制、工商、人力资源社会保障、民政、税务、质监等相关部门建立信息共享机制，记录国家机关、企业事业单位和其他组织以及个体工商户的名称、行业类别、统一社会信用代码、登记注册类型等统计基本信息，完善全市统一的统计基本单位名录库。 -/
def norm_09241ef1afe9_19 : Norm := ⟨"市人民政府统计机构", "与编制、工商、人力资源社会保障、民政、税务、质监等相关部门建立信息共享机制，记录国家机关、企业事业单位和其他组织以及个体工商户的名称、行业类别、统一社会信用代码、登记注册类型等统计基本信息，完善全市统一的统计基本单位名录库", .require⟩
theorem cases_09241ef1afe9_19 : Cases norm_09241ef1afe9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和区人民政府统计机构及有关部门应当依托本市政务数据资源管理平台，实现各自业务领域统计数据资源的共享。 -/
def norm_09241ef1afe9_25 : Norm := ⟨"市和区人民政府统计机构及有关部门", "依托本市政务数据资源管理平台，实现各自业务领域统计数据资源的共享", .require⟩
theorem cases_09241ef1afe9_25 : Cases norm_09241ef1afe9_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市和区人民政府统计机构及有关部门应当充分运用现代信息技术手段和方法，开发利用社会数据资源，丰富政府统计数据来源。 -/
def norm_09241ef1afe9_27 : Norm := ⟨"市和区人民政府统计机构及有关部门", "充分运用现代信息技术手段和方法，开发利用社会数据资源，丰富政府统计数据来源", .require⟩
theorem cases_09241ef1afe9_27 : Cases norm_09241ef1afe9_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市和区人民政府统计机构应当每年制定统计监督检查计划，确定年度重点监督检查领域，按照有关规定核查统计数据。 -/
def norm_09241ef1afe9_35 : Norm := ⟨"市和区人民政府统计机构", "每年制定统计监督检查计划，确定年度重点监督检查领域，按照有关规定核查统计数据", .require⟩
theorem cases_09241ef1afe9_35 : Cases norm_09241ef1afe9_35 .aligned .opposed := obligation _ _

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
-/
/- 原文节选　第三条　市和区人民政府应当将绿化建设纳入国民经济和社会发展计划，保障公共绿地建设和养护经费的投入。 -/
def norm_56ed3d6c96c9_3 : Norm := ⟨"市和区人民政府", "将绿化建设纳入国民经济和社会发展计划，保障公共绿地建设和养护经费的投入", .require⟩
theorem cases_56ed3d6c96c9_3 : Cases norm_56ed3d6c96c9_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市绿化管理部门应当根据本市经济、社会发展状况和绿化发展需要，编制市绿化系统规划，经市规划管理部门综合平衡，报市人民政府批准后纳入城市总体规划。 -/
def norm_56ed3d6c96c9_8 : Norm := ⟨"市绿化管理部门", "根据本市经济、社会发展状况和绿化发展需要，编制市绿化系统规划，经市规划管理部门综合平衡，报市人民政府批准后纳入城市总体规划", .require⟩
theorem cases_56ed3d6c96c9_8 : Cases norm_56ed3d6c96c9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　规划管理部门应当会同同级绿化管理部门根据控制性编制单元规划、市绿化系统规划、区绿化规划，确定各类绿地的控制线（以下简称绿线），并向社会公布。 -/
def norm_56ed3d6c96c9_10 : Norm := ⟨"规划管理部门", "会同同级绿化管理部门根据控制性编制单元规划、市绿化系统规划、区绿化规划，确定各类绿地的控制线（以下简称绿线），并向社会公布", .require⟩
theorem cases_56ed3d6c96c9_10 : Cases norm_56ed3d6c96c9_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　绿化工程建设单位应当按照国家和本市的有关规定向市建设工程质量监督机构办理工程质量、安全监督手续。 -/
def norm_56ed3d6c96c9_21 : Norm := ⟨"绿化工程建设单位", "按照国家和本市的有关规定向市建设工程质量监督机构办理工程质量、安全监督手续", .require⟩
theorem cases_56ed3d6c96c9_21 : Cases norm_56ed3d6c96c9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　养护单位应当根据树木生长情况，按照国家和本市有关树木修剪技术规范定期对树木进行修剪。 -/
def norm_56ed3d6c96c9_25 : Norm := ⟨"养护单位", "根据树木生长情况，按照国家和本市有关树木修剪技术规范定期对树木进行修剪", .require⟩
theorem cases_56ed3d6c96c9_25 : Cases norm_56ed3d6c96c9_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市和区绿化管理部门应当加强绿化资源调查、监测和监控，建立全市绿化管理信息系统，公布绿化建设、养护和管理的信息。 -/
def norm_56ed3d6c96c9_38 : Norm := ⟨"市和区绿化管理部门", "加强绿化资源调查、监测和监控，建立全市绿化管理信息系统，公布绿化建设、养护和管理的信息", .require⟩
theorem cases_56ed3d6c96c9_38 : Cases norm_56ed3d6c96c9_38 .aligned .opposed := obligation _ _

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
-/
/- 原文节选　第九条　本市相关行业协会应当开展绿色建筑相关业务培训，提供信息、技术和咨询服务，组织、引导会员参与绿色建筑活动，加强行业自律，促进行业健康发展。 -/
def norm_83b95ecc25f1_9 : Norm := ⟨"本市相关行业协会", "开展绿色建筑相关业务培训，提供信息、技术和咨询服务，组织、引导会员参与绿色建筑活动，加强行业自律，促进行业健康发展", .require⟩
theorem cases_83b95ecc25f1_9 : Cases norm_83b95ecc25f1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市住房城乡建设管理部门应当会同相关部门，根据国民经济和社会发展规划，结合无废城市、海绵城市和绿色生态城区建设要求，组织编制绿色建筑发展专项规划。 -/
def norm_83b95ecc25f1_12 : Norm := ⟨"市住房城乡建设管理部门", "会同相关部门，根据国民经济和社会发展规划，结合无废城市、海绵城市和绿色生态城区建设要求，组织编制绿色建筑发展专项规划", .require⟩
theorem cases_83b95ecc25f1_12 : Cases norm_83b95ecc25f1_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　建设工程质量检测机构应当按照相关法律、法规、规章和技术标准开展检测活动，加强对进入施工现场的绿色建筑相关材料、设备的见证取样检测和建设工程实体质量检测，并依托本市统一的建设工程检测信息管理系统，保证建设工程质量检测活动全过程可追溯。 -/
def norm_83b95ecc25f1_21 : Norm := ⟨"建设工程质量检测机构", "按照相关法律、法规、规章和技术标准开展检测活动，加强对进入施工现场的绿色建筑相关材料、设备的见证取样检测和建设工程实体质量检测，并依托本市统一的建设工程检测信息管理系统，保证建设工程质量检测活动全过程可追溯", .require⟩
theorem cases_83b95ecc25f1_21 : Cases norm_83b95ecc25f1_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市住房城乡建设管理部门应当会同有关部门按照国家和本市有关规定，将单位在绿色建筑活动中的相关信用信息归集至本市公共信用信息服务平台，并依法采取守信激励和失信惩戒措施。 -/
def norm_83b95ecc25f1_40 : Norm := ⟨"市住房城乡建设管理部门", "会同有关部门按照国家和本市有关规定，将单位在绿色建筑活动中的相关信用信息归集至本市公共信用信息服务平台，并依法采取守信激励和失信惩戒措施", .require⟩
theorem cases_83b95ecc25f1_40 : Cases norm_83b95ecc25f1_40 .aligned .opposed := obligation _ _

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
-/
/- 原文节选　第六条　市和区人民政府应当将发展职业教育纳入国民经济和社会发展的总体规划，建立健全职业教育工作联席会议制度，加强对职业教育工作的领导、统筹协调和督导评估，引导、支持、促进职业教育的发展。 -/
def norm_e2b9ecad8a81_6 : Norm := ⟨"市和区人民政府", "将发展职业教育纳入国民经济和社会发展的总体规划，建立健全职业教育工作联席会议制度，加强对职业教育工作的领导、统筹协调和督导评估，引导、支持、促进职业教育的发展", .require⟩
theorem cases_e2b9ecad8a81_6 : Cases norm_e2b9ecad8a81_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各行业主管部门应当履行本行业职业教育的协调和业务指导职责。 -/
def norm_e2b9ecad8a81_7 : Norm := ⟨"各行业主管部门", "履行本行业职业教育的协调和业务指导职责", .require⟩
theorem cases_e2b9ecad8a81_7 : Cases norm_e2b9ecad8a81_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市和区人民政府应当支持开展职业教育研究、技术创新竞赛、技术技能比赛和职业体验等活动。 -/
def norm_e2b9ecad8a81_11 : Norm := ⟨"市和区人民政府", "支持开展职业教育研究、技术创新竞赛、技术技能比赛和职业体验等活动", .require⟩
theorem cases_e2b9ecad8a81_11 : Cases norm_e2b9ecad8a81_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和区人民政府应当对在职业教育中作出显著贡献的单位和个人给予表彰和奖励。 -/
def norm_e2b9ecad8a81_12 : Norm := ⟨"市和区人民政府", "对在职业教育中作出显著贡献的单位和个人给予表彰和奖励", .require⟩
theorem cases_e2b9ecad8a81_12 : Cases norm_e2b9ecad8a81_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市和区人民政府应当举办发挥骨干和示范作用的职业学校。 -/
def norm_e2b9ecad8a81_14 : Norm := ⟨"市和区人民政府", "举办发挥骨干和示范作用的职业学校", .require⟩
theorem cases_e2b9ecad8a81_14 : Cases norm_e2b9ecad8a81_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市教育行政部门应当会同市人力资源社会保障等部门，根据经济社会发展需求和产业发展方向，结合行业主管部门、行业组织、企业和职业学校意见，制定职业教育专业发展规划，引导职业学校科学设置并动态调整职业教育专业。 -/
def norm_e2b9ecad8a81_22 : Norm := ⟨"市教育行政部门", "会同市人力资源社会保障等部门，根据经济社会发展需求和产业发展方向，结合行业主管部门、行业组织、企业和职业学校意见，制定职业教育专业发展规划，引导职业学校科学设置并动态调整职业教育专业", .require⟩
theorem cases_e2b9ecad8a81_22 : Cases norm_e2b9ecad8a81_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　职业学校应当开展教育教学研究，开发和编写体现新知识、新技术、新工艺、新方法及具有地方特色的传统工艺、传统技术等具有职业教育特点的课程和教材。 -/
def norm_e2b9ecad8a81_23 : Norm := ⟨"职业学校", "开展教育教学研究，开发和编写体现新知识、新技术、新工艺、新方法及具有地方特色的传统工艺、传统技术等具有职业教育特点的课程和教材", .require⟩
theorem cases_e2b9ecad8a81_23 : Cases norm_e2b9ecad8a81_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人力资源社会保障部门应当向职业培训机构提供劳动力市场需求信息，引导职业培训机构合理设置专业。 -/
def norm_e2b9ecad8a81_39 : Norm := ⟨"市人力资源社会保障部门", "向职业培训机构提供劳动力市场需求信息，引导职业培训机构合理设置专业", .require⟩
theorem cases_e2b9ecad8a81_39 : Cases norm_e2b9ecad8a81_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市和区人民政府应当加大对创新创业培训的支持力度，鼓励职业学校、职业培训机构、创业培训中心、创业孵化基地等开展创业意识教育、创新素质培养、创新项目指导、开业指导、企业经营管理等培训，提升创新创业能力。 -/
def norm_e2b9ecad8a81_41 : Norm := ⟨"市和区人民政府", "加大对创新创业培训的支持力度，鼓励职业学校、职业培训机构、创业培训中心、创业孵化基地等开展创业意识教育、创新素质培养、创新项目指导、开业指导、企业经营管理等培训，提升创新创业能力", .require⟩
theorem cases_e2b9ecad8a81_41 : Cases norm_e2b9ecad8a81_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市和区人民政府应当发展面向农村的职业培训，支持农民专业合作社、农业企业、家庭农场、职业学校和职业培训机构对农业从业人员开展农村实用技术等培训，加快培养新型职业农民，提升农民职业技能水平。 -/
def norm_e2b9ecad8a81_42 : Norm := ⟨"市和区人民政府", "发展面向农村的职业培训，支持农民专业合作社、农业企业、家庭农场、职业学校和职业培训机构对农业从业人员开展农村实用技术等培训，加快培养新型职业农民，提升农民职业技能水平", .require⟩
theorem cases_e2b9ecad8a81_42 : Cases norm_e2b9ecad8a81_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市和区人民政府应当统筹使用就业补助资金、失业保险基金、地方教育附加专项资金，支持和促进职业培训。 -/
def norm_e2b9ecad8a81_43 : Norm := ⟨"市和区人民政府", "统筹使用就业补助资金、失业保险基金、地方教育附加专项资金，支持和促进职业培训", .require⟩
theorem cases_e2b9ecad8a81_43 : Cases norm_e2b9ecad8a81_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　职业学校和企业应当遵循平等自愿、资源共享、互惠互利、共同发展的原则，通过共同育人、合作研究、共建机构、共享资源等方式，在人才培养、技术创新、就业创业、社会服务、文化传承等方面开展合作。 -/
def norm_e2b9ecad8a81_45 : Norm := ⟨"职业学校和企业", "遵循平等自愿、资源共享、互惠互利、共同发展的原则，通过共同育人、合作研究、共建机构、共享资源等方式，在人才培养、技术创新、就业创业、社会服务、文化传承等方面开展合作", .require⟩
theorem cases_e2b9ecad8a81_45 : Cases norm_e2b9ecad8a81_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　职业学校应当制定校企合作规划，建立符合校企合作要求的教育教学组织方式和管理制度。 -/
def norm_e2b9ecad8a81_46 : Norm := ⟨"职业学校", "制定校企合作规划，建立符合校企合作要求的教育教学组织方式和管理制度", .require⟩
theorem cases_e2b9ecad8a81_46 : Cases norm_e2b9ecad8a81_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　职业学校应当建立学生和教师到企业实习、实践制度，按照国家和本市有关规定，和企业共同组织、管理学生实习和教师实践。 -/
def norm_e2b9ecad8a81_49 : Norm := ⟨"职业学校", "建立学生和教师到企业实习、实践制度，按照国家和本市有关规定，和企业共同组织、管理学生实习和教师实践", .require⟩
theorem cases_e2b9ecad8a81_49 : Cases norm_e2b9ecad8a81_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　市和区教育行政部门应当根据职业教育发展的需要，制定职业教育师资队伍的培养培训规划并纳入教师队伍建设总体规划。 -/
def norm_e2b9ecad8a81_59 : Norm := ⟨"市和区教育行政部门", "根据职业教育发展的需要，制定职业教育师资队伍的培养培训规划并纳入教师队伍建设总体规划", .require⟩
theorem cases_e2b9ecad8a81_59 : Cases norm_e2b9ecad8a81_59 .aligned .opposed := obligation _ _

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
-/
/- 原文节选　第五条　各级人民政府应当加强对职业病防治工作的领导，在制定本地区经济和社会发展规划时，统筹安排职业病防治工作。 -/
def norm_7e65e32e17f3_5 : Norm := ⟨"各级人民政府", "加强对职业病防治工作的领导，在制定本地区经济和社会发展规划时，统筹安排职业病防治工作", .require⟩
theorem cases_7e65e32e17f3_5 : Cases norm_7e65e32e17f3_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　有有害作业的单位必须设置相应的防护设施，建立劳动卫生制度，并采取有效治理措施，改善劳动条件，使作业场所职业危害因素的浓度或者强度符合国家和本市的卫生标准。 -/
def norm_7e65e32e17f3_8 : Norm := ⟨"有有害作业的单位", "设置相应的防护设施，建立劳动卫生制度，并采取有效治理措施，改善劳动条件，使作业场所职业危害因素的浓度或者强度符合国家和本市的卫生标准", .require⟩
theorem cases_7e65e32e17f3_8 : Cases norm_7e65e32e17f3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　卫生行政管理部门应当加强对单位的劳动卫生监督，加强对劳动者的健康监护和劳动卫生知识的宣传教育，进行职业病防治的技术指导。 -/
def norm_7e65e32e17f3_10 : Norm := ⟨"卫生行政管理部门", "加强对单位的劳动卫生监督，加强对劳动者的健康监护和劳动卫生知识的宣传教育，进行职业病防治的技术指导", .require⟩
theorem cases_7e65e32e17f3_10 : Cases norm_7e65e32e17f3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　单位应当按照国家和本市的有关规定建立劳动卫生档案，记录生产工艺流程及职业危害因素影响劳动者健康的有关资料。 -/
def norm_7e65e32e17f3_17 : Norm := ⟨"单位", "按照国家和本市的有关规定建立劳动卫生档案，记录生产工艺流程及职业危害因素影响劳动者健康的有关资料", .require⟩
theorem cases_7e65e32e17f3_17 : Cases norm_7e65e32e17f3_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　卫生行政管理部门应当组织有有害作业的单位的法定代表人和单位内有关部门负责人进行劳动卫生知识和相应的法律、法规知识的培训。 -/
def norm_7e65e32e17f3_18 : Norm := ⟨"卫生行政管理部门", "组织有有害作业的单位的法定代表人和单位内有关部门负责人进行劳动卫生知识和相应的法律、法规知识的培训", .require⟩
theorem cases_7e65e32e17f3_18 : Cases norm_7e65e32e17f3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　单位应当定期将作业场所职业危害因素浓度或者强度测定结果报送所在地的区、县卫生行政管理部门和其他有关部门，并向职工公布。 -/
def norm_7e65e32e17f3_21 : Norm := ⟨"单位", "定期将作业场所职业危害因素浓度或者强度测定结果报送所在地的区、县卫生行政管理部门和其他有关部门，并向职工公布", .require⟩
theorem cases_7e65e32e17f3_21 : Cases norm_7e65e32e17f3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　单位不得安排有职业禁忌症的劳动者从事与该禁忌症相关的有害作业。 -/
def norm_7e65e32e17f3_27 : Norm := ⟨"单位", "安排有职业禁忌症的劳动者从事与该禁忌症相关的有害作业", .forbid⟩
theorem cases_7e65e32e17f3_27 : Cases norm_7e65e32e17f3_27 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　卫生行政管理部门的工作人员必须忠于职守，秉公执法。 -/
def norm_7e65e32e17f3_42 : Norm := ⟨"卫生行政管理部门的工作人员", "忠于职守，秉公执法", .require⟩
theorem cases_7e65e32e17f3_42 : Cases norm_7e65e32e17f3_42 .aligned .opposed := obligation _ _

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
-/
/- 原文节选　第四条　企事业单位应当建立职工代表大会制度。 -/
def norm_2e3e8cbd58a1_4 : Norm := ⟨"企事业单位", "建立职工代表大会制度", .require⟩
theorem cases_2e3e8cbd58a1_4 : Cases norm_2e3e8cbd58a1_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　企事业单位应当保障职工代表大会依法行使职权，保障职工依法享有知情权、参与权、表达权和监督权。 -/
def norm_2e3e8cbd58a1_5 : Norm := ⟨"企事业单位", "保障职工代表大会依法行使职权，保障职工依法享有知情权、参与权、表达权和监督权", .require⟩
theorem cases_2e3e8cbd58a1_5 : Cases norm_2e3e8cbd58a1_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　本市各级人民政府应当建立健全工作机制，通过与工会召开联席会议或者采取适当方式，推进本地区落实职工代表大会制度。 -/
def norm_2e3e8cbd58a1_7 : Norm := ⟨"本市各级人民政府", "建立健全工作机制，通过与工会召开联席会议或者采取适当方式，推进本地区落实职工代表大会制度", .require⟩
theorem cases_2e3e8cbd58a1_7 : Cases norm_2e3e8cbd58a1_7 .aligned .opposed := obligation _ _

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
-/
/- 原文节选　第十六条　市交通行政管理部门应当会同市规划资源行政管理等部门合理布局水上服务区和候泊点，为船舶提供临时靠泊、岸电、物资补给、污染物接收等水上公共服务。 -/
def norm_3b2b686147cd_16 : Norm := ⟨"市交通行政管理部门", "会同市规划资源行政管理等部门合理布局水上服务区和候泊点，为船舶提供临时靠泊、岸电、物资补给、污染物接收等水上公共服务", .require⟩
theorem cases_3b2b686147cd_16 : Cases norm_3b2b686147cd_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市交通行政管理部门应当会同市规划资源、水行政管理等部门，按照航道发展规划技术等级和航道保护实际需要，划定航道保护范围，并报市人民政府批准公布。 -/
def norm_3b2b686147cd_24 : Norm := ⟨"市交通行政管理部门", "会同市规划资源、水行政管理等部门，按照航道发展规划技术等级和航道保护实际需要，划定航道保护范围，并报市人民政府批准公布", .require⟩
theorem cases_3b2b686147cd_24 : Cases norm_3b2b686147cd_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市交通行政管理部门应当加强与长江三角洲区域相关省、市的沟通协调，统筹考虑与长江三角洲区域其他省连通的高等级航道的工程建设时序。 -/
def norm_3b2b686147cd_33 : Norm := ⟨"市交通行政管理部门", "加强与长江三角洲区域相关省、市的沟通协调，统筹考虑与长江三角洲区域其他省连通的高等级航道的工程建设时序", .require⟩
theorem cases_3b2b686147cd_33 : Cases norm_3b2b686147cd_33 .aligned .opposed := obligation _ _

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
-/
/- 原文节选　第二十六条　船舶污染防治主管部门应当通过现场检查监测、遥感监测等方式，对船舶的大气污染物排放状况进行监督检查。 -/
def norm_9a97b3fe4cc8_26 : Norm := ⟨"船舶污染防治主管部门", "通过现场检查监测、遥感监测等方式，对船舶的大气污染物排放状况进行监督检查", .require⟩
theorem cases_9a97b3fe4cc8_26 : Cases norm_9a97b3fe4cc8_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　港口经营人应当将岸电设施主要技术参数、检测情况、分布位置等信息向市或者区交通行政管理部门备案，并通过网站等渠道向社会公开。 -/
def norm_9a97b3fe4cc8_29 : Norm := ⟨"港口经营人", "将岸电设施主要技术参数、检测情况、分布位置等信息向市或者区交通行政管理部门备案，并通过网站等渠道向社会公开", .require⟩
theorem cases_9a97b3fe4cc8_29 : Cases norm_9a97b3fe4cc8_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　船舶污染防治主管部门应当会同有关部门编制防治船舶及其有关作业活动污染环境应急能力建设规划，制定船舶污染事故应急预案，按照规定程序报批后实施。 -/
def norm_9a97b3fe4cc8_35 : Norm := ⟨"船舶污染防治主管部门", "会同有关部门编制防治船舶及其有关作业活动污染环境应急能力建设规划，制定船舶污染事故应急预案，按照规定程序报批后实施", .require⟩
theorem cases_9a97b3fe4cc8_35 : Cases norm_9a97b3fe4cc8_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　船舶污染防治主管部门应当加强与长江三角洲区域相关省、市有关部门的船舶污染防治执法联勤联动，在行政执法互助、案件移送、行刑衔接等方面形成一体化机制。 -/
def norm_9a97b3fe4cc8_46 : Norm := ⟨"船舶污染防治主管部门", "加强与长江三角洲区域相关省、市有关部门的船舶污染防治执法联勤联动，在行政执法互助、案件移送、行刑衔接等方面形成一体化机制", .require⟩
theorem cases_9a97b3fe4cc8_46 : Cases norm_9a97b3fe4cc8_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　船舶污染防治主管部门应当与长江三角洲区域相关省、市有关部门协商建立船舶污染防治信用联合奖惩机制，依法采取守信激励和失信约束措施。 -/
def norm_9a97b3fe4cc8_47 : Norm := ⟨"船舶污染防治主管部门", "与长江三角洲区域相关省、市有关部门协商建立船舶污染防治信用联合奖惩机制，依法采取守信激励和失信约束措施", .require⟩
theorem cases_9a97b3fe4cc8_47 : Cases norm_9a97b3fe4cc8_47 .aligned .opposed := obligation _ _

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
-/
/- 原文节选　第二十一条　二次供水设施管理单位应当按照本市有关规定和技术规范，对二次供水设施进行日常保养，并采取定期巡检、维修等措施，严格控制二次供水设施的漏损。 -/
def norm_00e95d6e8d64_21 : Norm := ⟨"二次供水设施管理单位", "按照本市有关规定和技术规范，对二次供水设施进行日常保养，并采取定期巡检、维修等措施，严格控制二次供水设施的漏损", .require⟩
theorem cases_00e95d6e8d64_21 : Cases norm_00e95d6e8d64_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公共机构应当发挥节水表率作用，建立健全节水管理制度，制定年度节水目标和具体措施，对用水状况进行有效监测和统计，及时发现、纠正用水浪费现象。 -/
def norm_00e95d6e8d64_25 : Norm := ⟨"公共机构", "发挥节水表率作用，建立健全节水管理制度，制定年度节水目标和具体措施，对用水状况进行有效监测和统计，及时发现、纠正用水浪费现象", .require⟩
theorem cases_00e95d6e8d64_25 : Cases norm_00e95d6e8d64_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　本市相关行业协会应当加强行业自律，开展行业培训和推广，提供信息、技术和咨询服务，组织、引导会员参与建设节水型社会。 -/
def norm_00e95d6e8d64_32 : Norm := ⟨"本市相关行业协会", "加强行业自律，开展行业培训和推广，提供信息、技术和咨询服务，组织、引导会员参与建设节水型社会", .require⟩
theorem cases_00e95d6e8d64_32 : Cases norm_00e95d6e8d64_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　水务以及其他相关部门应当按照职责分工，加强对用水活动的监督检查，依法查处违法行为。 -/
def norm_00e95d6e8d64_37 : Norm := ⟨"水务以及其他相关部门", "按照职责分工，加强对用水活动的监督检查，依法查处违法行为", .require⟩
theorem cases_00e95d6e8d64_37 : Cases norm_00e95d6e8d64_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　水务部门应当会同有关部门按照国家和本市有关规定，将单位和个人在用水活动中的相关信用信息归集至本市公共信用信息服务平台，并依法采取守信激励和失信惩戒措施。 -/
def norm_00e95d6e8d64_39 : Norm := ⟨"水务部门", "会同有关部门按照国家和本市有关规定，将单位和个人在用水活动中的相关信用信息归集至本市公共信用信息服务平台，并依法采取守信激励和失信惩戒措施", .require⟩
theorem cases_00e95d6e8d64_39 : Cases norm_00e95d6e8d64_39 .aligned .opposed := obligation _ _

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
-/
/- 原文节选　第四条　市和区人民政府应当加强对节能工作的领导，部署、协调、监督、检查、推动节能工作。 -/
def norm_0ed908e1adff_4 : Norm := ⟨"市和区人民政府", "加强对节能工作的领导，部署、协调、监督、检查、推动节能工作", .require⟩
theorem cases_0ed908e1adff_4 : Cases norm_0ed908e1adff_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当根据国家节能中长期专项规划、本市国民经济和社会发展中长期规划，组织编制本市节能中长期专项规划。 -/
def norm_0ed908e1adff_10 : Norm := ⟨"市人民政府", "根据国家节能中长期专项规划、本市国民经济和社会发展中长期规划，组织编制本市节能中长期专项规划", .require⟩
theorem cases_0ed908e1adff_10 : Cases norm_0ed908e1adff_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市发展改革行政管理部门应当会同相关部门，根据市节能中长期专项规划制定全市年度节能计划，确定年度节能降碳目标和节能降碳措施，报经市人民政府批准后实施。 -/
def norm_0ed908e1adff_11 : Norm := ⟨"市发展改革行政管理部门", "会同相关部门，根据市节能中长期专项规划制定全市年度节能计划，确定年度节能降碳目标和节能降碳措施，报经市人民政府批准后实施", .require⟩
theorem cases_0ed908e1adff_11 : Cases norm_0ed908e1adff_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当根据全市年度节能计划，向市经济信息化、住房城乡建设、交通、商务、机关事务、文化旅游等行政管理部门和区人民政府下达节能降碳目标。 -/
def norm_0ed908e1adff_12 : Norm := ⟨"市人民政府", "根据全市年度节能计划，向市经济信息化、住房城乡建设、交通、商务、机关事务、文化旅游等行政管理部门和区人民政府下达节能降碳目标", .require⟩
theorem cases_0ed908e1adff_12 : Cases norm_0ed908e1adff_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市和区人民政府应当每年向同级人民代表大会或者其常务委员会报告节能工作。 -/
def norm_0ed908e1adff_14 : Norm := ⟨"市和区人民政府", "每年向同级人民代表大会或者其常务委员会报告节能工作", .require⟩
theorem cases_0ed908e1adff_14 : Cases norm_0ed908e1adff_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生产单位应当执行国家和本市规定的单位产品能耗限额标准。 -/
def norm_0ed908e1adff_20 : Norm := ⟨"生产单位", "执行国家和本市规定的单位产品能耗限额标准", .require⟩
theorem cases_0ed908e1adff_20 : Cases norm_0ed908e1adff_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　用能单位应当建立能源计量管理制度，按照规定配备、使用经依法检定合格的能源计量器具，加强对能源计量器具的管理，按照规定定期检定。 -/
def norm_0ed908e1adff_22 : Norm := ⟨"用能单位", "建立能源计量管理制度，按照规定配备、使用经依法检定合格的能源计量器具，加强对能源计量器具的管理，按照规定定期检定", .require⟩
theorem cases_0ed908e1adff_22 : Cases norm_0ed908e1adff_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市统计行政管理部门应当会同相关部门建立健全反映本市能源调入、调出、生产、加工、转换、消费以及市场供求的能源和碳排放统计核算指标体系，改进和规范统计方法，确保统计数据的真实、完整。 -/
def norm_0ed908e1adff_23 : Norm := ⟨"市统计行政管理部门", "会同相关部门建立健全反映本市能源调入、调出、生产、加工、转换、消费以及市场供求的能源和碳排放统计核算指标体系，改进和规范统计方法，确保统计数据的真实、完整", .require⟩
theorem cases_0ed908e1adff_23 : Cases norm_0ed908e1adff_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　能源生产经营单位不得向本单位职工无偿或者低价提供能源。 -/
def norm_0ed908e1adff_24 : Norm := ⟨"能源生产经营单位", "向本单位职工无偿或者低价提供能源", .forbid⟩
theorem cases_0ed908e1adff_24 : Cases norm_0ed908e1adff_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　市发展改革行政管理部门应当会同相关部门建立节能降碳相关平台，并加强平台间信息共享，完善节能降碳统计、政策、标准等专业基础数据库，定期发布新产品、新技术信息，为社会提供节能降碳指导和服务。 -/
def norm_0ed908e1adff_25 : Norm := ⟨"市发展改革行政管理部门", "会同相关部门建立节能降碳相关平台，并加强平台间信息共享，完善节能降碳统计、政策、标准等专业基础数据库，定期发布新产品、新技术信息，为社会提供节能降碳指导和服务", .require⟩
theorem cases_0ed908e1adff_25 : Cases norm_0ed908e1adff_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　行业协会应当按照法律、法规的规定，在行业节能规划的制定和实施、节能技术推广、能源消费统计、节能宣传培训和信息咨询等方面发挥作用。 -/
def norm_0ed908e1adff_29 : Norm := ⟨"行业协会", "按照法律、法规的规定，在行业节能规划的制定和实施、节能技术推广、能源消费统计、节能宣传培训和信息咨询等方面发挥作用", .require⟩
theorem cases_0ed908e1adff_29 : Cases norm_0ed908e1adff_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　本市电网企业应当与取得行政许可或者报送备案的可再生能源发电企业签订并网协议和购电协议，优先全额收购其电网覆盖范围内可再生能源发电项目的上网电量，并为可再生能源发电企业提供接入、计量、结算等上网服务。 -/
def norm_0ed908e1adff_33 : Norm := ⟨"本市电网企业", "与取得行政许可或者报送备案的可再生能源发电企业签订并网协议和购电协议，优先全额收购其电网覆盖范围内可再生能源发电项目的上网电量，并为可再生能源发电企业提供接入、计量、结算等上网服务", .require⟩
theorem cases_0ed908e1adff_33 : Cases norm_0ed908e1adff_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市交通行政管理部门应当会同相关部门加强规划统筹，推进节能型综合交通设施建设，优化综合交通集疏运结构体系，推进江海联运和海铁联运。 -/
def norm_0ed908e1adff_40 : Norm := ⟨"市交通行政管理部门", "会同相关部门加强规划统筹，推进节能型综合交通设施建设，优化综合交通集疏运结构体系，推进江海联运和海铁联运", .require⟩
theorem cases_0ed908e1adff_40 : Cases norm_0ed908e1adff_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市和区人民政府及其相关部门应当优化城市道路网络建设，加强区域内交通及对外交通的有效衔接，完善智能化交通管理系统，提高道路通行能力和运输效率。 -/
def norm_0ed908e1adff_41 : Norm := ⟨"市和区人民政府及其相关部门", "优化城市道路网络建设，加强区域内交通及对外交通的有效衔接，完善智能化交通管理系统，提高道路通行能力和运输效率", .require⟩
theorem cases_0ed908e1adff_41 : Cases norm_0ed908e1adff_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当加大对公共交通的投入，完善轨道交通基本网络，降低公共交通出行费用，引导市民选乘公共交通工具出行，减少交通能源消耗。 -/
def norm_0ed908e1adff_42 : Norm := ⟨"市人民政府", "加大对公共交通的投入，完善轨道交通基本网络，降低公共交通出行费用，引导市民选乘公共交通工具出行，减少交通能源消耗", .require⟩
theorem cases_0ed908e1adff_42 : Cases norm_0ed908e1adff_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市和区机关事务行政管理部门应当会同相关部门，建立能源消耗监测网络，对同级公共机构能源消耗状况进行实时监测。 -/
def norm_0ed908e1adff_45 : Norm := ⟨"市和区机关事务行政管理部门", "会同相关部门，建立能源消耗监测网络，对同级公共机构能源消耗状况进行实时监测", .require⟩
theorem cases_0ed908e1adff_45 : Cases norm_0ed908e1adff_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市和区机关事务行政管理部门应当会同相关部门，制定本级国家机关能源消耗定额和办公电器配备标准。 -/
def norm_0ed908e1adff_46 : Norm := ⟨"市和区机关事务行政管理部门", "会同相关部门，制定本级国家机关能源消耗定额和办公电器配备标准", .require⟩
theorem cases_0ed908e1adff_46 : Cases norm_0ed908e1adff_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市和区财政行政管理部门应当根据能源消耗定额制定能源消耗支出标准，并根据办公电器配备标准对公共机构办公电器购置经费实施管理。 -/
def norm_0ed908e1adff_47 : Norm := ⟨"市和区财政行政管理部门", "根据能源消耗定额制定能源消耗支出标准，并根据办公电器配备标准对公共机构办公电器购置经费实施管理", .require⟩
theorem cases_0ed908e1adff_47 : Cases norm_0ed908e1adff_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　重点用能单位应当制订年度节能计划，采取节能降碳措施，提高能源利用效率，控制能源消耗总量，完成市人民政府下达的节能降碳目标。 -/
def norm_0ed908e1adff_49 : Norm := ⟨"重点用能单位", "制订年度节能计划，采取节能降碳措施，提高能源利用效率，控制能源消耗总量，完成市人民政府下达的节能降碳目标", .require⟩
theorem cases_0ed908e1adff_49 : Cases norm_0ed908e1adff_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　重点用能单位应当每年向市相关行政管理部门报送上年度的能源利用状况报告。 -/
def norm_0ed908e1adff_50 : Norm := ⟨"重点用能单位", "每年向市相关行政管理部门报送上年度的能源利用状况报告", .require⟩
theorem cases_0ed908e1adff_50 : Cases norm_0ed908e1adff_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市相关行政管理部门应当按照法律、行政法规和国家有关规定，对重点用能单位报送的上年度能源利用状况报告进行审查。 -/
def norm_0ed908e1adff_51 : Norm := ⟨"市相关行政管理部门", "按照法律、行政法规和国家有关规定，对重点用能单位报送的上年度能源利用状况报告进行审查", .require⟩
theorem cases_0ed908e1adff_51 : Cases norm_0ed908e1adff_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　重点用能单位应当建立内部能源审计制度，对能源生产、转换和消费进行全面检查和监督。 -/
def norm_0ed908e1adff_52 : Norm := ⟨"重点用能单位", "建立内部能源审计制度，对能源生产、转换和消费进行全面检查和监督", .require⟩
theorem cases_0ed908e1adff_52 : Cases norm_0ed908e1adff_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　重点用能单位应当设立能源管理岗位，在具有节能专业知识、实际经验以及中级以上技术职称的人员中聘任能源管理负责人，并报市相关行政管理部门备案。 -/
def norm_0ed908e1adff_53 : Norm := ⟨"重点用能单位", "设立能源管理岗位，在具有节能专业知识、实际经验以及中级以上技术职称的人员中聘任能源管理负责人，并报市相关行政管理部门备案", .require⟩
theorem cases_0ed908e1adff_53 : Cases norm_0ed908e1adff_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　重点用能单位应当建立、健全能源管理岗位人员培训制度，对能源计量、统计、审计和主要用能设备操作人员制定专门的节能培训计划，保证相关人员接受专业化、系统化的节能培训。 -/
def norm_0ed908e1adff_54 : Norm := ⟨"重点用能单位", "建立、健全能源管理岗位人员培训制度，对能源计量、统计、审计和主要用能设备操作人员制定专门的节能培训计划，保证相关人员接受专业化、系统化的节能培训", .require⟩
theorem cases_0ed908e1adff_54 : Cases norm_0ed908e1adff_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市和区人民政府及其相关部门应当把节能技术研究开发作为政府科技投入的重点领域，并安排资金支持企业、科研单位和高等院校研发通用性、关键性节能技术和设备，建立节能技术交易市场，促进节能技术的成果转化和应用推广。 -/
def norm_0ed908e1adff_55 : Norm := ⟨"市和区人民政府及其相关部门", "把节能技术研究开发作为政府科技投入的重点领域，并安排资金支持企业、科研单位和高等院校研发通用性、关键性节能技术和设备，建立节能技术交易市场，促进节能技术的成果转化和应用推广", .require⟩
theorem cases_0ed908e1adff_55 : Cases norm_0ed908e1adff_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市和区人民政府应当按照因地制宜、多能互补、综合利用、讲求效益的原则，加强农业和农村节能工作，增加对农业和农村节能技术、节能产品推广应用的资金投入。 -/
def norm_0ed908e1adff_56 : Norm := ⟨"市和区人民政府", "按照因地制宜、多能互补、综合利用、讲求效益的原则，加强农业和农村节能工作，增加对农业和农村节能技术、节能产品推广应用的资金投入", .require⟩
theorem cases_0ed908e1adff_56 : Cases norm_0ed908e1adff_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市人民政府应当根据经济和社会发展情况，设立用于支持节能工作的专项资金。 -/
def norm_0ed908e1adff_57 : Norm := ⟨"市人民政府", "根据经济和社会发展情况，设立用于支持节能工作的专项资金", .require⟩
theorem cases_0ed908e1adff_57 : Cases norm_0ed908e1adff_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　本市公共机构应当优先采购列入节能产品政府采购清单名录的节能产品、设备。 -/
def norm_0ed908e1adff_64 : Norm := ⟨"本市公共机构", "优先采购列入节能产品政府采购清单名录的节能产品、设备", .require⟩
theorem cases_0ed908e1adff_64 : Cases norm_0ed908e1adff_64 .aligned .opposed := obligation _ _

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
-/
/- 原文节选　第九条　药品和医疗器械相关行业组织应当为会员提供信息、培训、技术等服务，建立健全行业规范，加强行业自律和行业诚信建设，引导会员依法开展药品和医疗器械相关活动，促进行业健康发展。 -/
def norm_0b9a2e7e1cb4_9 : Norm := ⟨"药品和医疗器械相关行业组织", "为会员提供信息、培训、技术等服务，建立健全行业规范，加强行业自律和行业诚信建设，引导会员依法开展药品和医疗器械相关活动，促进行业健康发展", .require⟩
theorem cases_0b9a2e7e1cb4_9 : Cases norm_0b9a2e7e1cb4_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　医疗机构应当按照国家和本市规定开展处方外配。 -/
def norm_0b9a2e7e1cb4_33 : Norm := ⟨"医疗机构", "按照国家和本市规定开展处方外配", .require⟩
theorem cases_0b9a2e7e1cb4_33 : Cases norm_0b9a2e7e1cb4_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市医疗保障部门应当优化创新药品和医用耗材集中采购平台挂网交易流程。 -/
def norm_0b9a2e7e1cb4_41 : Norm := ⟨"市医疗保障部门", "优化创新药品和医用耗材集中采购平台挂网交易流程", .require⟩
theorem cases_0b9a2e7e1cb4_41 : Cases norm_0b9a2e7e1cb4_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　药品监管部门应当根据国家和本市要求，建立职业化、专业化药品和医疗器械检查员队伍，对药品和医疗器械研制、生产、经营、使用环节的质量管理规范执行情况开展检查，为行政执法提供技术支撑。 -/
def norm_0b9a2e7e1cb4_48 : Norm := ⟨"药品监管部门", "根据国家和本市要求，建立职业化、专业化药品和医疗器械检查员队伍，对药品和医疗器械研制、生产、经营、使用环节的质量管理规范执行情况开展检查，为行政执法提供技术支撑", .require⟩
theorem cases_0b9a2e7e1cb4_48 : Cases norm_0b9a2e7e1cb4_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市药品监管部门应当建立健全药品不良反应和医疗器械不良事件监测网络，完善工作制度，对不良反应和不良事件依法处理。 -/
def norm_0b9a2e7e1cb4_50 : Norm := ⟨"市药品监管部门", "建立健全药品不良反应和医疗器械不良事件监测网络，完善工作制度，对不良反应和不良事件依法处理", .require⟩
theorem cases_0b9a2e7e1cb4_50 : Cases norm_0b9a2e7e1cb4_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　药品监管部门应当建立市、区两级药品和医疗器械安全风险定期会商和专项会商机制，聚焦重点企业、品种和环节，收集识别风险信息，综合研判风险等级，及时采取针对性的预防和控制措施。 -/
def norm_0b9a2e7e1cb4_51 : Norm := ⟨"药品监管部门", "建立市、区两级药品和医疗器械安全风险定期会商和专项会商机制，聚焦重点企业、品种和环节，收集识别风险信息，综合研判风险等级，及时采取针对性的预防和控制措施", .require⟩
theorem cases_0b9a2e7e1cb4_51 : Cases norm_0b9a2e7e1cb4_51 .aligned .opposed := obligation _ _

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
-/
/- 原文节选　第二十二条　区人民政府应当根据国家和本市有关规定，配备与街道规模和工作需要相适应的社区工作者队伍，从事相关公共服务和管理工作。 -/
def norm_bc3d8a37042e_22 : Norm := ⟨"区人民政府", "根据国家和本市有关规定，配备与街道规模和工作需要相适应的社区工作者队伍，从事相关公共服务和管理工作", .require⟩
theorem cases_bc3d8a37042e_22 : Cases norm_bc3d8a37042e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　区人民政府应当建立健全街道办事处的工作考核机制。 -/
def norm_bc3d8a37042e_23 : Norm := ⟨"区人民政府", "建立健全街道办事处的工作考核机制", .require⟩
theorem cases_bc3d8a37042e_23 : Cases norm_bc3d8a37042e_23 .aligned .opposed := obligation _ _

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
-/
/- 原文节选　第六条　市人民政府应当将计量科技进步纳入国民经济和社会发展计划，鼓励开展计量科学技术研究，建立科学的量值溯源体系，健全高效的量值传递体制，推广使用先进的计量器具。 -/
def norm_65e3201e740e_6 : Norm := ⟨"市人民政府", "将计量科技进步纳入国民经济和社会发展计划，鼓励开展计量科学技术研究，建立科学的量值溯源体系，健全高效的量值传递体制，推广使用先进的计量器具", .require⟩
theorem cases_65e3201e740e_6 : Cases norm_65e3201e740e_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市计量行政部门应当根据经济建设、社会发展和科技进步的需要，统一制定本市建立社会公用计量标准器具的规划，经市人民政府批准后实施。 -/
def norm_65e3201e740e_10 : Norm := ⟨"市计量行政部门", "根据经济建设、社会发展和科技进步的需要，统一制定本市建立社会公用计量标准器具的规划，经市人民政府批准后实施", .require⟩
theorem cases_65e3201e740e_10 : Cases norm_65e3201e740e_10 .aligned .opposed := obligation _ _

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
-/
/- 原文节选　第七条　市人民政府有关部门应当加强对轨道交通建设资金、运营和综合开发收益等情况的监督。 -/
def norm_a0188ff8101d_7 : Norm := ⟨"市人民政府有关部门", "加强对轨道交通建设资金、运营和综合开发收益等情况的监督", .require⟩
theorem cases_a0188ff8101d_7 : Cases norm_a0188ff8101d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市发展改革行政管理部门应当会同市规划资源、建设、交通等相关行政管理部门组织编制轨道交通建设规划。 -/
def norm_a0188ff8101d_10 : Norm := ⟨"市发展改革行政管理部门", "会同市规划资源、建设、交通等相关行政管理部门组织编制轨道交通建设规划", .require⟩
theorem cases_a0188ff8101d_10 : Cases norm_a0188ff8101d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　轨道交通企业应当在轨道交通建设项目可行性研究阶段，对建设项目的安全风险及其对周边环境影响进行评估，并按照建设程序报批。 -/
def norm_a0188ff8101d_12 : Norm := ⟨"轨道交通企业", "在轨道交通建设项目可行性研究阶段，对建设项目的安全风险及其对周边环境影响进行评估，并按照建设程序报批", .require⟩
theorem cases_a0188ff8101d_12 : Cases norm_a0188ff8101d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　轨道交通企业应当设置售票、检票、自动扶梯、公共厕所、通风、照明、废物箱等轨道交通服务设施，并定期检查，及时维修、更新，保持完好，确保轨道交通设施处于可安全运行的状态。 -/
def norm_a0188ff8101d_16 : Norm := ⟨"轨道交通企业", "设置售票、检票、自动扶梯、公共厕所、通风、照明、废物箱等轨道交通服务设施，并定期检查，及时维修、更新，保持完好，确保轨道交通设施处于可安全运行的状态", .require⟩
theorem cases_a0188ff8101d_16 : Cases norm_a0188ff8101d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　轨道交通企业应当按照国家和本市规定的标准和要求，在轨道交通车站配套建设无障碍设施，设置指导和提示标志，并进行日常养护和维修。 -/
def norm_a0188ff8101d_18 : Norm := ⟨"轨道交通企业", "按照国家和本市规定的标准和要求，在轨道交通车站配套建设无障碍设施，设置指导和提示标志，并进行日常养护和维修", .require⟩
theorem cases_a0188ff8101d_18 : Cases norm_a0188ff8101d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市交通行政管理部门应当制定本市轨道交通运营服务规范，并向社会公布。 -/
def norm_a0188ff8101d_19 : Norm := ⟨"市交通行政管理部门", "制定本市轨道交通运营服务规范，并向社会公布", .require⟩
theorem cases_a0188ff8101d_19 : Cases norm_a0188ff8101d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　轨道交通企业应当根据轨道交通沿线乘客出行规律及变化，以及其他相关线路的列车运行情况，合理编制运营计划，报市交通行政管理部门备案。 -/
def norm_a0188ff8101d_20 : Norm := ⟨"轨道交通企业", "根据轨道交通沿线乘客出行规律及变化，以及其他相关线路的列车运行情况，合理编制运营计划，报市交通行政管理部门备案", .require⟩
theorem cases_a0188ff8101d_20 : Cases norm_a0188ff8101d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　区人民政府和轨道交通企业应当对各自责任区域加强市容和环境卫生管理。 -/
def norm_a0188ff8101d_23 : Norm := ⟨"区人民政府和轨道交通企业", "对各自责任区域加强市容和环境卫生管理", .require⟩
theorem cases_a0188ff8101d_23 : Cases norm_a0188ff8101d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市交通行政管理部门应当定期通过乘客满意度调查等形式，对轨道交通运营服务情况进行评价。 -/
def norm_a0188ff8101d_26 : Norm := ⟨"市交通行政管理部门", "定期通过乘客满意度调查等形式，对轨道交通运营服务情况进行评价", .require⟩
theorem cases_a0188ff8101d_26 : Cases norm_a0188ff8101d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市交通行政管理部门应当制定《轨道交通乘客守则》。 -/
def norm_a0188ff8101d_29 : Norm := ⟨"市交通行政管理部门", "制定《轨道交通乘客守则》", .require⟩
theorem cases_a0188ff8101d_29 : Cases norm_a0188ff8101d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　轨道交通企业应当设置报警、灭火、逃生、防汛、防爆、防护监视、紧急疏散照明、救援等器材和设备，定期检查、维护，按期更新，并保持完好。 -/
def norm_a0188ff8101d_36 : Norm := ⟨"轨道交通企业", "设置报警、灭火、逃生、防汛、防爆、防护监视、紧急疏散照明、救援等器材和设备，定期检查、维护，按期更新，并保持完好", .require⟩
theorem cases_a0188ff8101d_36 : Cases norm_a0188ff8101d_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　轨道交通企业应当建立相关制度，在安全保护区内组织日常巡查，同时按照技术审查意见，对第三十八条第一款有关作业的安全性进行日常监督，对作业项目相邻的轨道交通设施加强监护监测。 -/
def norm_a0188ff8101d_39 : Norm := ⟨"轨道交通企业", "建立相关制度，在安全保护区内组织日常巡查，同时按照技术审查意见，对第三十八条第一款有关作业的安全性进行日常监督，对作业项目相邻的轨道交通设施加强监护监测", .require⟩
theorem cases_a0188ff8101d_39 : Cases norm_a0188ff8101d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　轨道交通企业应当开展日常安全隐患排查，并定期对轨道交通设施进行安全检查。 -/
def norm_a0188ff8101d_42 : Norm := ⟨"轨道交通企业", "开展日常安全隐患排查，并定期对轨道交通设施进行安全检查", .require⟩
theorem cases_a0188ff8101d_42 : Cases norm_a0188ff8101d_42 .aligned .opposed := obligation _ _

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
-/
/- 原文节选　第九条　交通行政管理部门应当定期组织开展客流调查以及公共汽（电）车的线路普查，会同公安机关以及住房城乡建设等部门制定公共汽（电）车线路的新辟、调整、终止计划，优化公共汽（电）车客运线网，推进与轨道交通网络以及其他交通方式的有效融合和衔接，提高公共交通系统的整体效率。 -/
def norm_6554fedcb342_9 : Norm := ⟨"交通行政管理部门", "定期组织开展客流调查以及公共汽（电）车的线路普查，会同公安机关以及住房城乡建设等部门制定公共汽（电）车线路的新辟、调整、终止计划，优化公共汽（电）车客运线网，推进与轨道交通网络以及其他交通方式的有效融合和衔接，提高公共交通系统的整体效率", .require⟩
theorem cases_6554fedcb342_9 : Cases norm_6554fedcb342_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当根据本市交通发展规划、道路通行条件、道路交通管理和环境保护的实际情况，采取相应的车辆登记限制措施，并向社会公布。 -/
def norm_6554fedcb342_20 : Norm := ⟨"市人民政府", "根据本市交通发展规划、道路通行条件、道路交通管理和环境保护的实际情况，采取相应的车辆登记限制措施，并向社会公布", .require⟩
theorem cases_6554fedcb342_20 : Cases norm_6554fedcb342_20 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　公安机关应当根据本市道路停车泊位设置规划，在不影响道路交通安全、畅通的前提下，结合区域停车资源供求状况、道路通行条件和承载能力，经征求交通行政管理部门意见后，确定道路停车泊位设置方案。 -/
def norm_6554fedcb342_44 : Norm := ⟨"公安机关", "根据本市道路停车泊位设置规划，在不影响道路交通安全、畅通的前提下，结合区域停车资源供求状况、道路通行条件和承载能力，经征求交通行政管理部门意见后，确定道路停车泊位设置方案", .require⟩
theorem cases_6554fedcb342_44 : Cases norm_6554fedcb342_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　区人民政府应当指定专门管理部门设置非机动车道路停放点。 -/
def norm_6554fedcb342_45 : Norm := ⟨"区人民政府", "指定专门管理部门设置非机动车道路停放点", .require⟩
theorem cases_6554fedcb342_45 : Cases norm_6554fedcb342_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　区人民政府应当根据区域停车需求，加强公共停车场（库）的建设和管理。 -/
def norm_6554fedcb342_48 : Norm := ⟨"区人民政府", "根据区域停车需求，加强公共停车场（库）的建设和管理", .require⟩
theorem cases_6554fedcb342_48 : Cases norm_6554fedcb342_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　交通行政管理部门应当建立道路停车泊位的信息共享机制，推进停车诱导信息化系统建设。 -/
def norm_6554fedcb342_50 : Norm := ⟨"交通行政管理部门", "建立道路停车泊位的信息共享机制，推进停车诱导信息化系统建设", .require⟩
theorem cases_6554fedcb342_50 : Cases norm_6554fedcb342_50 .aligned .opposed := obligation _ _

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
-/
/- 原文节选　第四条　市交通行政管理部门应当按照法定程序，根据本市经济和社会发展的需要，编制道路运输发展规划和专业系统规划，分别纳入市国民经济和社会发展计划以及城市总体规划。 -/
def norm_2306ce51d710_4 : Norm := ⟨"市交通行政管理部门", "按照法定程序，根据本市经济和社会发展的需要，编制道路运输发展规划和专业系统规划，分别纳入市国民经济和社会发展计划以及城市总体规划", .require⟩
theorem cases_2306ce51d710_4 : Cases norm_2306ce51d710_4 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市交通行政管理部门应当会同市公安交通行政管理部门根据本市道路运输发展规划、货运市场需求以及市内道路交通条件，制定允许在市内全天通行的营业性货运车辆运力发展年度计划。 -/
def norm_2306ce51d710_18 : Norm := ⟨"市交通行政管理部门", "会同市公安交通行政管理部门根据本市道路运输发展规划、货运市场需求以及市内道路交通条件，制定允许在市内全天通行的营业性货运车辆运力发展年度计划", .require⟩
theorem cases_2306ce51d710_18 : Cases norm_2306ce51d710_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　机动车维修经营者应当在经营场所的醒目位置悬挂机动车维修范围标志牌，公示经营许可证、机动车维修工时定额和工时单价、材料配件进销价差率、机动车维修质量保证期。 -/
def norm_2306ce51d710_23 : Norm := ⟨"机动车维修经营者", "在经营场所的醒目位置悬挂机动车维修范围标志牌，公示经营许可证、机动车维修工时定额和工时单价、材料配件进销价差率、机动车维修质量保证期", .require⟩
theorem cases_2306ce51d710_23 : Cases norm_2306ce51d710_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　机动车维修经营者应当建立配件登记档案，记录配件的名称、供应商名称和地址、制造企业名称和地址、进货日期、进货单价等。 -/
def norm_2306ce51d710_25 : Norm := ⟨"机动车维修经营者", "建立配件登记档案，记录配件的名称、供应商名称和地址、制造企业名称和地址、进货日期、进货单价等", .require⟩
theorem cases_2306ce51d710_25 : Cases norm_2306ce51d710_25 .aligned .opposed := obligation _ _

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
-/
/- 原文节选　第二十一条　接受单位应当建立专门档案，完整记录遗体的利用情况。 -/
def norm_ab8a3b0368e8_21 : Norm := ⟨"接受单位", "建立专门档案，完整记录遗体的利用情况", .require⟩
theorem cases_ab8a3b0368e8_21 : Cases norm_ab8a3b0368e8_21 .aligned .opposed := obligation _ _

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
-/
/- 原文节选　第十条　野生动物保护主管部门应当与长江三角洲区域相关省、市野生动物保护主管部门建立沟通协调机制，重点在毗邻地区野生动物及其栖息地资源调查、特定野生动物物种保护、突发事件处置，以及案件管辖移送、异地调查、争议解决、裁量基准、行刑衔接、结果通报等执法方面加强协同合作。 -/
def norm_60f84f94d5f0_10 : Norm := ⟨"野生动物保护主管部门", "与长江三角洲区域相关省、市野生动物保护主管部门建立沟通协调机制，重点在毗邻地区野生动物及其栖息地资源调查、特定野生动物物种保护、突发事件处置，以及案件管辖移送、异地调查、争议解决、裁量基准、行刑衔接、结果通报等执法方面加强协同合作", .require⟩
theorem cases_60f84f94d5f0_10 : Cases norm_60f84f94d5f0_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　野生动物保护主管部门应当加强信息技术应用，按照国家和本市有关规定，定期组织或者委托有关科学研究机构对野生动物及其栖息地状况进行调查、监测和评估，建立健全野生动物及其栖息地档案。 -/
def norm_60f84f94d5f0_13 : Norm := ⟨"野生动物保护主管部门", "加强信息技术应用，按照国家和本市有关规定，定期组织或者委托有关科学研究机构对野生动物及其栖息地状况进行调查、监测和评估，建立健全野生动物及其栖息地档案", .require⟩
theorem cases_60f84f94d5f0_13 : Cases norm_60f84f94d5f0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市野生动物保护主管部门应当会同市发展改革、规划资源、生态环境、水务（海洋）、交通等有关部门以及相关区人民政府，根据调查、监测和评估结果，对拟列入市野生动物栖息地名录的野生动物栖息地编制保护方案。 -/
def norm_60f84f94d5f0_14 : Norm := ⟨"市野生动物保护主管部门", "会同市发展改革、规划资源、生态环境、水务（海洋）、交通等有关部门以及相关区人民政府，根据调查、监测和评估结果，对拟列入市野生动物栖息地名录的野生动物栖息地编制保护方案", .require⟩
theorem cases_60f84f94d5f0_14 : Cases norm_60f84f94d5f0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市野生动物保护主管部门应当制定市野生动物栖息地维护技术规范。 -/
def norm_60f84f94d5f0_16 : Norm := ⟨"市野生动物保护主管部门", "制定市野生动物栖息地维护技术规范", .require⟩
theorem cases_60f84f94d5f0_16 : Cases norm_60f84f94d5f0_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　野生动物保护主管部门和其他有关部门应当按照国家和本市有关规定，将有关组织和个人的相关信用信息归集至本市公共信用信息服务平台，依法采取守信激励和失信惩戒措施。 -/
def norm_60f84f94d5f0_31 : Norm := ⟨"野生动物保护主管部门和其他有关部门", "按照国家和本市有关规定，将有关组织和个人的相关信用信息归集至本市公共信用信息服务平台，依法采取守信激励和失信惩戒措施", .require⟩
theorem cases_60f84f94d5f0_31 : Cases norm_60f84f94d5f0_31 .aligned .opposed := obligation _ _

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
-/
/- 原文节选　第十条　市规划资源部门应当会同市发展改革、住房城乡建设管理部门和铁路安全监管部门，根据国土空间规划、铁路发展规划、选线专项规划，划定铁路线路规划控制线。 -/
def norm_3e5067337c17_10 : Norm := ⟨"市规划资源部门", "会同市发展改革、住房城乡建设管理部门和铁路安全监管部门，根据国土空间规划、铁路发展规划、选线专项规划，划定铁路线路规划控制线", .require⟩
theorem cases_3e5067337c17_10 : Cases norm_3e5067337c17_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　铁路建设单位应当在铁路建设项目可行性研究阶段，对项目建设过程中的建设工程本体的风险以及对毗邻建筑物、构筑物和其他管线、设施的安全影响等进行评估，并按照建设程序报批。 -/
def norm_3e5067337c17_11 : Norm := ⟨"铁路建设单位", "在铁路建设项目可行性研究阶段，对项目建设过程中的建设工程本体的风险以及对毗邻建筑物、构筑物和其他管线、设施的安全影响等进行评估，并按照建设程序报批", .require⟩
theorem cases_3e5067337c17_11 : Cases norm_3e5067337c17_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　铁路运输企业应当按照国家和本市有关规定，在铁路沿线重要区域、铁路车站重点部位安装符合标准的智能安全技术防范系统，并与公安机关联网。 -/
def norm_3e5067337c17_29 : Norm := ⟨"铁路运输企业", "按照国家和本市有关规定，在铁路沿线重要区域、铁路车站重点部位安装符合标准的智能安全技术防范系统，并与公安机关联网", .require⟩
theorem cases_3e5067337c17_29 : Cases norm_3e5067337c17_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市交通管理部门与上海铁路监督管理机构应当建立铁路安全管理协作机制。 -/
def norm_3e5067337c17_32 : Norm := ⟨"市交通管理部门与上海铁路监督管理机构", "建立铁路安全管理协作机制", .require⟩
theorem cases_3e5067337c17_32 : Cases norm_3e5067337c17_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市交通管理部门应当建立铁路与相邻交通设施设备管养协调机制，加强养护单位维修养护时间和周期的协同，提升设施设备的维修养护效率。 -/
def norm_3e5067337c17_33 : Norm := ⟨"市交通管理部门", "建立铁路与相邻交通设施设备管养协调机制，加强养护单位维修养护时间和周期的协同，提升设施设备的维修养护效率", .require⟩
theorem cases_3e5067337c17_33 : Cases norm_3e5067337c17_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　铁路运输企业应当依法制定防范和应对处置恐怖活动的预案，加强铁路重点设施和场所的技防、物防建设，落实反恐怖主义工作责任制。 -/
def norm_3e5067337c17_36 : Norm := ⟨"铁路运输企业", "依法制定防范和应对处置恐怖活动的预案，加强铁路重点设施和场所的技防、物防建设，落实反恐怖主义工作责任制", .require⟩
theorem cases_3e5067337c17_36 : Cases norm_3e5067337c17_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　铁路安全监管部门应当与长江三角洲区域相关省、市有关部门以及相关铁路运输企业建立铁路安全管理沟通协调合作机制，统筹协调区域铁路安全管理重大问题，构建长江三角洲区域信息互通、资源共享、联勤联动的安全管理体系，共同维护良好的铁路安全环境和秩序。 -/
def norm_3e5067337c17_37 : Norm := ⟨"铁路安全监管部门", "与长江三角洲区域相关省、市有关部门以及相关铁路运输企业建立铁路安全管理沟通协调合作机制，统筹协调区域铁路安全管理重大问题，构建长江三角洲区域信息互通、资源共享、联勤联动的安全管理体系，共同维护良好的铁路安全环境和秩序", .require⟩
theorem cases_3e5067337c17_37 : Cases norm_3e5067337c17_37 .aligned .opposed := obligation _ _

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
-/
/- 原文节选　第四条　各级人民政府应当加强对防汛工作的统一领导，组织有关部门、单位，动员社会力量，做好防汛工作。 -/
def norm_80cb2a349fed_4 : Norm := ⟨"各级人民政府", "加强对防汛工作的统一领导，组织有关部门、单位，动员社会力量，做好防汛工作", .require⟩
theorem cases_80cb2a349fed_4 : Cases norm_80cb2a349fed_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府和水行政主管部门应当加强防汛安全的宣传，提高市民的防汛安全意识。 -/
def norm_80cb2a349fed_7 : Norm := ⟨"各级人民政府和水行政主管部门", "加强防汛安全的宣传，提高市民的防汛安全意识", .require⟩
theorem cases_80cb2a349fed_7 : Cases norm_80cb2a349fed_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　水行政主管部门应当根据防汛预案的要求，制订防汛工程设施的运行方案。 -/
def norm_80cb2a349fed_18 : Norm := ⟨"水行政主管部门", "根据防汛预案的要求，制订防汛工程设施的运行方案", .require⟩
theorem cases_80cb2a349fed_18 : Cases norm_80cb2a349fed_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　有防汛任务的部门和单位应当按照各自的职责，加强汛期安全检查。 -/
def norm_80cb2a349fed_36 : Norm := ⟨"有防汛任务的部门和单位", "按照各自的职责，加强汛期安全检查", .require⟩
theorem cases_80cb2a349fed_36 : Cases norm_80cb2a349fed_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市和区人民政府应当组织民防、民政、文化旅游、教育、体育等有关部门，落实避灾安置场所。 -/
def norm_80cb2a349fed_43 : Norm := ⟨"市和区人民政府", "组织民防、民政、文化旅游、教育、体育等有关部门，落实避灾安置场所", .require⟩
theorem cases_80cb2a349fed_43 : Cases norm_80cb2a349fed_43 .aligned .opposed := obligation _ _

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
-/
/- 原文节选　第四条　市人民政府应当加强对本市非机动车安全管理工作的领导，建立工作协调、督导机制，并保障工作所需经费。 -/
def norm_6ce655c35f24_4 : Norm := ⟨"市人民政府", "加强对本市非机动车安全管理工作的领导，建立工作协调、督导机制，并保障工作所需经费", .require⟩
theorem cases_6ce655c35f24_4 : Cases norm_6ce655c35f24_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　本市非机动车相关行业组织应当加强行业自律管理，组织制定行业自律公约，引导、协调、监督会员单位依法从事非机动车生产、销售活动或者在经营活动中安全使用非机动车。 -/
def norm_6ce655c35f24_6 : Norm := ⟨"本市非机动车相关行业组织", "加强行业自律管理，组织制定行业自律公约，引导、协调、监督会员单位依法从事非机动车生产、销售活动或者在经营活动中安全使用非机动车", .require⟩
theorem cases_6ce655c35f24_6 : Cases norm_6ce655c35f24_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及相关行政管理部门应当结合非机动车安全管理工作，开展道路交通安全和消防安全等法律、法规、规章的宣传教育，增强公众的安全意识和文明素养。 -/
def norm_6ce655c35f24_9 : Norm := ⟨"各级人民政府及相关行政管理部门", "结合非机动车安全管理工作，开展道路交通安全和消防安全等法律、法规、规章的宣传教育，增强公众的安全意识和文明素养", .require⟩
theorem cases_6ce655c35f24_9 : Cases norm_6ce655c35f24_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关应当将非机动车登记的条件、程序、需提交的材料和申请表示范文本等向社会公布，并采取增设登记办理点、简化办理程序和材料以及网上办理等方式，为公众办理非机动车登记提供便利。 -/
def norm_6ce655c35f24_15 : Norm := ⟨"公安机关", "将非机动车登记的条件、程序、需提交的材料和申请表示范文本等向社会公布，并采取增设登记办理点、简化办理程序和材料以及网上办理等方式，为公众办理非机动车登记提供便利", .require⟩
theorem cases_6ce655c35f24_15 : Cases norm_6ce655c35f24_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市交通管理部门应当会同市公安、规划资源等部门编制慢行交通发展规划，指导区域慢行交通及配套设施规划、建设，完善系统、连续的非机动车道网络，优化非机动车标志、标线配置，加强轨道交通站点周边非机动车道的建设和管理。 -/
def norm_6ce655c35f24_17 : Norm := ⟨"市交通管理部门", "会同市公安、规划资源等部门编制慢行交通发展规划，指导区域慢行交通及配套设施规划、建设，完善系统、连续的非机动车道网络，优化非机动车标志、标线配置，加强轨道交通站点周边非机动车道的建设和管理", .require⟩
theorem cases_6ce655c35f24_17 : Cases norm_6ce655c35f24_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　区人民政府应当根据非机动车道路停放点设置规范，编制本区非机动车道路停放点的设置规划，指定专门管理部门落实非机动车道路停放点的设置工作，并组建专门管理队伍，加强非机动车道路停放点的日常管理。 -/
def norm_6ce655c35f24_24 : Norm := ⟨"区人民政府", "根据非机动车道路停放点设置规范，编制本区非机动车道路停放点的设置规划，指定专门管理部门落实非机动车道路停放点的设置工作，并组建专门管理队伍，加强非机动车道路停放点的日常管理", .require⟩
theorem cases_6ce655c35f24_24 : Cases norm_6ce655c35f24_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市住房城乡建设管理部门应当会同相关部门组织制定本市住宅小区非机动车集中停放场所及充电设施配套建设标准。 -/
def norm_6ce655c35f24_26 : Norm := ⟨"市住房城乡建设管理部门", "会同相关部门组织制定本市住宅小区非机动车集中停放场所及充电设施配套建设标准", .require⟩
theorem cases_6ce655c35f24_26 : Cases norm_6ce655c35f24_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　互联网租赁自行车运营企业应当加强对互联网租赁自行车的日常调度，及时平衡区域潮汐车辆供给。 -/
def norm_6ce655c35f24_31 : Norm := ⟨"互联网租赁自行车运营企业", "加强对互联网租赁自行车的日常调度，及时平衡区域潮汐车辆供给", .require⟩
theorem cases_6ce655c35f24_31 : Cases norm_6ce655c35f24_31 .aligned .opposed := obligation _ _

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
-/
/- 原文节选　第十二条　文化行政管理部门应当建立非物质文化遗产档案及相关数据库。 -/
def norm_866ab8169fa6_12 : Norm := ⟨"文化行政管理部门", "建立非物质文化遗产档案及相关数据库", .require⟩
theorem cases_866ab8169fa6_12 : Cases norm_866ab8169fa6_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　学校应当采取课堂教学与社会实践相结合的方法，通过将非物质文化遗产内容融入相关课程，或者与特色课程相结合、开设校本课程等方式，向学生普及非物质文化遗产知识。 -/
def norm_866ab8169fa6_35 : Norm := ⟨"学校", "采取课堂教学与社会实践相结合的方法，通过将非物质文化遗产内容融入相关课程，或者与特色课程相结合、开设校本课程等方式，向学生普及非物质文化遗产知识", .require⟩
theorem cases_866ab8169fa6_35 : Cases norm_866ab8169fa6_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　文化行政管理部门应当会同相关部门对濒临消失的非物质文化遗产代表性项目的代表性传承人和后继人才，予以重点扶持和培养。 -/
def norm_866ab8169fa6_40 : Norm := ⟨"文化行政管理部门", "会同相关部门对濒临消失的非物质文化遗产代表性项目的代表性传承人和后继人才，予以重点扶持和培养", .require⟩
theorem cases_866ab8169fa6_40 : Cases norm_866ab8169fa6_40 .aligned .opposed := obligation _ _

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
-/
/- 原文节选　第十五条　音像出版单位应当根据批准的选题计划出版音像制品。 -/
def norm_1b77d9107148_15 : Norm := ⟨"音像出版单位", "根据批准的选题计划出版音像制品", .require⟩
theorem cases_1b77d9107148_15 : Cases norm_1b77d9107148_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　音像出版单位应当在出版的音像制品及其包装的明显位置，标明出版单位的名称、地址、版号以及出版时间、著作权人姓名等事项。 -/
def norm_1b77d9107148_17 : Norm := ⟨"音像出版单位", "在出版的音像制品及其包装的明显位置，标明出版单位的名称、地址、版号以及出版时间、著作权人姓名等事项", .require⟩
theorem cases_1b77d9107148_17 : Cases norm_1b77d9107148_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　音像出版单位不得向任何单位或者个人转让、出租、出售本单位的名称或者版号。 -/
def norm_1b77d9107148_18 : Norm := ⟨"音像出版单位", "向任何单位或者个人转让、出租、出售本单位的名称或者版号", .forbid⟩
theorem cases_1b77d9107148_18 : Cases norm_1b77d9107148_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　音像出版单位应当按照有关规定向国家图书馆、中国版本图书馆、国家以及市出版主管部门送交样品。 -/
def norm_1b77d9107148_19 : Norm := ⟨"音像出版单位", "按照有关规定向国家图书馆、中国版本图书馆、国家以及市出版主管部门送交样品", .require⟩
theorem cases_1b77d9107148_19 : Cases norm_1b77d9107148_19 .aligned .opposed := obligation _ _

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
-/
/- 原文节选　第三十八条　各级政府财政部门应当按照国家有关规定，按年度编制以权责发生制为基础的政府综合财务报告，报告政府整体财务状况、运行情况和财政中长期可持续性情况，报本级人大常委会和乡、镇人大主席团备案。 -/
def norm_9b22b1f1488f_38 : Norm := ⟨"各级政府财政部门", "按照国家有关规定，按年度编制以权责发生制为基础的政府综合财务报告，报告政府整体财务状况、运行情况和财政中长期可持续性情况，报本级人大常委会和乡、镇人大主席团备案", .require⟩
theorem cases_9b22b1f1488f_38 : Cases norm_9b22b1f1488f_38 .aligned .opposed := obligation _ _

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
-/
/- 原文节选　第二十三条　中小学校应当充分发挥法律顾问的职能作用，提高保护未成年人和预防未成年人犯罪工作的专业能力。 -/
def norm_861079669184_23 : Norm := ⟨"中小学校", "充分发挥法律顾问的职能作用，提高保护未成年人和预防未成年人犯罪工作的专业能力", .require⟩
theorem cases_861079669184_23 : Cases norm_861079669184_23 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　学校应当成立学生欺凌治理委员会，完善学生欺凌发现和处置的工作流程，严格排查并及时消除可能导致学生欺凌行为的各种隐患，接受学生欺凌事件的举报与申诉，及时开展调查与认定。 -/
def norm_861079669184_41 : Norm := ⟨"学校", "成立学生欺凌治理委员会，完善学生欺凌发现和处置的工作流程，严格排查并及时消除可能导致学生欺凌行为的各种隐患，接受学生欺凌事件的举报与申诉，及时开展调查与认定", .require⟩
theorem cases_861079669184_41 : Cases norm_861079669184_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　专门学校应当加强专门教育的课程建设，完善教研制度，保证教育教学质量，并根据未成年学生的情况开展相应的职业教育，培养学生的职业技能。 -/
def norm_861079669184_47 : Norm := ⟨"专门学校", "加强专门教育的课程建设，完善教研制度，保证教育教学质量，并根据未成年学生的情况开展相应的职业教育，培养学生的职业技能", .require⟩
theorem cases_861079669184_47 : Cases norm_861079669184_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　专门学校应当依法保障未成年学生及其父母或者其他监护人的合法权利。 -/
def norm_861079669184_49 : Norm := ⟨"专门学校", "依法保障未成年学生及其父母或者其他监护人的合法权利", .require⟩
theorem cases_861079669184_49 : Cases norm_861079669184_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　司法行政部门应当依法履行对未成年人的安置帮教工作职责。 -/
def norm_861079669184_55 : Norm := ⟨"司法行政部门", "依法履行对未成年人的安置帮教工作职责", .require⟩
theorem cases_861079669184_55 : Cases norm_861079669184_55 .aligned .opposed := obligation _ _

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
-/
/- 原文节选　第九条　与食品有关的行业组织应当加强行业自律，按照章程建立健全行业规范和奖惩机制，提供食品安全信息、技术、培训等服务，引导和督促食品生产经营者依法生产经营，推动行业诚信建设，宣传、普及食品安全知识，为政府完善食品安全管理制度提出意见和建议。 -/
def norm_aabc3adf7d85_9 : Norm := ⟨"与食品有关的行业组织", "加强行业自律，按照章程建立健全行业规范和奖惩机制，提供食品安全信息、技术、培训等服务，引导和督促食品生产经营者依法生产经营，推动行业诚信建设，宣传、普及食品安全知识，为政府完善食品安全管理制度提出意见和建议", .require⟩
theorem cases_aabc3adf7d85_9 : Cases norm_aabc3adf7d85_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市卫生健康部门应当会同市市场监督管理、农业农村等部门根据国家和本市食品安全风险监测和风险评估工作的需要，加强食品安全风险监测和风险评估能力建设，建立和完善食品安全风险监测和风险评估体系。 -/
def norm_aabc3adf7d85_13 : Norm := ⟨"市卫生健康部门", "会同市市场监督管理、农业农村等部门根据国家和本市食品安全风险监测和风险评估工作的需要，加强食品安全风险监测和风险评估能力建设，建立和完善食品安全风险监测和风险评估体系", .require⟩
theorem cases_aabc3adf7d85_13 : Cases norm_aabc3adf7d85_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市卫生健康部门应当会同市市场监督管理、农业农村等部门根据国家食品安全风险监测计划和实际情况，制定、调整本市食品安全风险监测方案，报国务院卫生行政部门备案并实施。 -/
def norm_aabc3adf7d85_14 : Norm := ⟨"市卫生健康部门", "会同市市场监督管理、农业农村等部门根据国家食品安全风险监测计划和实际情况，制定、调整本市食品安全风险监测方案，报国务院卫生行政部门备案并实施", .require⟩
theorem cases_aabc3adf7d85_14 : Cases norm_aabc3adf7d85_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　食品生产经营者应当严格按照食品安全标准使用食品添加剂。 -/
def norm_aabc3adf7d85_26 : Norm := ⟨"食品生产经营者", "严格按照食品安全标准使用食品添加剂", .require⟩
theorem cases_aabc3adf7d85_26 : Cases norm_aabc3adf7d85_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　高风险食品生产经营企业应当建立主要原料和食品供应商检查评价制度，定期或者随机对主要原料和食品供应商的食品安全状况进行检查评价，并做好记录。 -/
def norm_aabc3adf7d85_27 : Norm := ⟨"高风险食品生产经营企业", "建立主要原料和食品供应商检查评价制度，定期或者随机对主要原料和食品供应商的食品安全状况进行检查评价，并做好记录", .require⟩
theorem cases_aabc3adf7d85_27 : Cases norm_aabc3adf7d85_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　食品生产经营者应当建立临近保质期食品和食品添加剂管理制度，将临近保质期的食品和食品添加剂集中存放、陈列、出售，并作出醒目提示。 -/
def norm_aabc3adf7d85_29 : Norm := ⟨"食品生产经营者", "建立临近保质期食品和食品添加剂管理制度，将临近保质期的食品和食品添加剂集中存放、陈列、出售，并作出醒目提示", .require⟩
theorem cases_aabc3adf7d85_29 : Cases norm_aabc3adf7d85_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　食品生产经营者应当自行组织或者委托社会培训机构、行业协会，对本单位的从业人员进行上岗前和在岗期间的食品安全知识培训，学习食品安全法律、法规、规章、标准和食品安全知识，并建立培训档案。 -/
def norm_aabc3adf7d85_31 : Norm := ⟨"食品生产经营者", "自行组织或者委托社会培训机构、行业协会，对本单位的从业人员进行上岗前和在岗期间的食品安全知识培训，学习食品安全法律、法规、规章、标准和食品安全知识，并建立培训档案", .require⟩
theorem cases_aabc3adf7d85_31 : Cases norm_aabc3adf7d85_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　食品生产经营者应当建立并执行从业人员健康管理制度。 -/
def norm_aabc3adf7d85_32 : Norm := ⟨"食品生产经营者", "建立并执行从业人员健康管理制度", .require⟩
theorem cases_aabc3adf7d85_32 : Cases norm_aabc3adf7d85_32 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　各级人民政府应当根据实际需要统筹规划、合理布局，建设适合食品生产加工小作坊从事食品生产加工活动的集中食品加工场所。 -/
def norm_aabc3adf7d85_57 : Norm := ⟨"各级人民政府", "根据实际需要统筹规划、合理布局，建设适合食品生产加工小作坊从事食品生产加工活动的集中食品加工场所", .require⟩
theorem cases_aabc3adf7d85_57 : Cases norm_aabc3adf7d85_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　区人民政府应当按照方便群众、合理布局的原则，确定相应的固定经营场所，并制定相关鼓励措施，引导食品摊贩进入集中交易市场、店铺等固定场所经营。 -/
def norm_aabc3adf7d85_64 : Norm := ⟨"区人民政府", "按照方便群众、合理布局的原则，确定相应的固定经营场所，并制定相关鼓励措施，引导食品摊贩进入集中交易市场、店铺等固定场所经营", .require⟩
theorem cases_aabc3adf7d85_64 : Cases norm_aabc3adf7d85_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　区市场监督管理部门应当加强对食品摊贩遵守食品安全管理规定的指导和监督管理。 -/
def norm_aabc3adf7d85_68 : Norm := ⟨"区市场监督管理部门", "加强对食品摊贩遵守食品安全管理规定的指导和监督管理", .require⟩
theorem cases_aabc3adf7d85_68 : Cases norm_aabc3adf7d85_68 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　食品生产经营者应当按照食品安全法律、法规、规章、标准或者技术规范，制定和落实食品安全事故防范措施，及时消除食品安全隐患，防止食物中毒等食品安全事故的发生。 -/
def norm_aabc3adf7d85_69 : Norm := ⟨"食品生产经营者", "按照食品安全法律、法规、规章、标准或者技术规范，制定和落实食品安全事故防范措施，及时消除食品安全隐患，防止食物中毒等食品安全事故的发生", .require⟩
theorem cases_aabc3adf7d85_69 : Cases norm_aabc3adf7d85_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　发生食品安全事故的单位应当立即对导致或者可能导致食品安全事故的食品及原料、工具、设备等采取封存等控制措施，防止事故扩大。 -/
def norm_aabc3adf7d85_74 : Norm := ⟨"发生食品安全事故的单位", "立即对导致或者可能导致食品安全事故的食品及原料、工具、设备等采取封存等控制措施，防止事故扩大", .require⟩
theorem cases_aabc3adf7d85_74 : Cases norm_aabc3adf7d85_74 .aligned .opposed := obligation _ _

/- 原文节选　第八十条　市场监督管理部门应当建立食品生产经营者、网络食品交易第三方平台提供者食品安全信用档案，记录许可和备案、日常监督检查结果、违法行为查处等情况，依法向社会公布并实时更新。 -/
def norm_aabc3adf7d85_80 : Norm := ⟨"市场监督管理部门", "建立食品生产经营者、网络食品交易第三方平台提供者食品安全信用档案，记录许可和备案、日常监督检查结果、违法行为查处等情况，依法向社会公布并实时更新", .require⟩
theorem cases_aabc3adf7d85_80 : Cases norm_aabc3adf7d85_80 .aligned .opposed := obligation _ _

/- 原文节选　第八十四条　市场监督管理部门应当按照职责，对未依法取得相关许可证件或者未依法进行临时备案、信息登记，从事食品、食品添加剂、食品相关产品生产经营的行为（以下简称无证生产经营行为）进行查处。 -/
def norm_aabc3adf7d85_84 : Norm := ⟨"市场监督管理部门", "按照职责，对未依法取得相关许可证件或者未依法进行临时备案、信息登记，从事食品、食品添加剂、食品相关产品生产经营的行为（以下简称无证生产经营行为）进行查处", .require⟩
theorem cases_aabc3adf7d85_84 : Cases norm_aabc3adf7d85_84 .aligned .opposed := obligation _ _

/- 原文节选　第八十六条　市场监督管理等部门应当加强对幼儿园、中小学校周边食品安全的监督管理，依法查处影响儿童、中小学生身体健康和生命安全的食品生产经营行为。 -/
def norm_aabc3adf7d85_86 : Norm := ⟨"市场监督管理等部门", "加强对幼儿园、中小学校周边食品安全的监督管理，依法查处影响儿童、中小学生身体健康和生命安全的食品生产经营行为", .require⟩
theorem cases_aabc3adf7d85_86 : Cases norm_aabc3adf7d85_86 .aligned .opposed := obligation _ _

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
-/
/- 原文节选　第三条　市和区人民政府应当将饮用水水源保护纳入国民经济和社会发展规划，加大对饮用水水源保护的投入，合理调整饮用水水源保护地区的产业结构和布局，采取措施推进本市集约化供水进程，促进经济建设和饮用水水源保护协调发展。 -/
def norm_7cffcf441d6c_3 : Norm := ⟨"市和区人民政府", "将饮用水水源保护纳入国民经济和社会发展规划，加大对饮用水水源保护的投入，合理调整饮用水水源保护地区的产业结构和布局，采取措施推进本市集约化供水进程，促进经济建设和饮用水水源保护协调发展", .require⟩
theorem cases_7cffcf441d6c_3 : Cases norm_7cffcf441d6c_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市生态环境部门应当会同市发展改革、水务、卫生、规划国土资源等有关行政管理部门根据本市国民经济和社会发展规划、水环境功能区划，组织编制饮用水水源保护规划，报市人民政府批准后实施。 -/
def norm_7cffcf441d6c_8 : Norm := ⟨"市生态环境部门", "会同市发展改革、水务、卫生、规划国土资源等有关行政管理部门根据本市国民经济和社会发展规划、水环境功能区划，组织编制饮用水水源保护规划，报市人民政府批准后实施", .require⟩
theorem cases_7cffcf441d6c_8 : Cases norm_7cffcf441d6c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生态环境部门应当会同有关部门加强对饮用水水源准保护区内排污口的管理。 -/
def norm_7cffcf441d6c_15 : Norm := ⟨"生态环境部门", "会同有关部门加强对饮用水水源准保护区内排污口的管理", .require⟩
theorem cases_7cffcf441d6c_15 : Cases norm_7cffcf441d6c_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市和区人民政府应当组织编制饮用水水源污染事故处理应急预案，建立专业应急救援队伍，配备应急救援设施设备。 -/
def norm_7cffcf441d6c_23 : Norm := ⟨"市和区人民政府", "组织编制饮用水水源污染事故处理应急预案，建立专业应急救援队伍，配备应急救援设施设备", .require⟩
theorem cases_7cffcf441d6c_23 : Cases norm_7cffcf441d6c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市和区人民政府应当完善饮用水供水管网建设，采取措施保护备用取水口周边环境。 -/
def norm_7cffcf441d6c_26 : Norm := ⟨"市和区人民政府", "完善饮用水供水管网建设，采取措施保护备用取水口周边环境", .require⟩
theorem cases_7cffcf441d6c_26 : Cases norm_7cffcf441d6c_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty

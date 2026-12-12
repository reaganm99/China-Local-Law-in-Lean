import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关主管部门应当加强泉州世界遗产相关名称、标识和文化品牌的建设、传播及保护，推动商标、域名注册和相关知识产权保护。
并列两项任务
-/
def check_706626cb4662_29 : Rule := ⟨"市、县（市、区）人民政府及其有关主管部门", "加强泉州世界遗产相关名称、标识和文化品牌的建设、传播及保护", "推动商标、域名注册和相关知识产权保护", []⟩
theorem rule_706626cb4662_29 (x : Record) :
    review check_706626cb4662_29 x = .missing ↔ gap check_706626cb4662_29 x :=
  missing_iff check_706626cb4662_29 x
example : tests check_706626cb4662_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第六条（节选）　市、鲤城区人民政府应当建立公众参与制度，鼓励、支持单位和个人通过捐赠、投资、技术服务、志愿服务等方式参与骑楼建筑的保护和利用。
并列两项任务
-/
def check_b690f3e35f83_6 : Rule := ⟨"市、鲤城区人民政府", "建立公众参与制度", "鼓励、支持单位和个人通过捐赠、投资、技术服务、志愿服务等方式参与骑楼建筑的保护和利用", []⟩
theorem rule_b690f3e35f83_6 (x : Record) :
    review check_b690f3e35f83_6 x = .missing ↔ gap check_b690f3e35f83_6 x :=
  missing_iff check_b690f3e35f83_6 x
example : tests check_b690f3e35f83_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第十条（节选）　市人民政府应当组织专家根据历史、文化艺术和科学价值以及完好程度对骑楼建筑进行评定，制定并公布具体分类保护办法。
并列两项任务
-/
def check_b690f3e35f83_10 : Rule := ⟨"市人民政府", "组织专家根据历史、文化艺术和科学价值以及完好程度对骑楼建筑进行评定", "制定并公布具体分类保护办法", []⟩
theorem rule_b690f3e35f83_10 (x : Record) :
    review check_b690f3e35f83_10 x = .missing ↔ gap check_b690f3e35f83_10 x :=
  missing_iff check_b690f3e35f83_10 x
example : tests check_b690f3e35f83_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第十二条（节选）　市、县（市、区）人民政府应当优化土地供应机制，统筹配置土地资源要素，保障包括民营经济组织在内的各类经济组织的合理用地需求。
并列三项任务
-/
def check_57af5347c9e1_12 : Rule := ⟨"市、县（市、区）人民政府", "优化土地供应机制", "统筹配置土地资源要素", ["保障包括民营经济组织在内的各类经济组织的合理用地需求"]⟩
theorem rule_57af5347c9e1_12 (x : Record) :
    review check_57af5347c9e1_12 x = .missing ↔ gap check_57af5347c9e1_12 x :=
  missing_iff check_57af5347c9e1_12 x
example : tests check_57af5347c9e1_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第十四条（节选）　数据管理等有关部门应当构建标准统一、管理协同的公共数据资源体系，组织相关公共数据持有单位制定并向社会公布公共数据开放开发目录和申请流程；
并列两项任务
-/
def check_57af5347c9e1_14 : Rule := ⟨"数据管理等有关部门", "构建标准统一、管理协同的公共数据资源体系", "组织相关公共数据持有单位制定并向社会公布公共数据开放开发目录和申请流程", []⟩
theorem rule_57af5347c9e1_14 (x : Record) :
    review check_57af5347c9e1_14 x = .missing ↔ gap check_57af5347c9e1_14 x :=
  missing_iff check_57af5347c9e1_14 x
example : tests check_57af5347c9e1_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关部门应当加强品牌培育，健全品牌保护机制，完善宣传推广与维权保护服务措施。
并列三项任务
-/
def check_57af5347c9e1_23 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强品牌培育", "健全品牌保护机制", ["完善宣传推广与维权保护服务措施"]⟩
theorem rule_57af5347c9e1_23 (x : Record) :
    review check_57af5347c9e1_23 x = .missing ↔ gap check_57af5347c9e1_23 x :=
  missing_iff check_57af5347c9e1_23 x
example : tests check_57af5347c9e1_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当支持民营经济组织依法参与团体标准、地方标准、行业标准、国家标准和国际标准制定，加强标准化专业人才培育，提供标准制定指导服务，推动先进企业标准转化为团体标准、地方标准和国家标准等。
并列四项任务
-/
def check_57af5347c9e1_24 : Rule := ⟨"市、县（市、区）人民政府", "支持民营经济组织依法参与团体标准、地方标准、行业标准、国家标准和国际标准制定", "加强标准化专业人才培育", ["提供标准制定指导服务", "推动先进企业标准转化为团体标准、地方标准和国家标准等"]⟩
theorem rule_57af5347c9e1_24 (x : Record) :
    review check_57af5347c9e1_24 x = .missing ↔ gap check_57af5347c9e1_24 x :=
  missing_iff check_57af5347c9e1_24 x
example : tests check_57af5347c9e1_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当完善民营经济组织海外综合服务体系，支持、推动律师事务所、会计师事务所、咨询等专业机构为民营经济组织开展跨境合作提供合规指导、政策解读、风险预警、经营指引等服务。
并列两项任务
-/
def check_57af5347c9e1_26 : Rule := ⟨"市、县（市、区）人民政府", "完善民营经济组织海外综合服务体系", "支持、推动律师事务所、会计师事务所、咨询等专业机构为民营经济组织开展跨境合作提供合规指导、政策解读、风险预警、经营指引等服务", []⟩
theorem rule_57af5347c9e1_26 (x : Record) :
    review check_57af5347c9e1_26 x = .missing ↔ gap check_57af5347c9e1_26 x :=
  missing_iff check_57af5347c9e1_26 x
example : tests check_57af5347c9e1_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第三十条（节选）　市、县（市、区）人民政府及其有关部门应当健全教育、科技、人才发展一体推进的协调机制，建立拔尖科技创新人才发现和培养机制，引进、培育科技领军人才和高水平创新创业团队。
并列三项任务
-/
def check_57af5347c9e1_30 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "健全教育、科技、人才发展一体推进的协调机制", "建立拔尖科技创新人才发现和培养机制", ["引进、培育科技领军人才和高水平创新创业团队"]⟩
theorem rule_57af5347c9e1_30 (x : Record) :
    review check_57af5347c9e1_30 x = .missing ↔ gap check_57af5347c9e1_30 x :=
  missing_iff check_57af5347c9e1_30 x
example : tests check_57af5347c9e1_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第三十二条（节选）　科技等有关部门应当完善科技成果转化交易平台，推进科技成果评估、挂牌、交易、托管、投融资等市场化建设；
并列两项任务
-/
def check_57af5347c9e1_32 : Rule := ⟨"科技等有关部门", "完善科技成果转化交易平台", "推进科技成果评估、挂牌、交易、托管、投融资等市场化建设", []⟩
theorem rule_57af5347c9e1_32 (x : Record) :
    review check_57af5347c9e1_32 x = .missing ↔ gap check_57af5347c9e1_32 x :=
  missing_iff check_57af5347c9e1_32 x
example : tests check_57af5347c9e1_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第三十五条（节选）　发展改革、工业和信息化、科技等有关部门应当制定新兴产业和未来产业发展规划，明确发展重点、空间布局和保障措施。
并列两项任务
-/
def check_57af5347c9e1_35 : Rule := ⟨"发展改革、工业和信息化、科技等有关部门", "制定新兴产业和未来产业发展规划", "明确发展重点、空间布局和保障措施", []⟩
theorem rule_57af5347c9e1_35 (x : Record) :
    review check_57af5347c9e1_35 x = .missing ↔ gap check_57af5347c9e1_35 x :=
  missing_iff check_57af5347c9e1_35 x
example : tests check_57af5347c9e1_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第四十二条（节选）　市、县（市、区）人民政府及其有关部门应当统筹推进交通、水利、能源、信息、市政等现代化基础设施建设，加强跨境区域物流网、跨境电商物流体系和综合物流中心建设，构建内外联通的现代化综合交通网络。
并列三项任务
-/
def check_57af5347c9e1_42 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "统筹推进交通、水利、能源、信息、市政等现代化基础设施建设", "加强跨境区域物流网、跨境电商物流体系和综合物流中心建设", ["构建内外联通的现代化综合交通网络"]⟩
theorem rule_57af5347c9e1_42 (x : Record) :
    review check_57af5347c9e1_42 x = .missing ↔ gap check_57af5347c9e1_42 x :=
  missing_iff check_57af5347c9e1_42 x
example : tests check_57af5347c9e1_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第十五条（节选）　保护责任人应当开展日常巡查、保养和维护，落实防火、防盗、防自然灾害等安全措施；
并列两项任务
-/
def check_498a603c3610_15 : Rule := ⟨"保护责任人", "开展日常巡查、保养和维护", "落实防火、防盗、防自然灾害等安全措施", []⟩
theorem rule_498a603c3610_15 (x : Record) :
    review check_498a603c3610_15 x = .missing ↔ gap check_498a603c3610_15 x :=
  missing_iff check_498a603c3610_15 x
example : tests check_498a603c3610_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第二十九条（节选）　档案主管部门、侨批档案保管单位应当建立侨批档案利用工作机制，发挥侨批档案服务社会的重要作用。
并列两项任务
-/
def check_498a603c3610_29 : Rule := ⟨"档案主管部门、侨批档案保管单位", "建立侨批档案利用工作机制", "发挥侨批档案服务社会的重要作用", []⟩
theorem rule_498a603c3610_29 (x : Record) :
    review check_498a603c3610_29 x = .missing ↔ gap check_498a603c3610_29 x :=
  missing_iff check_498a603c3610_29 x
example : tests check_498a603c3610_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加强对华侨文化旅游的统筹规划，采取措施活化利用各类华侨历史遗存；
并列两项任务
-/
def check_498a603c3610_30 : Rule := ⟨"市、县（市、区）人民政府", "加强对华侨文化旅游的统筹规划", "采取措施活化利用各类华侨历史遗存", []⟩
theorem rule_498a603c3610_30 (x : Record) :
    review check_498a603c3610_30 x = .missing ↔ gap check_498a603c3610_30 x :=
  missing_iff check_498a603c3610_30 x
example : tests check_498a603c3610_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立联合执法机制，加强历史文化名城保护利用的监督检查，及时制止、依法查处违法行为。
并列三项任务
-/
def check_5233eeaf1b03_32 : Rule := ⟨"市、县（市、区）人民政府", "建立联合执法机制", "加强历史文化名城保护利用的监督检查", ["及时制止、依法查处违法行为"]⟩
theorem rule_5233eeaf1b03_32 (x : Record) :
    review check_5233eeaf1b03_32 x = .missing ↔ gap check_5233eeaf1b03_32 x :=
  missing_iff check_5233eeaf1b03_32 x
example : tests check_5233eeaf1b03_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当培育和引进保护规划、古建修复、传统工艺等方面的专业人才，鼓励成立专门研究机构，增加专门人才培养投入。
并列三项任务
-/
def check_5233eeaf1b03_35 : Rule := ⟨"市、县（市、区）人民政府", "培育和引进保护规划、古建修复、传统工艺等方面的专业人才", "鼓励成立专门研究机构", ["增加专门人才培养投入"]⟩
theorem rule_5233eeaf1b03_35 (x : Record) :
    review check_5233eeaf1b03_35 x = .missing ↔ gap check_5233eeaf1b03_35 x :=
  missing_iff check_5233eeaf1b03_35 x
example : tests check_5233eeaf1b03_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第六条（节选）　市、区内沟河行政主管部门应当做好本行政区域内沟河水系、水域、排污口等基础调查工作，建立和完善内沟河管理档案，加强内沟河管理信息化建设。
并列三项任务
-/
def check_e0bd56d29013_6 : Rule := ⟨"市、区内沟河行政主管部门", "做好本行政区域内沟河水系、水域、排污口等基础调查工作", "建立和完善内沟河管理档案", ["加强内沟河管理信息化建设"]⟩
theorem rule_e0bd56d29013_6 (x : Record) :
    review check_e0bd56d29013_6 x = .missing ↔ gap check_e0bd56d29013_6 x :=
  missing_iff check_e0bd56d29013_6 x
example : tests check_e0bd56d29013_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第二十六条（节选）　市、区内沟河行政主管部门应当建立日常巡查制度，定期开展巡查检查，指导、监督内沟河日常管理维护和环境卫生保洁，督促清理水面漂浮物、与水生态不相适应的水生植物，依法查处违法行为；
并列五项任务
-/
def check_e0bd56d29013_26 : Rule := ⟨"市、区内沟河行政主管部门", "建立日常巡查制度", "定期开展巡查检查", ["指导、监督内沟河日常管理维护和环境卫生保洁", "督促清理水面漂浮物、与水生态不相适应的水生植物", "依法查处违法行为"]⟩
theorem rule_e0bd56d29013_26 (x : Record) :
    review check_e0bd56d29013_26 x = .missing ↔ gap check_e0bd56d29013_26 x :=
  missing_iff check_e0bd56d29013_26 x
example : tests check_e0bd56d29013_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第八条（节选）　市、县（市、区）人民政府及其城市管理、卫生健康、教育、新闻媒体等主管部门应当加强市容和环境卫生法律、法规和科学知识的宣传教育，开展爱国卫生活动，提高公民自觉维护市容和环境卫生的意识。
并列三项任务
-/
def check_b6387b71898a_8 : Rule := ⟨"市、县（市、区）人民政府及其城市管理、卫生健康、教育、新闻媒体等主管部门", "加强市容和环境卫生法律、法规和科学知识的宣传教育", "开展爱国卫生活动", ["提高公民自觉维护市容和环境卫生的意识"]⟩
theorem rule_b6387b71898a_8 (x : Record) :
    review check_b6387b71898a_8 x = .missing ↔ gap check_b6387b71898a_8 x :=
  missing_iff check_b6387b71898a_8 x
example : tests check_b6387b71898a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第十条（节选）　市、县（市、区）人民政府应当组织开展本行政区域内文化旅游资源的普查、评估，建立文化旅游资源数据库，实行动态管理。
并列三项任务
-/
def check_046eb2027b2f_10 : Rule := ⟨"市、县（市、区）人民政府", "组织开展本行政区域内文化旅游资源的普查、评估", "建立文化旅游资源数据库", ["实行动态管理"]⟩
theorem rule_046eb2027b2f_10 (x : Record) :
    review check_046eb2027b2f_10 x = .missing ↔ gap check_046eb2027b2f_10 x :=
  missing_iff check_046eb2027b2f_10 x
example : tests check_046eb2027b2f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第十二条（节选）　市、鲤城区以及相关县（市、区）人民政府应当完善古城集散、交通换乘、信息导览等服务功能，加快建设中心城区旅游集散中心，加强停车换乘设施建设，提供多种交通接驳方式。
并列四项任务
-/
def check_046eb2027b2f_12 : Rule := ⟨"市、鲤城区以及相关县（市、区）人民政府", "完善古城集散、交通换乘、信息导览等服务功能", "加快建设中心城区旅游集散中心", ["加强停车换乘设施建设", "提供多种交通接驳方式"]⟩
theorem rule_046eb2027b2f_12 (x : Record) :
    review check_046eb2027b2f_12 x = .missing ↔ gap check_046eb2027b2f_12 x :=
  missing_iff check_046eb2027b2f_12 x
example : tests check_046eb2027b2f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第十七条（节选）　文化旅游主管部门应当制定激励政策，吸引省内外旅游者来本市开展各类主题研学实践活动。
并列两项任务
-/
def check_046eb2027b2f_17 : Rule := ⟨"文化旅游主管部门", "制定激励政策", "吸引省内外旅游者来本市开展各类主题研学实践活动", []⟩
theorem rule_046eb2027b2f_17 (x : Record) :
    review check_046eb2027b2f_17 x = .missing ↔ gap check_046eb2027b2f_17 x :=
  missing_iff check_046eb2027b2f_17 x
example : tests check_046eb2027b2f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当培育夜间经济文化旅游品牌，支持夜市、夜游、夜购、夜演等夜间消费业态发展。
并列两项任务
-/
def check_046eb2027b2f_22 : Rule := ⟨"市、县（市、区）人民政府", "培育夜间经济文化旅游品牌", "支持夜市、夜游、夜购、夜演等夜间消费业态发展", []⟩
theorem rule_046eb2027b2f_22 (x : Record) :
    review check_046eb2027b2f_22 x = .missing ↔ gap check_046eb2027b2f_22 x :=
  missing_iff check_046eb2027b2f_22 x
example : tests check_046eb2027b2f_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当制定政策措施，支持文化旅游企业通过整合资源、技术创新、品牌输出、兼并重组等方式发展壮大，建立现代企业制度；
并列三项任务
-/
def check_046eb2027b2f_23 : Rule := ⟨"市、县（市、区）人民政府", "制定政策措施", "支持文化旅游企业通过整合资源、技术创新、品牌输出、兼并重组等方式发展壮大", ["建立现代企业制度"]⟩
theorem rule_046eb2027b2f_23 (x : Record) :
    review check_046eb2027b2f_23 x = .missing ↔ gap check_046eb2027b2f_23 x :=
  missing_iff check_046eb2027b2f_23 x
example : tests check_046eb2027b2f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当设立文化旅游发展促进基金，重点支持文化旅游资源保护、公共服务体系建设、重大项目建设、宣传推广、文化旅游企业转型升级以及人才培养引进等。
并列两项任务
-/
def check_046eb2027b2f_26 : Rule := ⟨"市、县（市、区）人民政府", "设立文化旅游发展促进基金", "重点支持文化旅游资源保护、公共服务体系建设、重大项目建设、宣传推广、文化旅游企业转型升级以及人才培养引进等", []⟩
theorem rule_046eb2027b2f_26 (x : Record) :
    review check_046eb2027b2f_26 x = .missing ↔ gap check_046eb2027b2f_26 x :=
  missing_iff check_046eb2027b2f_26 x
example : tests check_046eb2027b2f_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当制定政策措施，建立健全文化旅游人才培养、引进、奖励、稳岗的工作机制，建设高素质文化旅游人才队伍。
并列三项任务
-/
def check_046eb2027b2f_27 : Rule := ⟨"市、县（市、区）人民政府", "制定政策措施", "建立健全文化旅游人才培养、引进、奖励、稳岗的工作机制", ["建设高素质文化旅游人才队伍"]⟩
theorem rule_046eb2027b2f_27 (x : Record) :
    review check_046eb2027b2f_27 x = .missing ↔ gap check_046eb2027b2f_27 x :=
  missing_iff check_046eb2027b2f_27 x
example : tests check_046eb2027b2f_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第十条（节选）　市、县（市、区）人民政府应当建设晋江、洛阳江流域水质监测和预警体系，提高实时监控能力。
并列两项任务
-/
def check_4a1070bdf27d_10 : Rule := ⟨"市、县（市、区）人民政府", "建设晋江、洛阳江流域水质监测和预警体系", "提高实时监控能力", []⟩
theorem rule_4a1070bdf27d_10 (x : Record) :
    review check_4a1070bdf27d_10 x = .missing ↔ gap check_4a1070bdf27d_10 x :=
  missing_iff check_4a1070bdf27d_10 x
example : tests check_4a1070bdf27d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当组织有关主管部门采取控源截污、清淤疏浚、湿地修复、生态保护带建设等措施，统筹山水林田湖草治理，保护和修复水生态系统，建设河畅水清岸绿景美的宜居环境。
并列四项任务
-/
def check_4a1070bdf27d_11 : Rule := ⟨"市、县（市、区）人民政府", "组织有关主管部门采取控源截污、清淤疏浚、湿地修复、生态保护带建设等措施", "统筹山水林田湖草治理", ["保护和修复水生态系统", "建设河畅水清岸绿景美的宜居环境"]⟩
theorem rule_4a1070bdf27d_11 (x : Record) :
    review check_4a1070bdf27d_11 x = .missing ↔ gap check_4a1070bdf27d_11 x :=
  missing_iff check_4a1070bdf27d_11 x
example : tests check_4a1070bdf27d_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第十三条（节选）　市、县（市、区）人民政府应当加强晋江、洛阳江源头和山美水库、惠女水库等具有供水功能水库的保护，明确保护、管理范围，采取措施，改善源头和水库流域水生态环境。
并列四项任务
-/
def check_4a1070bdf27d_13 : Rule := ⟨"市、县（市、区）人民政府", "加强晋江、洛阳江源头和山美水库、惠女水库等具有供水功能水库的保护", "明确保护、管理范围", ["采取措施", "改善源头和水库流域水生态环境"]⟩
theorem rule_4a1070bdf27d_13 (x : Record) :
    review check_4a1070bdf27d_13 x = .missing ↔ gap check_4a1070bdf27d_13 x :=
  missing_iff check_4a1070bdf27d_13 x
example : tests check_4a1070bdf27d_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当加强农村水生态环境保护，统筹推进农村生活垃圾收集、转运、处置设施建设和农村生活污水收集、处理设施及其配套管网建设。
并列两项任务
-/
def check_4a1070bdf27d_23 : Rule := ⟨"市、县（市、区）人民政府", "加强农村水生态环境保护", "统筹推进农村生活垃圾收集、转运、处置设施建设和农村生活污水收集、处理设施及其配套管网建设", []⟩
theorem rule_4a1070bdf27d_23 (x : Record) :
    review check_4a1070bdf27d_23 x = .missing ↔ gap check_4a1070bdf27d_23 x :=
  missing_iff check_4a1070bdf27d_23 x
example : tests check_4a1070bdf27d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第二十三条（节选）　市、县（市、区）文物行政主管部门应当建立日常监测巡查、重大事项专家咨询、定期通报、日常保护记录档案和应急预案等制度，加强行政执法，及时制止、纠正和查处破坏海丝史迹的行为。
并列三项任务
-/
def check_65606d3832da_23 : Rule := ⟨"市、县（市、区）文物行政主管部门", "建立日常监测巡查、重大事项专家咨询、定期通报、日常保护记录档案和应急预案等制度", "加强行政执法", ["及时制止、纠正和查处破坏海丝史迹的行为"]⟩
theorem rule_65606d3832da_23 (x : Record) :
    review check_65606d3832da_23 x = .missing ↔ gap check_65606d3832da_23 x :=
  missing_iff check_65606d3832da_23 x
example : tests check_65606d3832da_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当充分发挥海丝史迹的桥梁纽带作用，加强与沿线国家和地区的交流与合作。
并列两项任务
-/
def check_65606d3832da_24 : Rule := ⟨"市、县（市、区）人民政府", "充分发挥海丝史迹的桥梁纽带作用", "加强与沿线国家和地区的交流与合作", []⟩
theorem rule_65606d3832da_24 (x : Record) :
    review check_65606d3832da_24 x = .missing ↔ gap check_65606d3832da_24 x :=
  missing_iff check_65606d3832da_24 x
example : tests check_65606d3832da_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内砂石资源开发利用、保护管理和生态修复工作的领导，落实属地管理职责，建立健全工作机制，协调解决砂石资源管理中的重大问题。
并列四项任务
-/
def check_e959b7525f4b_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对本行政区域内砂石资源开发利用、保护管理和生态修复工作的领导", "落实属地管理职责", ["建立健全工作机制", "协调解决砂石资源管理中的重大问题"]⟩
theorem rule_e959b7525f4b_4 (x : Record) :
    review check_e959b7525f4b_4 x = .missing ↔ gap check_e959b7525f4b_4 x :=
  missing_iff check_e959b7525f4b_4 x
example : tests check_e959b7525f4b_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第二十六条（节选）　市、县（市、区）人民政府及其有关部门应当完善政务诚信监测和评价体系，建立健全政府诚信履约、政务诚信记录、公示披露、督促整改、责任追究等机制。
并列两项任务
-/
def check_c3f7e276aea0_26 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "完善政务诚信监测和评价体系", "建立健全政府诚信履约、政务诚信记录、公示披露、督促整改、责任追究等机制", []⟩
theorem rule_c3f7e276aea0_26 (x : Record) :
    review check_c3f7e276aea0_26 x = .missing ↔ gap check_c3f7e276aea0_26 x :=
  missing_iff check_c3f7e276aea0_26 x
example : tests check_c3f7e276aea0_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当制定信用服务行业发展的政策措施，支持社会信用服务机构为社会提供相关信用产品与服务，推动信用服务行业健康有序发展。
并列三项任务
-/
def check_c3f7e276aea0_39 : Rule := ⟨"市、县（市、区）人民政府", "制定信用服务行业发展的政策措施", "支持社会信用服务机构为社会提供相关信用产品与服务", ["推动信用服务行业健康有序发展"]⟩
theorem rule_c3f7e276aea0_39 (x : Record) :
    review check_c3f7e276aea0_39 x = .missing ↔ gap check_c3f7e276aea0_39 x :=
  missing_iff check_c3f7e276aea0_39 x
example : tests check_c3f7e276aea0_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

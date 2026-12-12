import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第十二条（节选）　金融管理部门应当落实国家制定的小型微型企业金融服务差异化监管政策，采取合理提高小型微型企业不良贷款容忍度等措施，引导金融机构增加小型微型企业融资规模和比重，提升金融服务水平；
并列四项任务
-/
def check_f0133d5db50e_12 : Rule := ⟨"金融管理部门", "落实国家制定的小型微型企业金融服务差异化监管政策", "采取合理提高小型微型企业不良贷款容忍度等措施", ["引导金融机构增加小型微型企业融资规模和比重", "提升金融服务水平"]⟩
theorem rule_f0133d5db50e_12 (x : Record) :
    review check_f0133d5db50e_12 x = .missing ↔ gap check_f0133d5db50e_12 x :=
  missing_iff check_f0133d5db50e_12 x
example : tests check_f0133d5db50e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当鼓励和支持中小企业按照市场需求，推进技术、产品、管理模式、商业模式等创新；
并列两项任务
-/
def check_f0133d5db50e_24 : Rule := ⟨"县级以上人民政府及其有关部门", "鼓励和支持中小企业按照市场需求", "推进技术、产品、管理模式、商业模式等创新", []⟩
theorem rule_f0133d5db50e_24 (x : Record) :
    review check_f0133d5db50e_24 x = .missing ↔ gap check_f0133d5db50e_24 x :=
  missing_iff check_f0133d5db50e_24 x
example : tests check_f0133d5db50e_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第七条（节选）　机关、人民团体、企业事业单位和其他社会组织应当落实反间谍安全防范措施，履行反间谍安全防范义务。
并列两项任务
-/
def check_2e27e3878e01_7 : Rule := ⟨"机关、人民团体、企业事业单位和其他社会组织", "落实反间谍安全防范措施", "履行反间谍安全防范义务", []⟩
theorem rule_2e27e3878e01_7 (x : Record) :
    review check_2e27e3878e01_7 x = .missing ↔ gap check_2e27e3878e01_7 x :=
  missing_iff check_2e27e3878e01_7 x
example : tests check_2e27e3878e01_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第九条（节选）　生态环境、经济和信息化、农业农村、住房城乡建设、商务等有关部门应当加强协同配合和信息共享，提升固体废物产生、收集、贮存、运输、利用、处置等全过程信息化水平。
并列两项任务
-/
def check_8ec04bb8721f_9 : Rule := ⟨"生态环境、经济和信息化、农业农村、住房城乡建设、商务等有关部门", "加强协同配合和信息共享", "提升固体废物产生、收集、贮存、运输、利用、处置等全过程信息化水平", []⟩
theorem rule_8ec04bb8721f_9 (x : Record) :
    review check_8ec04bb8721f_9 x = .missing ↔ gap check_8ec04bb8721f_9 x :=
  missing_iff check_8ec04bb8721f_9 x
example : tests check_8ec04bb8721f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第三十三条（节选）　边境地区县级以上人民政府及其发展改革、商务等部门应当加强物流基础设施建设，完善电子商务运营体系，优化物流网络布局，培育壮大边境地区电子商务市场，提升边境地区物流服务能力。
并列五项任务
-/
def check_a6a525d62e0b_33 : Rule := ⟨"边境地区县级以上人民政府及其发展改革、商务等部门", "加强物流基础设施建设", "完善电子商务运营体系", ["优化物流网络布局", "培育壮大边境地区电子商务市场", "提升边境地区物流服务能力"]⟩
theorem rule_a6a525d62e0b_33 (x : Record) :
    review check_a6a525d62e0b_33 x = .missing ↔ gap check_a6a525d62e0b_33 x :=
  missing_iff check_a6a525d62e0b_33 x
example : tests check_a6a525d62e0b_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第四十条（节选）　边境地区县级以上人民政府及其住房建设、发展改革等有关部门应当落实住房惠民政策，推进城镇安居工程、农牧民危房改造，提升抗震防灾能力，完善村庄基础设施和人居环境整治，建设生态宜居美丽乡村。
并列五项任务
-/
def check_a6a525d62e0b_40 : Rule := ⟨"边境地区县级以上人民政府及其住房建设、发展改革等有关部门", "落实住房惠民政策", "推进城镇安居工程、农牧民危房改造", ["提升抗震防灾能力", "完善村庄基础设施和人居环境整治", "建设生态宜居美丽乡村"]⟩
theorem rule_a6a525d62e0b_40 (x : Record) :
    review check_a6a525d62e0b_40 x = .missing ↔ gap check_a6a525d62e0b_40 x :=
  missing_iff check_a6a525d62e0b_40 x
example : tests check_a6a525d62e0b_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第四十六条（节选）　高等院校、科研院所、学术团体等教育科研机构应当加强青藏高原生态文明建设和青藏高原气候变化影响与环境变化机理等方面学科学术研究，推进相关科研成果转化运用。
并列两项任务
-/
def check_a6481f2fc140_46 : Rule := ⟨"高等院校、科研院所、学术团体等教育科研机构", "加强青藏高原生态文明建设和青藏高原气候变化影响与环境变化机理等方面学科学术研究", "推进相关科研成果转化运用", []⟩
theorem rule_a6481f2fc140_46 (x : Record) :
    review check_a6481f2fc140_46 x = .missing ↔ gap check_a6481f2fc140_46 x :=
  missing_iff check_a6481f2fc140_46 x
example : tests check_a6481f2fc140_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第十条（节选）　负有安全生产监督管理职责的部门应当采取激励措施，支持和鼓励企业标准化定级。
并列两项任务
-/
def check_c565314c7ae0_10 : Rule := ⟨"负有安全生产监督管理职责的部门", "采取激励措施", "支持和鼓励企业标准化定级", []⟩
theorem rule_c565314c7ae0_10 (x : Record) :
    review check_c565314c7ae0_10 x = .missing ↔ gap check_c565314c7ae0_10 x :=
  missing_iff check_c565314c7ae0_10 x
example : tests check_c565314c7ae0_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第二十七条（节选）　县级以上人民政府发展改革、农业农村、商务、林业草原等部门以及供销合作社等组织应当采取措施，帮助农牧民专业合作社与连锁超市、电商企业、食品加工企业、餐饮服务企业和其他大型企业事业单位等进行农商对接、产销衔接，拓展农畜产品新型流通渠道。
并列三项任务
-/
def check_d65b11640eb8_27 : Rule := ⟨"县级以上人民政府发展改革、农业农村、商务、林业草原等部门以及供销合作社等组织", "采取措施", "帮助农牧民专业合作社与连锁超市、电商企业、食品加工企业、餐饮服务企业和其他大型企业事业单位等进行农商对接、产销衔接", ["拓展农畜产品新型流通渠道"]⟩
theorem rule_d65b11640eb8_27 (x : Record) :
    review check_d65b11640eb8_27 x = .missing ↔ gap check_d65b11640eb8_27 x :=
  missing_iff check_d65b11640eb8_27 x
example : tests check_d65b11640eb8_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第十二条（节选）　有关部门应当制定培养妇女干部规划，建立完善有利实现性别平等的选拔任用女干部的机制。
并列两项任务
-/
def check_c06d4353a3e2_12 : Rule := ⟨"有关部门", "制定培养妇女干部规划", "建立完善有利实现性别平等的选拔任用女干部的机制", []⟩
theorem rule_c06d4353a3e2_12 (x : Record) :
    review check_c06d4353a3e2_12 x = .missing ↔ gap check_c06d4353a3e2_12 x :=
  missing_iff check_c06d4353a3e2_12 x
example : tests check_c06d4353a3e2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第十八条（节选）　人力资源社会保障、交通运输、市场监督管理、邮政管理、消防救援等部门应当指导新业态企业依法规范用工，建立健全集体协商机制，优化劳动者关爱服务，保障劳动者合法权益，协助同级工会指导和推动其建立工会组织。
并列五项任务
-/
def check_6b3e1c481ee2_18 : Rule := ⟨"人力资源社会保障、交通运输、市场监督管理、邮政管理、消防救援等部门", "指导新业态企业依法规范用工", "建立健全集体协商机制", ["优化劳动者关爱服务", "保障劳动者合法权益", "协助同级工会指导和推动其建立工会组织"]⟩
theorem rule_6b3e1c481ee2_18 (x : Record) :
    review check_6b3e1c481ee2_18 x = .missing ↔ gap check_6b3e1c481ee2_18 x :=
  missing_iff check_6b3e1c481ee2_18 x
example : tests check_6b3e1c481ee2_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第十四条（节选）　自治区人民政府应当制定优惠政策，鼓励师范毕业生终身从事教育教学工作、特别是到县及县以下学校任教；
并列两项任务
-/
def check_6ebbc5830e5a_14 : Rule := ⟨"自治区人民政府", "制定优惠政策", "鼓励师范毕业生终身从事教育教学工作、特别是到县及县以下学校任教", []⟩
theorem rule_6ebbc5830e5a_14 (x : Record) :
    review check_6ebbc5830e5a_14 x = .missing ↔ gap check_6ebbc5830e5a_14 x :=
  missing_iff check_6ebbc5830e5a_14 x
example : tests check_6ebbc5830e5a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第二十八条（节选）　各级各类职业技术学校、职业培训机构应当开展各种形式的残疾人职业技能培训，提高其就业和创业能力。
并列两项任务
-/
def check_1dfd55235607_28 : Rule := ⟨"各级各类职业技术学校、职业培训机构", "开展各种形式的残疾人职业技能培训", "提高其就业和创业能力", []⟩
theorem rule_1dfd55235607_28 (x : Record) :
    review check_1dfd55235607_28 x = .missing ↔ gap check_1dfd55235607_28 x :=
  missing_iff check_1dfd55235607_28 x
example : tests check_1dfd55235607_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第五条（节选）　有关行业组织、行业协会应当建立健全行业自律机制，督促本行业经营者依法经营；
并列两项任务
-/
def check_eb986fca3ed3_5 : Rule := ⟨"有关行业组织、行业协会", "建立健全行业自律机制", "督促本行业经营者依法经营", []⟩
theorem rule_eb986fca3ed3_5 (x : Record) :
    review check_eb986fca3ed3_5 x = .missing ↔ gap check_eb986fca3ed3_5 x :=
  missing_iff check_eb986fca3ed3_5 x
example : tests check_eb986fca3ed3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第四十五条（节选）　自治区人民政府农业农村主管部门应当采取措施，落实畜禽产品质量安全追溯和责任追究制度。
并列两项任务
-/
def check_ba9b2324490a_45 : Rule := ⟨"自治区人民政府农业农村主管部门", "采取措施", "落实畜禽产品质量安全追溯和责任追究制度", []⟩
theorem rule_ba9b2324490a_45 (x : Record) :
    review check_ba9b2324490a_45 x = .missing ↔ gap check_ba9b2324490a_45 x :=
  missing_iff check_ba9b2324490a_45 x
example : tests check_ba9b2324490a_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第三十三条（节选）　各级人民政府、企业事业单位和社会组织应当采取措施，完善体现知识、技术等创新要素价值的收益分配机制，优化收入结构，建立工资稳定增长机制，提高科学技术人员的工资水平。
并列五项任务
-/
def check_54079843570b_33 : Rule := ⟨"各级人民政府、企业事业单位和社会组织", "采取措施", "完善体现知识、技术等创新要素价值的收益分配机制", ["优化收入结构", "建立工资稳定增长机制", "提高科学技术人员的工资水平"]⟩
theorem rule_54079843570b_33 (x : Record) :
    review check_54079843570b_33 x = .missing ↔ gap check_54079843570b_33 x :=
  missing_iff check_54079843570b_33 x
example : tests check_54079843570b_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第三十一条（节选）　卫生健康部门应当加强对造血干细胞捐献、遗体和人体器官捐献工作的监督管理，支持红十字会依法推进捐献相关工作；
并列两项任务
-/
def check_6a78d5be8e88_31 : Rule := ⟨"卫生健康部门", "加强对造血干细胞捐献、遗体和人体器官捐献工作的监督管理", "支持红十字会依法推进捐献相关工作", []⟩
theorem rule_6a78d5be8e88_31 (x : Record) :
    review check_6a78d5be8e88_31 x = .missing ↔ gap check_6a78d5be8e88_31 x :=
  missing_iff check_6a78d5be8e88_31 x
example : tests check_6a78d5be8e88_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第六条（节选）　县级以上人民政府应当采取措施，扶持发展多种形式的职业教育，鼓励和支持社会力量办学和中外合作办学；
并列三项任务
-/
def check_35d7427320a8_6 : Rule := ⟨"县级以上人民政府", "采取措施", "扶持发展多种形式的职业教育", ["鼓励和支持社会力量办学和中外合作办学"]⟩
theorem rule_35d7427320a8_6 (x : Record) :
    review check_35d7427320a8_6 x = .missing ↔ gap check_35d7427320a8_6 x :=
  missing_iff check_35d7427320a8_6 x
example : tests check_35d7427320a8_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第四条（节选）　各级人民政府有关部门应当加强对广大群众的防洪教育，普及防洪知识，提高水患意识；
并列三项任务
-/
def check_ccf0a55f88fc_4 : Rule := ⟨"各级人民政府有关部门", "加强对广大群众的防洪教育", "普及防洪知识", ["提高水患意识"]⟩
theorem rule_ccf0a55f88fc_4 (x : Record) :
    review check_ccf0a55f88fc_4 x = .missing ↔ gap check_ccf0a55f88fc_4 x :=
  missing_iff check_ccf0a55f88fc_4 x
example : tests check_ccf0a55f88fc_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第二十九条（节选）　自治区人民政府应当组织林业草原、农业农村等有关部门，建立健全野生动植物资源信息库，开展野生动植物资源调查和监测，建立健全物种档案；
并列四项任务
-/
def check_ded72bf6e466_29 : Rule := ⟨"自治区人民政府", "组织林业草原、农业农村等有关部门", "建立健全野生动植物资源信息库", ["开展野生动植物资源调查和监测", "建立健全物种档案"]⟩
theorem rule_ded72bf6e466_29 (x : Record) :
    review check_ded72bf6e466_29 x = .missing ↔ gap check_ded72bf6e466_29 x :=
  missing_iff check_ded72bf6e466_29 x
example : tests check_ded72bf6e466_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第五十二条（节选）　铁路护路联防机构应当组织实施和监督指导铁路护路联防工作，开展铁路沿线治安整治活动，管理专职铁路护路联防队伍，防范和制止危害铁路安全的行为。
并列四项任务
-/
def check_80f33d97f99c_52 : Rule := ⟨"铁路护路联防机构", "组织实施和监督指导铁路护路联防工作", "开展铁路沿线治安整治活动", ["管理专职铁路护路联防队伍", "防范和制止危害铁路安全的行为"]⟩
theorem rule_80f33d97f99c_52 (x : Record) :
    review check_80f33d97f99c_52 x = .missing ↔ gap check_80f33d97f99c_52 x :=
  missing_iff check_80f33d97f99c_52 x
example : tests check_80f33d97f99c_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第五十五条（节选）　市场监管、税务等部门应当加强对市场主体的服务和监督管理工作，依法查处经济活动中的违法行为，维护正常市场秩序。
并列三项任务
-/
def check_80f33d97f99c_55 : Rule := ⟨"市场监管、税务等部门", "加强对市场主体的服务和监督管理工作", "依法查处经济活动中的违法行为", ["维护正常市场秩序"]⟩
theorem rule_80f33d97f99c_55 (x : Record) :
    review check_80f33d97f99c_55 x = .missing ↔ gap check_80f33d97f99c_55 x :=
  missing_iff check_80f33d97f99c_55 x
example : tests check_80f33d97f99c_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第五十六条（节选）　发展改革、人力资源社会保障、住房城乡建设、交通运输、水利等部门应当加强对工程建设项目的监督管理，督促施工企业落实安全生产责任制，加强对工程施工人员的管理，做好隐患排查和整改工作。
并列四项任务
-/
def check_80f33d97f99c_56 : Rule := ⟨"发展改革、人力资源社会保障、住房城乡建设、交通运输、水利等部门", "加强对工程建设项目的监督管理", "督促施工企业落实安全生产责任制", ["加强对工程施工人员的管理", "做好隐患排查和整改工作"]⟩
theorem rule_80f33d97f99c_56 (x : Record) :
    review check_80f33d97f99c_56 x = .missing ↔ gap check_80f33d97f99c_56 x :=
  missing_iff check_80f33d97f99c_56 x
example : tests check_80f33d97f99c_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第五十七条（节选）　教育部门应当加强校风校纪、师德师风建设，教育师生遵纪守法；
并列两项任务
-/
def check_80f33d97f99c_57 : Rule := ⟨"教育部门", "加强校风校纪、师德师风建设", "教育师生遵纪守法", []⟩
theorem rule_80f33d97f99c_57 (x : Record) :
    review check_80f33d97f99c_57 x = .missing ↔ gap check_80f33d97f99c_57 x :=
  missing_iff check_80f33d97f99c_57 x
example : tests check_80f33d97f99c_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第五十八条（节选）　文化、新闻出版部门应当推进平安文化建设，加强文化市场及相关行业的监管；
并列两项任务
-/
def check_80f33d97f99c_58 : Rule := ⟨"文化、新闻出版部门", "推进平安文化建设", "加强文化市场及相关行业的监管", []⟩
theorem rule_80f33d97f99c_58 (x : Record) :
    review check_80f33d97f99c_58 x = .missing ↔ gap check_80f33d97f99c_58 x :=
  missing_iff check_80f33d97f99c_58 x
example : tests check_80f33d97f99c_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第四十八条（节选）　行业协会应当加强行业自律，倡导以德经营、守法经营，发挥行业协会规范经营活动的作用。
并列三项任务
-/
def check_b62d991f8e76_48 : Rule := ⟨"行业协会", "加强行业自律", "倡导以德经营、守法经营", ["发挥行业协会规范经营活动的作用"]⟩
theorem rule_b62d991f8e76_48 (x : Record) :
    review check_b62d991f8e76_48 x = .missing ↔ gap check_b62d991f8e76_48 x :=
  missing_iff check_b62d991f8e76_48 x
example : tests check_b62d991f8e76_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第四十三条（节选）　自治区人民政府文物行政部门应当建立全区文物资源数据库，推进文物数据共享，推进文物资源数字标准化采集和展示利用，创新信息技术和数字技术在文物保护、研究、展示、利用、管理、服务等方面的应用。
并列四项任务
-/
def check_51bd77633b37_43 : Rule := ⟨"自治区人民政府文物行政部门", "建立全区文物资源数据库", "推进文物数据共享", ["推进文物资源数字标准化采集和展示利用", "创新信息技术和数字技术在文物保护、研究、展示、利用、管理、服务等方面的应用"]⟩
theorem rule_51bd77633b37_43 (x : Record) :
    review check_51bd77633b37_43 x = .missing ↔ gap check_51bd77633b37_43 x :=
  missing_iff check_51bd77633b37_43 x
example : tests check_51bd77633b37_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第二十二条（节选）　县（区）、乡（镇）人民政府以及村民委员会应当加强乡村旅游公共厕所、垃圾收集容器、垃圾集中处理场所环境卫生基础设施建设，改善乡村旅游环境卫生。
并列两项任务
-/
def check_88912db05c36_22 : Rule := ⟨"县（区）、乡（镇）人民政府以及村民委员会", "加强乡村旅游公共厕所、垃圾收集容器、垃圾集中处理场所环境卫生基础设施建设", "改善乡村旅游环境卫生", []⟩
theorem rule_88912db05c36_22 (x : Record) :
    review check_88912db05c36_22 x = .missing ↔ gap check_88912db05c36_22 x :=
  missing_iff check_88912db05c36_22 x
example : tests check_88912db05c36_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第四十条（节选）　旅游主管部门应当加强对旅行社的考核，完善考核评级体系。
并列两项任务
-/
def check_88912db05c36_40 : Rule := ⟨"旅游主管部门", "加强对旅行社的考核", "完善考核评级体系", []⟩
theorem rule_88912db05c36_40 (x : Record) :
    review check_88912db05c36_40 x = .missing ↔ gap check_88912db05c36_40 x :=
  missing_iff check_88912db05c36_40 x
example : tests check_88912db05c36_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第五十五条（节选）　旅游行业协会应当推动行业诚信建设和标准化建设，建立行业诚信档案；
并列两项任务
-/
def check_88912db05c36_55 : Rule := ⟨"旅游行业协会", "推动行业诚信建设和标准化建设", "建立行业诚信档案", []⟩
theorem rule_88912db05c36_55 (x : Record) :
    review check_88912db05c36_55 x = .missing ↔ gap check_88912db05c36_55 x :=
  missing_iff check_88912db05c36_55 x
example : tests check_88912db05c36_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第十一条（节选）　国家机关、社会团体、企业事业单位和其他组织应当明确法治宣传教育工作机构和人员，保障开展法治宣传教育工作的专项经费。
并列两项任务
-/
def check_ea614c42eb4b_11 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", "明确法治宣传教育工作机构和人员", "保障开展法治宣传教育工作的专项经费", []⟩
theorem rule_ea614c42eb4b_11 (x : Record) :
    review check_ea614c42eb4b_11 x = .missing ↔ gap check_ea614c42eb4b_11 x :=
  missing_iff check_ea614c42eb4b_11 x
example : tests check_ea614c42eb4b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第十八条（节选）　国家机关、社会团体、企业事业单位和其他组织应当创新网络普法方式，运用网站、微博、微信、手机客户端等新媒体组织开展法治宣传教育，提高普法的实效。
并列三项任务
-/
def check_ea614c42eb4b_18 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", "创新网络普法方式", "运用网站、微博、微信、手机客户端等新媒体组织开展法治宣传教育", ["提高普法的实效"]⟩
theorem rule_ea614c42eb4b_18 (x : Record) :
    review check_ea614c42eb4b_18 x = .missing ↔ gap check_ea614c42eb4b_18 x :=
  missing_iff check_ea614c42eb4b_18 x
example : tests check_ea614c42eb4b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第二十三条（节选）　监察机关、司法机关、行政执法机关应当建立典型案例公开发布和解读制度，加强典型案例的收集、整理、研究和发布，组织开展以案释法和警示教育活动，发挥典型案例的引导、规范、预防和教育功能。
并列四项任务
-/
def check_ea614c42eb4b_23 : Rule := ⟨"监察机关、司法机关、行政执法机关", "建立典型案例公开发布和解读制度", "加强典型案例的收集、整理、研究和发布", ["组织开展以案释法和警示教育活动", "发挥典型案例的引导、规范、预防和教育功能"]⟩
theorem rule_ea614c42eb4b_23 (x : Record) :
    review check_ea614c42eb4b_23 x = .missing ↔ gap check_ea614c42eb4b_23 x :=
  missing_iff check_ea614c42eb4b_23 x
example : tests check_ea614c42eb4b_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第三十一条（节选）　网信部门应当统筹网站、微博、微信、手机客户端等新媒体开展法治宣传教育，发挥网络传播优势，提高网民法治素养。
并列三项任务
-/
def check_ea614c42eb4b_31 : Rule := ⟨"网信部门", "统筹网站、微博、微信、手机客户端等新媒体开展法治宣传教育", "发挥网络传播优势", ["提高网民法治素养"]⟩
theorem rule_ea614c42eb4b_31 (x : Record) :
    review check_ea614c42eb4b_31 x = .missing ↔ gap check_ea614c42eb4b_31 x :=
  missing_iff check_ea614c42eb4b_31 x
example : tests check_ea614c42eb4b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第七条（节选）　自治区人民代表大会及其常务委员会应当发挥在立法工作中的主导作用，加强对立法工作的组织协调。
并列两项任务
-/
def check_53969ad9ee78_7 : Rule := ⟨"自治区人民代表大会及其常务委员会", "发挥在立法工作中的主导作用", "加强对立法工作的组织协调", []⟩
theorem rule_53969ad9ee78_7 (x : Record) :
    review check_53969ad9ee78_7 x = .missing ↔ gap check_53969ad9ee78_7 x :=
  missing_iff check_53969ad9ee78_7 x
example : tests check_53969ad9ee78_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第十三条（节选）　县级以上人民政府各部门、各单位应当履行编制本部门、本单位预算主体责任，提高预算编制水平。
并列两项任务
-/
def check_fff913ea8e78_13 : Rule := ⟨"县级以上人民政府各部门、各单位", "履行编制本部门、本单位预算主体责任", "提高预算编制水平", []⟩
theorem rule_fff913ea8e78_13 (x : Record) :
    review check_fff913ea8e78_13 x = .missing ↔ gap check_fff913ea8e78_13 x :=
  missing_iff check_fff913ea8e78_13 x
example : tests check_fff913ea8e78_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

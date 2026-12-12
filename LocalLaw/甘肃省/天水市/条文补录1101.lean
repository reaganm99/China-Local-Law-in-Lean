import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第十八条（节选）　市、县（区）人民政府应当加强伏羲文化保护传承人才队伍建设，健全人才培养、引进和使用机制。
并列两项任务
-/
def check_ca3df2e419b8_18 : Rule := ⟨"市、县（区）人民政府", "加强伏羲文化保护传承人才队伍建设", "健全人才培养、引进和使用机制", []⟩
theorem rule_ca3df2e419b8_18 (x : Record) :
    review check_ca3df2e419b8_18 x = .missing ↔ gap check_ca3df2e419b8_18 x :=
  missing_iff check_ca3df2e419b8_18 x
example : tests check_ca3df2e419b8_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第二十五条（节选）　市、县（区）人民政府及其相关部门应当加强对伏羲文化资源的搜集整理汇编和研究挖掘工作，推动伏羲文化创新发展和国内外合作交流。
并列两项任务
-/
def check_ca3df2e419b8_25 : Rule := ⟨"市、县（区）人民政府及其相关部门", "加强对伏羲文化资源的搜集整理汇编和研究挖掘工作", "推动伏羲文化创新发展和国内外合作交流", []⟩
theorem rule_ca3df2e419b8_25 (x : Record) :
    review check_ca3df2e419b8_25 x = .missing ↔ gap check_ca3df2e419b8_25 x :=
  missing_iff check_ca3df2e419b8_25 x
example : tests check_ca3df2e419b8_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第五条（节选）　人民团体、企事业单位和其他组织应当发挥各自职能作用，做好文明行为促进工作。
并列两项任务
-/
def check_0b7f46101442_5 : Rule := ⟨"人民团体、企事业单位和其他组织", "发挥各自职能作用", "做好文明行为促进工作", []⟩
theorem rule_0b7f46101442_5 (x : Record) :
    review check_0b7f46101442_5 x = .missing ↔ gap check_0b7f46101442_5 x :=
  missing_iff check_0b7f46101442_5 x
example : tests check_0b7f46101442_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第九条（节选）　市、武山县人民政府文化和旅游主管部门应当加强对武山旋鼓舞代表性传承人的管理，建立和完善代表性传承人评选认定、考核评估、动态管理等制度，支持代表性传承人依法开展传承活动。
并列三项任务
-/
def check_d69c52f8a0f0_9 : Rule := ⟨"市、武山县人民政府文化和旅游主管部门", "加强对武山旋鼓舞代表性传承人的管理", "建立和完善代表性传承人评选认定、考核评估、动态管理等制度", ["支持代表性传承人依法开展传承活动"]⟩
theorem rule_d69c52f8a0f0_9 (x : Record) :
    review check_d69c52f8a0f0_9 x = .missing ↔ gap check_d69c52f8a0f0_9 x :=
  missing_iff check_d69c52f8a0f0_9 x
example : tests check_d69c52f8a0f0_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第六条（节选）　市、县（区）人民政府及有关部门应当开展海绵城市科普宣传，引导鼓励单位和个人参与海绵城市建设活动；
并列两项任务
-/
def check_3391d8373615_6 : Rule := ⟨"市、县（区）人民政府及有关部门", "开展海绵城市科普宣传", "引导鼓励单位和个人参与海绵城市建设活动", []⟩
theorem rule_3391d8373615_6 (x : Record) :
    review check_3391d8373615_6 x = .missing ↔ gap check_3391d8373615_6 x :=
  missing_iff check_3391d8373615_6 x
example : tests check_3391d8373615_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第十四条（节选）　市、县（区）人民政府应当落实国家和省、市黄河流域生态保护和高质量发展规划，发挥其对渭河流域生态保护和高质量发展的引领、指导和约束作用。
并列两项任务
-/
def check_0deb042d1e21_14 : Rule := ⟨"市、县（区）人民政府", "落实国家和省、市黄河流域生态保护和高质量发展规划", "发挥其对渭河流域生态保护和高质量发展的引领、指导和约束作用", []⟩
theorem rule_0deb042d1e21_14 (x : Record) :
    review check_0deb042d1e21_14 x = .missing ↔ gap check_0deb042d1e21_14 x :=
  missing_iff check_0deb042d1e21_14 x
example : tests check_0deb042d1e21_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第二十五条（节选）　市、县（区）人民政府应当组织推进小流域综合治理、坡耕地综合整治、适地植被建设，采取沟头、坡面、沟道防护等措施，开展生态清洁流域建设。
并列三项任务
-/
def check_0deb042d1e21_25 : Rule := ⟨"市、县（区）人民政府", "组织推进小流域综合治理、坡耕地综合整治、适地植被建设", "采取沟头、坡面、沟道防护等措施", ["开展生态清洁流域建设"]⟩
theorem rule_0deb042d1e21_25 (x : Record) :
    review check_0deb042d1e21_25 x = .missing ↔ gap check_0deb042d1e21_25 x :=
  missing_iff check_0deb042d1e21_25 x
example : tests check_0deb042d1e21_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第三十二条（节选）　市、县（区）人民政府应当加强对渭河流域生物多样性的保护管理，建立健全生物多样性调查、监测、评估和预警预报等制度，定期开展生物多样性资源普查，评估生物受威胁状况和生物多样性恢复成效，提升生态系统多样性、稳定性、持续性。
并列五项任务
-/
def check_0deb042d1e21_32 : Rule := ⟨"市、县（区）人民政府", "加强对渭河流域生物多样性的保护管理", "建立健全生物多样性调查、监测、评估和预警预报等制度", ["定期开展生物多样性资源普查", "评估生物受威胁状况和生物多样性恢复成效", "提升生态系统多样性、稳定性、持续性"]⟩
theorem rule_0deb042d1e21_32 (x : Record) :
    review check_0deb042d1e21_32 x = .missing ↔ gap check_0deb042d1e21_32 x :=
  missing_iff check_0deb042d1e21_32 x
example : tests check_0deb042d1e21_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第三十六条（节选）　市、县（区）人民政府应当落实水资源刚性约束制度，统筹地表水与地下水、天然水与再生水、常规水与非常规水、当地水与外调水，实施深度节水控水措施，提高水资源利用率。
并列四项任务
-/
def check_0deb042d1e21_36 : Rule := ⟨"市、县（区）人民政府", "落实水资源刚性约束制度", "统筹地表水与地下水、天然水与再生水、常规水与非常规水、当地水与外调水", ["实施深度节水控水措施", "提高水资源利用率"]⟩
theorem rule_0deb042d1e21_36 (x : Record) :
    review check_0deb042d1e21_36 x = .missing ↔ gap check_0deb042d1e21_36 x :=
  missing_iff check_0deb042d1e21_36 x
example : tests check_0deb042d1e21_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第三十七条（节选）　市、县（区）人民政府应当加强节水型产业、工业园区和企业建设，推广应用国家鼓励的工业节水工艺、技术、装备、产品和材料，提高废水高效循环利用率，支持企业实施用水计量和节水技术改造，支持工业园区企业发展串联用水系统和循环用水系统，促进能源、化工、建材等高耗水产业节水增效。
并列六项任务
-/
def check_0deb042d1e21_37 : Rule := ⟨"市、县（区）人民政府", "加强节水型产业、工业园区和企业建设", "推广应用国家鼓励的工业节水工艺、技术、装备、产品和材料", ["提高废水高效循环利用率", "支持企业实施用水计量和节水技术改造", "支持工业园区企业发展串联用水系统和循环用水系统", "促进能源、化工、建材等高耗水产业节水增效"]⟩
theorem rule_0deb042d1e21_37 (x : Record) :
    review check_0deb042d1e21_37 x = .missing ↔ gap check_0deb042d1e21_37 x :=
  missing_iff check_0deb042d1e21_37 x
example : tests check_0deb042d1e21_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第三十九条（节选）　市、县（区）人民政府应当加强节水型社会建设，推进节水宣传教育和科学普及，完善城乡节水配套设施和农村集中供水设施并加强日常维护管理，推广普及节水型生活用水器具。
并列四项任务
-/
def check_0deb042d1e21_39 : Rule := ⟨"市、县（区）人民政府", "加强节水型社会建设", "推进节水宣传教育和科学普及", ["完善城乡节水配套设施和农村集中供水设施并加强日常维护管理", "推广普及节水型生活用水器具"]⟩
theorem rule_0deb042d1e21_39 (x : Record) :
    review check_0deb042d1e21_39 x = .missing ↔ gap check_0deb042d1e21_39 x :=
  missing_iff check_0deb042d1e21_39 x
example : tests check_0deb042d1e21_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第四十条（节选）　市、县（区）人民政府应当推进污水资源化利用，支持污水收集及资源化利用设施建设。
并列两项任务
-/
def check_0deb042d1e21_40 : Rule := ⟨"市、县（区）人民政府", "推进污水资源化利用", "支持污水收集及资源化利用设施建设", []⟩
theorem rule_0deb042d1e21_40 (x : Record) :
    review check_0deb042d1e21_40 x = .missing ↔ gap check_0deb042d1e21_40 x :=
  missing_iff check_0deb042d1e21_40 x
example : tests check_0deb042d1e21_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第四十三条（节选）　市、县（区）人民政府应当统筹城乡防洪和排涝工作，加强防洪排涝设施建设和管理，完善洪涝灾害监测预警、物资储备和洪水风险管理等机制，健全城乡防灾减灾体系，提升城乡洪涝灾害防御和应对能力。
并列五项任务
-/
def check_0deb042d1e21_43 : Rule := ⟨"市、县（区）人民政府", "统筹城乡防洪和排涝工作", "加强防洪排涝设施建设和管理", ["完善洪涝灾害监测预警、物资储备和洪水风险管理等机制", "健全城乡防灾减灾体系", "提升城乡洪涝灾害防御和应对能力"]⟩
theorem rule_0deb042d1e21_43 (x : Record) :
    review check_0deb042d1e21_43 x = .missing ↔ gap check_0deb042d1e21_43 x :=
  missing_iff check_0deb042d1e21_43 x
example : tests check_0deb042d1e21_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第四十八条（节选）　市、县（区）人民政府应当加强和统筹城乡污水集中处理设施以及配套管网、固体废物收集处理处置等公共基础设施的建设和运行维护，加大污染综合治理。
并列两项任务
-/
def check_0deb042d1e21_48 : Rule := ⟨"市、县（区）人民政府", "加强和统筹城乡污水集中处理设施以及配套管网、固体废物收集处理处置等公共基础设施的建设和运行维护", "加大污染综合治理", []⟩
theorem rule_0deb042d1e21_48 (x : Record) :
    review check_0deb042d1e21_48 x = .missing ↔ gap check_0deb042d1e21_48 x :=
  missing_iff check_0deb042d1e21_48 x
example : tests check_0deb042d1e21_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第六十三条（节选）　市、县（区）人民政府应当开展渭河流域文物、非物质文化遗产资源普查，促进文化遗产有效保护，推动渭河流域优秀文化遗产活化利用和传承。
并列三项任务
-/
def check_0deb042d1e21_63 : Rule := ⟨"市、县（区）人民政府", "开展渭河流域文物、非物质文化遗产资源普查", "促进文化遗产有效保护", ["推动渭河流域优秀文化遗产活化利用和传承"]⟩
theorem rule_0deb042d1e21_63 (x : Record) :
    review check_0deb042d1e21_63 x = .missing ↔ gap check_0deb042d1e21_63 x :=
  missing_iff check_0deb042d1e21_63 x
example : tests check_0deb042d1e21_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门应当建立健全花牛苹果绿色生产体系，加强农业投入品管控，组织开展生产技术培训和专业指导，推广应用先进适用的果品生产技术。
并列四项任务
-/
def check_355c0388731a_8 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立健全花牛苹果绿色生产体系", "加强农业投入品管控", ["组织开展生产技术培训和专业指导", "推广应用先进适用的果品生产技术"]⟩
theorem rule_355c0388731a_8 (x : Record) :
    review check_355c0388731a_8 x = .missing ↔ gap check_355c0388731a_8 x :=
  missing_iff check_355c0388731a_8 x
example : tests check_355c0388731a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当支持花牛苹果种植区发展智慧果园，推广应用物联网、人工智能等信息技术，推进果园机械化、信息化、智能化改造，提升产业数字化水平。
并列四项任务
-/
def check_355c0388731a_9 : Rule := ⟨"市、县（区）人民政府及其有关部门", "支持花牛苹果种植区发展智慧果园", "推广应用物联网、人工智能等信息技术", ["推进果园机械化、信息化、智能化改造", "提升产业数字化水平"]⟩
theorem rule_355c0388731a_9 (x : Record) :
    review check_355c0388731a_9 x = .missing ↔ gap check_355c0388731a_9 x :=
  missing_iff check_355c0388731a_9 x
example : tests check_355c0388731a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第十一条（节选）　市、县（区）人民政府应当建立健全花牛苹果质量安全风险监测、风险评估、安全追溯以及产地监测等制度，督促生产经营者依法落实农产品质量安全责任。
并列两项任务
-/
def check_355c0388731a_11 : Rule := ⟨"市、县（区）人民政府", "建立健全花牛苹果质量安全风险监测、风险评估、安全追溯以及产地监测等制度", "督促生产经营者依法落实农产品质量安全责任", []⟩
theorem rule_355c0388731a_11 (x : Record) :
    review check_355c0388731a_11 x = .missing ↔ gap check_355c0388731a_11 x :=
  missing_iff check_355c0388731a_11 x
example : tests check_355c0388731a_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第十三条（节选）　市、县（区）人民政府及其有关部门应当支持花牛苹果生产经营者新建、改扩建贮藏保鲜库、预冷库、智能分选包装生产线等设施，完善产地集散市场、冷链物流、检验检测、电子商务等配套服务体系，构建产供销一体化网络，推广采后保鲜、分级分选、冷链运输等技术，提升流通效率和全程质量安全保障水平。
并列五项任务
-/
def check_355c0388731a_13 : Rule := ⟨"市、县（区）人民政府及其有关部门", "支持花牛苹果生产经营者新建、改扩建贮藏保鲜库、预冷库、智能分选包装生产线等设施", "完善产地集散市场、冷链物流、检验检测、电子商务等配套服务体系", ["构建产供销一体化网络", "推广采后保鲜、分级分选、冷链运输等技术", "提升流通效率和全程质量安全保障水平"]⟩
theorem rule_355c0388731a_13 (x : Record) :
    review check_355c0388731a_13 x = .missing ↔ gap check_355c0388731a_13 x :=
  missing_iff check_355c0388731a_13 x
example : tests check_355c0388731a_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门应当扶持花牛苹果精深加工产业发展，培育和引进龙头企业、骨干企业。
并列两项任务
-/
def check_355c0388731a_15 : Rule := ⟨"市、县（区）人民政府及其有关部门", "扶持花牛苹果精深加工产业发展", "培育和引进龙头企业、骨干企业", []⟩
theorem rule_355c0388731a_15 (x : Record) :
    review check_355c0388731a_15 x = .missing ↔ gap check_355c0388731a_15 x :=
  missing_iff check_355c0388731a_15 x
example : tests check_355c0388731a_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第二十二条（节选）　市、县（区）人民政府应当健全花牛苹果种植户持续稳定增收长效机制，支持农民专业合作社、家庭农场、农村集体经济组织、农业企业、电子商务企业和其他从事农业生产经营的组织等与农户建立紧密型利益联结机制，保障农户共享花牛苹果全产业链增值收益。
并列三项任务
-/
def check_355c0388731a_22 : Rule := ⟨"市、县（区）人民政府", "健全花牛苹果种植户持续稳定增收长效机制", "支持农民专业合作社、家庭农场、农村集体经济组织、农业企业、电子商务企业和其他从事农业生产经营的组织等与农户建立紧密型利益联结机制", ["保障农户共享花牛苹果全产业链增值收益"]⟩
theorem rule_355c0388731a_22 (x : Record) :
    review check_355c0388731a_22 x = .missing ↔ gap check_355c0388731a_22 x :=
  missing_iff check_355c0388731a_22 x
example : tests check_355c0388731a_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

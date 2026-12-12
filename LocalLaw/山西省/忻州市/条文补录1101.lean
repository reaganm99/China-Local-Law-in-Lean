import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第七条（节选）　市、县（市、区）、乡（镇）人民政府应当加强乡村人居环境治理的宣传教育，提高全社会参与乡村人居环境治理的意识。
并列两项任务
-/
def check_e42f7b6b9aee_7 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府", "加强乡村人居环境治理的宣传教育", "提高全社会参与乡村人居环境治理的意识", []⟩
theorem rule_e42f7b6b9aee_7 (x : Record) :
    review check_e42f7b6b9aee_7 x = .missing ↔ gap check_e42f7b6b9aee_7 x :=
  missing_iff check_e42f7b6b9aee_7 x
example : tests check_e42f7b6b9aee_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第三十二条（节选）　县（市、区）人民政府农业农村部门应当推广高效生态循环农业模式，推进可降解农膜和标准农膜使用以及废旧地膜回收利用。
并列两项任务
-/
def check_e42f7b6b9aee_32 : Rule := ⟨"县（市、区）人民政府农业农村部门", "推广高效生态循环农业模式", "推进可降解农膜和标准农膜使用以及废旧地膜回收利用", []⟩
theorem rule_e42f7b6b9aee_32 (x : Record) :
    review check_e42f7b6b9aee_32 x = .missing ↔ gap check_e42f7b6b9aee_32 x :=
  missing_iff check_e42f7b6b9aee_32 x
example : tests check_e42f7b6b9aee_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第十六条（节选）　五台山管委会、繁峙县人民政府、五台县人民政府应当加强森林防火宣传，健全防火组织，完善防火设施，制定应急预案。
并列四项任务
-/
def check_0862ef7bf1b2_16 : Rule := ⟨"五台山管委会、繁峙县人民政府、五台县人民政府", "加强森林防火宣传", "健全防火组织", ["完善防火设施", "制定应急预案"]⟩
theorem rule_0862ef7bf1b2_16 (x : Record) :
    review check_0862ef7bf1b2_16 x = .missing ↔ gap check_0862ef7bf1b2_16 x :=
  missing_iff check_0862ef7bf1b2_16 x
example : tests check_0862ef7bf1b2_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第十条（节选）　市、县（市、区）人民政府草原行政主管部门应当建立本行政区域内亚高山草甸管理基本档案，做好年度动态监测、生态评价监测和应急监测。
并列两项任务
-/
def check_a749ce24d6e2_10 : Rule := ⟨"市、县（市、区）人民政府草原行政主管部门", "建立本行政区域内亚高山草甸管理基本档案", "做好年度动态监测、生态评价监测和应急监测", []⟩
theorem rule_a749ce24d6e2_10 (x : Record) :
    review check_a749ce24d6e2_10 x = .missing ↔ gap check_a749ce24d6e2_10 x :=
  missing_iff check_a749ce24d6e2_10 x
example : tests check_a749ce24d6e2_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第十四条（节选）　市、县（市、区）人民政府应当增加亚高山草甸保护的投入，支持亚高山草甸生态修复治理。
并列两项任务
-/
def check_a749ce24d6e2_14 : Rule := ⟨"市、县（市、区）人民政府", "增加亚高山草甸保护的投入", "支持亚高山草甸生态修复治理", []⟩
theorem rule_a749ce24d6e2_14 (x : Record) :
    review check_a749ce24d6e2_14 x = .missing ↔ gap check_a749ce24d6e2_14 x :=
  missing_iff check_a749ce24d6e2_14 x
example : tests check_a749ce24d6e2_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立防火责任制，制定防火扑灭预案，配备防火基础设施设备，做好亚高山草甸火灾预防和扑救工作。
并列四项任务
-/
def check_a749ce24d6e2_18 : Rule := ⟨"市、县（市、区）人民政府", "建立防火责任制", "制定防火扑灭预案", ["配备防火基础设施设备", "做好亚高山草甸火灾预防和扑救工作"]⟩
theorem rule_a749ce24d6e2_18 (x : Record) :
    review check_a749ce24d6e2_18 x = .missing ↔ gap check_a749ce24d6e2_18 x :=
  missing_iff check_a749ce24d6e2_18 x
example : tests check_a749ce24d6e2_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第十六条（节选）　五台县人民政府应当编制佛光寺文化景观保护应急预案，定期开展应急演练；
并列两项任务
-/
def check_77e73790b1e4_16 : Rule := ⟨"五台县人民政府", "编制佛光寺文化景观保护应急预案", "定期开展应急演练", []⟩
theorem rule_77e73790b1e4_16 (x : Record) :
    review check_77e73790b1e4_16 x = .missing ↔ gap check_77e73790b1e4_16 x :=
  missing_iff check_77e73790b1e4_16 x
example : tests check_77e73790b1e4_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第十条（节选）　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥人大在立法工作中的主导作用。
并列两项任务
-/
def check_d7404f1a78c8_10 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调", "发挥人大在立法工作中的主导作用", []⟩
theorem rule_d7404f1a78c8_10 (x : Record) :
    review check_d7404f1a78c8_10 x = .missing ↔ gap check_d7404f1a78c8_10 x :=
  missing_iff check_d7404f1a78c8_10 x
example : tests check_d7404f1a78c8_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当支持家政服务行业组织的发展，鼓励家政服务机构加入家政服务行业组织。
并列两项任务
-/
def check_bbe16b5affee_21 : Rule := ⟨"市、县（市、区）人民政府", "支持家政服务行业组织的发展", "鼓励家政服务机构加入家政服务行业组织", []⟩
theorem rule_bbe16b5affee_21 (x : Record) :
    review check_bbe16b5affee_21 x = .missing ↔ gap check_bbe16b5affee_21 x :=
  missing_iff check_bbe16b5affee_21 x
example : tests check_bbe16b5affee_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第十条（节选）　市、县(市、区)人民政府及其相关部门应当开展旱作良种联合攻关，引进与选育耐寒耐旱、抗逆节水、高产稳产、品质优良的新品种。
并列两项任务
-/
def check_f9ee8a9e03da_10 : Rule := ⟨"市、县(市、区)人民政府及其相关部门", "开展旱作良种联合攻关", "引进与选育耐寒耐旱、抗逆节水、高产稳产、品质优良的新品种", []⟩
theorem rule_f9ee8a9e03da_10 (x : Record) :
    review check_f9ee8a9e03da_10 x = .missing ↔ gap check_f9ee8a9e03da_10 x :=
  missing_iff check_f9ee8a9e03da_10 x
example : tests check_f9ee8a9e03da_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第十四条（节选）　市、县(市、区)人民政府及其相关部门应当建设智能化管理系统，推动智能感知、智能分析、智能控制技术与装备在有机旱作农业生产上的集成应用。
并列两项任务
-/
def check_f9ee8a9e03da_14 : Rule := ⟨"市、县(市、区)人民政府及其相关部门", "建设智能化管理系统", "推动智能感知、智能分析、智能控制技术与装备在有机旱作农业生产上的集成应用", []⟩
theorem rule_f9ee8a9e03da_14 (x : Record) :
    review check_f9ee8a9e03da_14 x = .missing ↔ gap check_f9ee8a9e03da_14 x :=
  missing_iff check_f9ee8a9e03da_14 x
example : tests check_f9ee8a9e03da_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第十七条（节选）　市、县(市、区)人民政府及其相关部门应当加强有机农产品宣传推广，推动交易平台建设，促进产销协同发展。
并列三项任务
-/
def check_f9ee8a9e03da_17 : Rule := ⟨"市、县(市、区)人民政府及其相关部门", "加强有机农产品宣传推广", "推动交易平台建设", ["促进产销协同发展"]⟩
theorem rule_f9ee8a9e03da_17 (x : Record) :
    review check_f9ee8a9e03da_17 x = .missing ↔ gap check_f9ee8a9e03da_17 x :=
  missing_iff check_f9ee8a9e03da_17 x
example : tests check_f9ee8a9e03da_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第十八条（节选）　县（市、区）人民政府及其相关部门应当支持从事有机旱作农业的农村集体经济组织、龙头企业、农民专业合作社、家庭农场、专业大户以及农户自愿组成的合作组织等生产经营主体，发展专业化、规模化、标准化的农业生产托管服务。
并列两项任务
-/
def check_f9ee8a9e03da_18 : Rule := ⟨"县（市、区）人民政府及其相关部门", "支持从事有机旱作农业的农村集体经济组织、龙头企业、农民专业合作社、家庭农场、专业大户以及农户自愿组成的合作组织等生产经营主体", "发展专业化、规模化、标准化的农业生产托管服务", []⟩
theorem rule_f9ee8a9e03da_18 (x : Record) :
    review check_f9ee8a9e03da_18 x = .missing ↔ gap check_f9ee8a9e03da_18 x :=
  missing_iff check_f9ee8a9e03da_18 x
example : tests check_f9ee8a9e03da_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第九条（节选）　市、县（市、区）人民政府应当建设主要公共建筑物和综合客运枢纽的配建停车场，建设综合停车管理平台等公共设施。
并列两项任务
-/
def check_e15bc0ea569d_9 : Rule := ⟨"市、县（市、区）人民政府", "建设主要公共建筑物和综合客运枢纽的配建停车场", "建设综合停车管理平台等公共设施", []⟩
theorem rule_e15bc0ea569d_9 (x : Record) :
    review check_e15bc0ea569d_9 x = .missing ↔ gap check_e15bc0ea569d_9 x :=
  missing_iff check_e15bc0ea569d_9 x
example : tests check_e15bc0ea569d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第八条（节选）　县（市、区）人民政府应当采取措施，建设杂粮种植基础设施，保护生态环境。
并列三项任务
-/
def check_b000d7eace51_8 : Rule := ⟨"县（市、区）人民政府", "采取措施", "建设杂粮种植基础设施", ["保护生态环境"]⟩
theorem rule_b000d7eace51_8 (x : Record) :
    review check_b000d7eace51_8 x = .missing ↔ gap check_b000d7eace51_8 x :=
  missing_iff check_b000d7eace51_8 x
example : tests check_b000d7eace51_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第九条（节选）　县（市、区）人民政府农业农村主管部门应当加强对杂粮种质资源的保护，扶持良种的培育、生产、更新和推广使用。
并列两项任务
-/
def check_b000d7eace51_9 : Rule := ⟨"县（市、区）人民政府农业农村主管部门", "加强对杂粮种质资源的保护", "扶持良种的培育、生产、更新和推广使用", []⟩
theorem rule_b000d7eace51_9 (x : Record) :
    review check_b000d7eace51_9 x = .missing ↔ gap check_b000d7eace51_9 x :=
  missing_iff check_b000d7eace51_9 x
example : tests check_b000d7eace51_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第十二条（节选）　市、县（市、区）人民政府应当推动杂粮产业融合园区建设，推进连锁经营、物流配送、电商平台、链接超市、现代会展等发展。
并列两项任务
-/
def check_b000d7eace51_12 : Rule := ⟨"市、县（市、区）人民政府", "推动杂粮产业融合园区建设", "推进连锁经营、物流配送、电商平台、链接超市、现代会展等发展", []⟩
theorem rule_b000d7eace51_12 (x : Record) :
    review check_b000d7eace51_12 x = .missing ↔ gap check_b000d7eace51_12 x :=
  missing_iff check_b000d7eace51_12 x
example : tests check_b000d7eace51_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第十三条（节选）　市、县（市、区）人民政府应当引导和规范农村土地承包经营权流转，支持以杂粮为主的规模化种植和家庭农场标准化建设，鼓励发展杂粮加工企业，构建产加销一体化的杂粮产业链。
并列四项任务
-/
def check_b000d7eace51_13 : Rule := ⟨"市、县（市、区）人民政府", "引导和规范农村土地承包经营权流转", "支持以杂粮为主的规模化种植和家庭农场标准化建设", ["鼓励发展杂粮加工企业", "构建产加销一体化的杂粮产业链"]⟩
theorem rule_b000d7eace51_13 (x : Record) :
    review check_b000d7eace51_13 x = .missing ↔ gap check_b000d7eace51_13 x :=
  missing_iff check_b000d7eace51_13 x
example : tests check_b000d7eace51_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第十五条（节选）　市、县（市、区）人民政府应当安排杂粮产业发展专项资金，重点支持杂粮种质资源保护、良种培育推广、标准化种植基地建设、杂粮质量检测、杂粮品牌创建、交易平台建设等，促进杂粮产业健康可持续发展。
并列三项任务
-/
def check_b000d7eace51_15 : Rule := ⟨"市、县（市、区）人民政府", "安排杂粮产业发展专项资金", "重点支持杂粮种质资源保护、良种培育推广、标准化种植基地建设、杂粮质量检测、杂粮品牌创建、交易平台建设等", ["促进杂粮产业健康可持续发展"]⟩
theorem rule_b000d7eace51_15 (x : Record) :
    review check_b000d7eace51_15 x = .missing ↔ gap check_b000d7eace51_15 x :=
  missing_iff check_b000d7eace51_15 x
example : tests check_b000d7eace51_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第十八条（节选）　市、县（市、区）人民政府应当支持杂粮产业相关企业、农民专业合作社等生产经营者依法成立行业协会，规范行业行为，加强行业自律和人才培训，开展行业诚信建设，引导杂粮生产经营者依法生产经营。
并列五项任务
-/
def check_b000d7eace51_18 : Rule := ⟨"市、县（市、区）人民政府", "支持杂粮产业相关企业、农民专业合作社等生产经营者依法成立行业协会", "规范行业行为", ["加强行业自律和人才培训", "开展行业诚信建设", "引导杂粮生产经营者依法生产经营"]⟩
theorem rule_b000d7eace51_18 (x : Record) :
    review check_b000d7eace51_18 x = .missing ↔ gap check_b000d7eace51_18 x :=
  missing_iff check_b000d7eace51_18 x
example : tests check_b000d7eace51_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第十九条（节选）　市、县（市、区）人民政府应当支持高等院校、科研院所与杂粮加工企业联合建立科技创新和成果转化机制，开展杂粮良种培育、先进耕作栽培、新型机具装备、精深产品加工等技术的研发和推广。
并列两项任务
-/
def check_b000d7eace51_19 : Rule := ⟨"市、县（市、区）人民政府", "支持高等院校、科研院所与杂粮加工企业联合建立科技创新和成果转化机制", "开展杂粮良种培育、先进耕作栽培、新型机具装备、精深产品加工等技术的研发和推广", []⟩
theorem rule_b000d7eace51_19 (x : Record) :
    review check_b000d7eace51_19 x = .missing ↔ gap check_b000d7eace51_19 x :=
  missing_iff check_b000d7eace51_19 x
example : tests check_b000d7eace51_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立杂粮产业科技人才培养机制，加强农村实用人才队伍建设。
并列两项任务
-/
def check_b000d7eace51_20 : Rule := ⟨"市、县（市、区）人民政府", "建立杂粮产业科技人才培养机制", "加强农村实用人才队伍建设", []⟩
theorem rule_b000d7eace51_20 (x : Record) :
    review check_b000d7eace51_20 x = .missing ↔ gap check_b000d7eace51_20 x :=
  missing_iff check_b000d7eace51_20 x
example : tests check_b000d7eace51_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当保护杂粮产业发展过程中产生的知识产权，维护知识产权人的合法权益，鼓励发明创造，促进杂粮产业技术进步和经济效益提升。
并列四项任务
-/
def check_b000d7eace51_24 : Rule := ⟨"市、县（市、区）人民政府", "保护杂粮产业发展过程中产生的知识产权", "维护知识产权人的合法权益", ["鼓励发明创造", "促进杂粮产业技术进步和经济效益提升"]⟩
theorem rule_b000d7eace51_24 (x : Record) :
    review check_b000d7eace51_24 x = .missing ↔ gap check_b000d7eace51_24 x :=
  missing_iff check_b000d7eace51_24 x
example : tests check_b000d7eace51_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第十七条（节选）　市、相关县（市、区）人民政府及有关部门应当建立产业技术创新体系，支持法兰企业创建企业技术中心、新型研发机构等创新平台，推动关键核心技术突破。
并列三项任务
-/
def check_30a8bf37de5d_17 : Rule := ⟨"市、相关县（市、区）人民政府及有关部门", "建立产业技术创新体系", "支持法兰企业创建企业技术中心、新型研发机构等创新平台", ["推动关键核心技术突破"]⟩
theorem rule_30a8bf37de5d_17 (x : Record) :
    review check_30a8bf37de5d_17 x = .missing ↔ gap check_30a8bf37de5d_17 x :=
  missing_iff check_30a8bf37de5d_17 x
example : tests check_30a8bf37de5d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第二十九条（节选）　市、相关县（市、区）人民政府及有关部门应当提供便捷高效的政务服务，推动法兰企业在项目立项、用地审批、能评环评、市政公用服务连接等全流程一次性办理。
并列两项任务
-/
def check_30a8bf37de5d_29 : Rule := ⟨"市、相关县（市、区）人民政府及有关部门", "提供便捷高效的政务服务", "推动法兰企业在项目立项、用地审批、能评环评、市政公用服务连接等全流程一次性办理", []⟩
theorem rule_30a8bf37de5d_29 (x : Record) :
    review check_30a8bf37de5d_29 x = .missing ↔ gap check_30a8bf37de5d_29 x :=
  missing_iff check_30a8bf37de5d_29 x
example : tests check_30a8bf37de5d_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第五条（节选）　市、相关县（市、区）人民政府应当加强对温泉康养产业发展的组织领导，建立工作协调机制，研究解决产业发展中的重大问题，引导温泉康养产业可持续发展。
并列四项任务
-/
def check_f3026c79a05e_5 : Rule := ⟨"市、相关县（市、区）人民政府", "加强对温泉康养产业发展的组织领导", "建立工作协调机制", ["研究解决产业发展中的重大问题", "引导温泉康养产业可持续发展"]⟩
theorem rule_f3026c79a05e_5 (x : Record) :
    review check_f3026c79a05e_5 x = .missing ↔ gap check_f3026c79a05e_5 x :=
  missing_iff check_f3026c79a05e_5 x
example : tests check_f3026c79a05e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第十一条（节选）　相关县（市、区）人民政府应当规范温泉康养产业市场秩序，查处虚假宣传、价格欺诈、商业诋毁等不正当竞争行为，及时处理消费者投诉举报，建立产品和服务质量监管体系。
并列四项任务
-/
def check_f3026c79a05e_11 : Rule := ⟨"相关县（市、区）人民政府", "规范温泉康养产业市场秩序", "查处虚假宣传、价格欺诈、商业诋毁等不正当竞争行为", ["及时处理消费者投诉举报", "建立产品和服务质量监管体系"]⟩
theorem rule_f3026c79a05e_11 (x : Record) :
    review check_f3026c79a05e_11 x = .missing ↔ gap check_f3026c79a05e_11 x :=
  missing_iff check_f3026c79a05e_11 x
example : tests check_f3026c79a05e_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第十二条（节选）　相关县（市、区）人民政府应当强化对温泉康养场所安全管理责任，落实场所设施安全防护、消防安全保障、卫生安全监管等措施，保障消费者人身安全。
并列三项任务
-/
def check_f3026c79a05e_12 : Rule := ⟨"相关县（市、区）人民政府", "强化对温泉康养场所安全管理责任", "落实场所设施安全防护、消防安全保障、卫生安全监管等措施", ["保障消费者人身安全"]⟩
theorem rule_f3026c79a05e_12 (x : Record) :
    review check_f3026c79a05e_12 x = .missing ↔ gap check_f3026c79a05e_12 x :=
  missing_iff check_f3026c79a05e_12 x
example : tests check_f3026c79a05e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第二十四条（节选）　市、相关县（市、区）人民政府应当加大对温泉康养产业的财政扶持力度，支持温泉康养产业的资源勘探与开发利用、品牌宣传推广及科技创新研发等事项。
并列两项任务
-/
def check_f3026c79a05e_24 : Rule := ⟨"市、相关县（市、区）人民政府", "加大对温泉康养产业的财政扶持力度", "支持温泉康养产业的资源勘探与开发利用、品牌宣传推广及科技创新研发等事项", []⟩
theorem rule_f3026c79a05e_24 (x : Record) :
    review check_f3026c79a05e_24 x = .missing ↔ gap check_f3026c79a05e_24 x :=
  missing_iff check_f3026c79a05e_24 x
example : tests check_f3026c79a05e_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第三十三条（节选）　温泉康养产业协会、民宿协会等行业自治组织应当提升专业化服务能力，制定各类服务标准，发挥行业自律与服务职能。
并列三项任务
-/
def check_f3026c79a05e_33 : Rule := ⟨"温泉康养产业协会、民宿协会等行业自治组织", "提升专业化服务能力", "制定各类服务标准", ["发挥行业自律与服务职能"]⟩
theorem rule_f3026c79a05e_33 (x : Record) :
    review check_f3026c79a05e_33 x = .missing ↔ gap check_f3026c79a05e_33 x :=
  missing_iff check_f3026c79a05e_33 x
example : tests check_f3026c79a05e_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第十八条（节选）　市、县（市、区）人民政府应当组织制定社区医务人员培养规划，建立规模适宜、结构合理、分布均衡的社区医疗队伍，加强全科医生的培养和使用。
并列三项任务
-/
def check_84180c84804b_18 : Rule := ⟨"市、县（市、区）人民政府", "组织制定社区医务人员培养规划", "建立规模适宜、结构合理、分布均衡的社区医疗队伍", ["加强全科医生的培养和使用"]⟩
theorem rule_84180c84804b_18 (x : Record) :
    review check_84180c84804b_18 x = .missing ↔ gap check_84180c84804b_18 x :=
  missing_iff check_84180c84804b_18 x
example : tests check_84180c84804b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立医学院校、医疗机构、科研机构对口支援社区医疗机构的制度，组织高、中级技术人员定期到社区服务机构工作，并开展技术指导和业务服务。
并列三项任务
-/
def check_84180c84804b_19 : Rule := ⟨"市、县（市、区）人民政府", "建立医学院校、医疗机构、科研机构对口支援社区医疗机构的制度", "组织高、中级技术人员定期到社区服务机构工作", ["并开展技术指导和业务服务"]⟩
theorem rule_84180c84804b_19 (x : Record) :
    review check_84180c84804b_19 x = .missing ↔ gap check_84180c84804b_19 x :=
  missing_iff check_84180c84804b_19 x
example : tests check_84180c84804b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第二十条（节选）　市、县（市、区）人民政府医疗保障部门应当建立参加医疗保险人员门诊费用统筹支付和医疗保险费预付制度，提高医疗保险资金的使用效率。
并列两项任务
-/
def check_84180c84804b_20 : Rule := ⟨"市、县（市、区）人民政府医疗保障部门", "建立参加医疗保险人员门诊费用统筹支付和医疗保险费预付制度", "提高医疗保险资金的使用效率", []⟩
theorem rule_84180c84804b_20 (x : Record) :
    review check_84180c84804b_20 x = .missing ↔ gap check_84180c84804b_20 x :=
  missing_iff check_84180c84804b_20 x
example : tests check_84180c84804b_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立综合监督管理制度，加强对社区医疗机构依法执业、服务收费等行为的监督管理。
并列两项任务
-/
def check_84180c84804b_21 : Rule := ⟨"市、县（市、区）人民政府", "建立综合监督管理制度", "加强对社区医疗机构依法执业、服务收费等行为的监督管理", []⟩
theorem rule_84180c84804b_21 (x : Record) :
    review check_84180c84804b_21 x = .missing ↔ gap check_84180c84804b_21 x :=
  missing_iff check_84180c84804b_21 x
example : tests check_84180c84804b_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第七条（节选）　市和相关县（市、区）人民政府及其相关部门应当加强黄酒文化的宣传推广，建立黄酒产业宣传推介体系。
并列两项任务
-/
def check_c7661b942355_7 : Rule := ⟨"市和相关县（市、区）人民政府及其相关部门", "加强黄酒文化的宣传推广", "建立黄酒产业宣传推介体系", []⟩
theorem rule_c7661b942355_7 (x : Record) :
    review check_c7661b942355_7 x = .missing ↔ gap check_c7661b942355_7 x :=
  missing_iff check_c7661b942355_7 x
example : tests check_c7661b942355_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第十条（节选）　市和相关县（市、区）人民政府农业农村主管部门应当加强对黍米种质资源的保护，扶持良种的培育、生产、更新和推广使用。
并列两项任务
-/
def check_c7661b942355_10 : Rule := ⟨"市和相关县（市、区）人民政府农业农村主管部门", "加强对黍米种质资源的保护", "扶持良种的培育、生产、更新和推广使用", []⟩
theorem rule_c7661b942355_10 (x : Record) :
    review check_c7661b942355_10 x = .missing ↔ gap check_c7661b942355_10 x :=
  missing_iff check_c7661b942355_10 x
example : tests check_c7661b942355_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第十八条（节选）　市和相关县（市、区）人民政府应当支持高等院校、科研院所与黄酒加工企业联合建立科技创新和成果转化机制，深化研发设计、生产制造、经营管理、市场服务等环节的数字化应用，加强对黄酒原料、酿造工艺、发酵机理、保健因子、食品安全等基础性研究，推进黄酒产业新技术、新工艺、新装备等研究和开发。
并列四项任务
-/
def check_c7661b942355_18 : Rule := ⟨"市和相关县（市、区）人民政府", "支持高等院校、科研院所与黄酒加工企业联合建立科技创新和成果转化机制", "深化研发设计、生产制造、经营管理、市场服务等环节的数字化应用", ["加强对黄酒原料、酿造工艺、发酵机理、保健因子、食品安全等基础性研究", "推进黄酒产业新技术、新工艺、新装备等研究和开发"]⟩
theorem rule_c7661b942355_18 (x : Record) :
    review check_c7661b942355_18 x = .missing ↔ gap check_c7661b942355_18 x :=
  missing_iff check_c7661b942355_18 x
example : tests check_c7661b942355_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第二十五条（节选）　市和相关县（市、区）人民政府应当保护黄酒产业发展过程中产生的知识产权，维护知识产权人的合法权益，鼓励发明创造，促进黄酒产业技术进步和经济效益提升。
并列四项任务
-/
def check_c7661b942355_25 : Rule := ⟨"市和相关县（市、区）人民政府", "保护黄酒产业发展过程中产生的知识产权", "维护知识产权人的合法权益", ["鼓励发明创造", "促进黄酒产业技术进步和经济效益提升"]⟩
theorem rule_c7661b942355_25 (x : Record) :
    review check_c7661b942355_25 x = .missing ↔ gap check_c7661b942355_25 x :=
  missing_iff check_c7661b942355_25 x
example : tests check_c7661b942355_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

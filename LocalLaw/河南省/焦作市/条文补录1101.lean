import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第十七条（节选）　市、县（市）、区人民政府应当建立健全预防、处理学生欺凌和暴力事件工作协调机制，推动形成政府部门、学校、家庭、社会参与的学生欺凌和暴力事件防治工作体系。
并列两项任务
-/
def check_f3cca04da104_17 : Rule := ⟨"市、县（市）、区人民政府", "建立健全预防、处理学生欺凌和暴力事件工作协调机制", "推动形成政府部门、学校、家庭、社会参与的学生欺凌和暴力事件防治工作体系", []⟩
theorem rule_f3cca04da104_17 (x : Record) :
    review check_f3cca04da104_17 x = .missing ↔ gap check_f3cca04da104_17 x :=
  missing_iff check_f3cca04da104_17 x
example : tests check_f3cca04da104_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第十三条（节选）　市、县（市、区）人民政府应当制定政策措施，加强旅游景区质量等级评定工作，推进云台山、青天河、神农山等A级旅游景区品质提升，提高焦作旅游核心竞争力和品牌美誉度。
并列四项任务
-/
def check_0c77b42616b3_13 : Rule := ⟨"市、县（市、区）人民政府", "制定政策措施", "加强旅游景区质量等级评定工作", ["推进云台山、青天河、神农山等A级旅游景区品质提升", "提高焦作旅游核心竞争力和品牌美誉度"]⟩
theorem rule_0c77b42616b3_13 (x : Record) :
    review check_0c77b42616b3_13 x = .missing ↔ gap check_0c77b42616b3_13 x :=
  missing_iff check_0c77b42616b3_13 x
example : tests check_0c77b42616b3_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第十六条（节选）　市、县（市、区）公安机关交通管理部门应当加强智能交通管理系统建设，优化交通管理，保障旅游客运车辆的便捷通行。
并列三项任务
-/
def check_0c77b42616b3_16 : Rule := ⟨"市、县（市、区）公安机关交通管理部门", "加强智能交通管理系统建设", "优化交通管理", ["保障旅游客运车辆的便捷通行"]⟩
theorem rule_0c77b42616b3_16 (x : Record) :
    review check_0c77b42616b3_16 x = .missing ↔ gap check_0c77b42616b3_16 x :=
  missing_iff check_0c77b42616b3_16 x
example : tests check_0c77b42616b3_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强规划，统筹推进旅游厕所建设。
并列两项任务
-/
def check_0c77b42616b3_18 : Rule := ⟨"市、县（市、区）人民政府", "加强规划", "统筹推进旅游厕所建设", []⟩
theorem rule_0c77b42616b3_18 (x : Record) :
    review check_0c77b42616b3_18 x = .missing ↔ gap check_0c77b42616b3_18 x :=
  missing_iff check_0c77b42616b3_18 x
example : tests check_0c77b42616b3_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当支持图书馆、博物馆、文化馆（站）、美术馆、科技馆、纪念馆、体育场馆、城市书屋等公共文化设施建设，提升旅游服务和承载能力。
并列两项任务
-/
def check_0c77b42616b3_29 : Rule := ⟨"市、县（市、区）人民政府", "支持图书馆、博物馆、文化馆（站）、美术馆、科技馆、纪念馆、体育场馆、城市书屋等公共文化设施建设", "提升旅游服务和承载能力", []⟩
theorem rule_0c77b42616b3_29 (x : Record) :
    review check_0c77b42616b3_29 x = .missing ↔ gap check_0c77b42616b3_29 x :=
  missing_iff check_0c77b42616b3_29 x
example : tests check_0c77b42616b3_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当推进北山生态环境保护和城市水系建设，提升南太行郊野森林公园群、天河公园、大沙河公园等公园绿地的旅游服务功能，完善城市绿道、骑行专线、健身步道等休闲设施，拓展城市公共休闲空间。
并列四项任务
-/
def check_0c77b42616b3_39 : Rule := ⟨"市、县（市、区）人民政府", "推进北山生态环境保护和城市水系建设", "提升南太行郊野森林公园群、天河公园、大沙河公园等公园绿地的旅游服务功能", ["完善城市绿道、骑行专线、健身步道等休闲设施", "拓展城市公共休闲空间"]⟩
theorem rule_0c77b42616b3_39 (x : Record) :
    review check_0c77b42616b3_39 x = .missing ↔ gap check_0c77b42616b3_39 x :=
  missing_iff check_0c77b42616b3_39 x
example : tests check_0c77b42616b3_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当加强夜间交通服务和城市夜景照明设施建设，鼓励和支持旅游经营者丰富夜间旅游业态和产品供给，引导发展夜间旅游消费集聚区。
并列三项任务
-/
def check_0c77b42616b3_47 : Rule := ⟨"市、县（市、区）人民政府", "加强夜间交通服务和城市夜景照明设施建设", "鼓励和支持旅游经营者丰富夜间旅游业态和产品供给", ["引导发展夜间旅游消费集聚区"]⟩
theorem rule_0c77b42616b3_47 (x : Record) :
    review check_0c77b42616b3_47 x = .missing ↔ gap check_0c77b42616b3_47 x :=
  missing_iff check_0c77b42616b3_47 x
example : tests check_0c77b42616b3_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当推动旅游基础设施建设，完善旅游服务体系，提升公共服务功能。
并列三项任务
-/
def check_0c77b42616b3_48 : Rule := ⟨"市、县（市、区）人民政府", "推动旅游基础设施建设", "完善旅游服务体系", ["提升公共服务功能"]⟩
theorem rule_0c77b42616b3_48 (x : Record) :
    review check_0c77b42616b3_48 x = .missing ↔ gap check_0c77b42616b3_48 x :=
  missing_iff check_0c77b42616b3_48 x
example : tests check_0c77b42616b3_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第五十五条（节选）　市人民政府应当建立全域旅游宣传推广协调机制，统筹资金使用，推广本市旅游形象。
并列三项任务
-/
def check_0c77b42616b3_55 : Rule := ⟨"市人民政府", "建立全域旅游宣传推广协调机制", "统筹资金使用", ["推广本市旅游形象"]⟩
theorem rule_0c77b42616b3_55 (x : Record) :
    review check_0c77b42616b3_55 x = .missing ↔ gap check_0c77b42616b3_55 x :=
  missing_iff check_0c77b42616b3_55 x
example : tests check_0c77b42616b3_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第六十条（节选）　旅游协会应当提升服务能力，开展教育宣传、业务咨询、信息交流、专业培训等服务；
并列两项任务
-/
def check_0c77b42616b3_60 : Rule := ⟨"旅游协会", "提升服务能力", "开展教育宣传、业务咨询、信息交流、专业培训等服务", []⟩
theorem rule_0c77b42616b3_60 (x : Record) :
    review check_0c77b42616b3_60 x = .missing ↔ gap check_0c77b42616b3_60 x :=
  missing_iff check_0c77b42616b3_60 x
example : tests check_0c77b42616b3_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第二十九条（节选）　市、县（市）、区人民政府应当建立健全向社会购买养老服务制度，制定政府购买服务指导性目录，明确购买主体和承接主体，确定政府购买养老服务的种类、性质、内容和标准，建立健全政府购买养老服务的监督管理和绩效评价机制。
并列五项任务
-/
def check_fcbba564cc12_29 : Rule := ⟨"市、县（市）、区人民政府", "建立健全向社会购买养老服务制度", "制定政府购买服务指导性目录", ["明确购买主体和承接主体", "确定政府购买养老服务的种类、性质、内容和标准", "建立健全政府购买养老服务的监督管理和绩效评价机制"]⟩
theorem rule_fcbba564cc12_29 (x : Record) :
    review check_fcbba564cc12_29 x = .missing ↔ gap check_fcbba564cc12_29 x :=
  missing_iff check_fcbba564cc12_29 x
example : tests check_fcbba564cc12_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第十八条（节选）　市、相关县（市）、区人民政府应当建立信息共享、案件移送、举报奖励、巡查通报、责任追究等制度，加强对北山生态环境保护工作的监督和管理。
并列两项任务
-/
def check_1083206f7556_18 : Rule := ⟨"市、相关县（市）、区人民政府", "建立信息共享、案件移送、举报奖励、巡查通报、责任追究等制度", "加强对北山生态环境保护工作的监督和管理", []⟩
theorem rule_1083206f7556_18 (x : Record) :
    review check_1083206f7556_18 x = .missing ↔ gap check_1083206f7556_18 x :=
  missing_iff check_1083206f7556_18 x
example : tests check_1083206f7556_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第十九条（节选）　市、相关县（市）、区人民政府应当加强对北山地质地貌、森林植被、河流水系、生物分布、古树名木、珍稀动植物等自然资源和文物古迹、宗教遗迹、非物质文化遗产等人文资源的保护，建立和完善相应的调查、监测、评估和修复制度。
并列两项任务
-/
def check_1083206f7556_19 : Rule := ⟨"市、相关县（市）、区人民政府", "加强对北山地质地貌、森林植被、河流水系、生物分布、古树名木、珍稀动植物等自然资源和文物古迹、宗教遗迹、非物质文化遗产等人文资源的保护", "建立和完善相应的调查、监测、评估和修复制度", []⟩
theorem rule_1083206f7556_19 (x : Record) :
    review check_1083206f7556_19 x = .missing ↔ gap check_1083206f7556_19 x :=
  missing_iff check_1083206f7556_19 x
example : tests check_1083206f7556_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第二十一条（节选）　市、相关县（市）、区林业主管部门应当制定北山生态公益林管护规范，采取专业管护、承包管护、联户合作等多种管护措施，促进北山森林资源持续增长。
并列三项任务
-/
def check_1083206f7556_21 : Rule := ⟨"市、相关县（市）、区林业主管部门", "制定北山生态公益林管护规范", "采取专业管护、承包管护、联户合作等多种管护措施", ["促进北山森林资源持续增长"]⟩
theorem rule_1083206f7556_21 (x : Record) :
    review check_1083206f7556_21 x = .missing ↔ gap check_1083206f7556_21 x :=
  missing_iff check_1083206f7556_21 x
example : tests check_1083206f7556_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第十条（节选）　市场监督管理、农业农村、商务等部门应当推进怀药产业标准化建设，完善怀药种植、加工、贮存、运输、销售等标准体系，指导怀药生产经营者按照标准开展生产经营，提高怀药产业整体质量。
并列四项任务
-/
def check_5e700f32e097_10 : Rule := ⟨"市场监督管理、农业农村、商务等部门", "推进怀药产业标准化建设", "完善怀药种植、加工、贮存、运输、销售等标准体系", ["指导怀药生产经营者按照标准开展生产经营", "提高怀药产业整体质量"]⟩
theorem rule_5e700f32e097_10 (x : Record) :
    review check_5e700f32e097_10 x = .missing ↔ gap check_5e700f32e097_10 x :=
  missing_iff check_5e700f32e097_10 x
example : tests check_5e700f32e097_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当加强怀药产业现代物流平台建设，完善仓储、物流等配套设施，培育怀药交易市场，建设怀药仓储物流基地和展示展销中心。
并列四项任务
-/
def check_5e700f32e097_21 : Rule := ⟨"市、县（市）、区人民政府", "加强怀药产业现代物流平台建设", "完善仓储、物流等配套设施", ["培育怀药交易市场", "建设怀药仓储物流基地和展示展销中心"]⟩
theorem rule_5e700f32e097_21 (x : Record) :
    review check_5e700f32e097_21 x = .missing ↔ gap check_5e700f32e097_21 x :=
  missing_iff check_5e700f32e097_21 x
example : tests check_5e700f32e097_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当组织市场监督管理、农业农村等部门开展联合执法、重点治理等工作，推动开展跨区域执法协作和维权援助，维护怀药生产经营秩序。
并列三项任务
-/
def check_5e700f32e097_27 : Rule := ⟨"市、县（市）、区人民政府", "组织市场监督管理、农业农村等部门开展联合执法、重点治理等工作", "推动开展跨区域执法协作和维权援助", ["维护怀药生产经营秩序"]⟩
theorem rule_5e700f32e097_27 (x : Record) :
    review check_5e700f32e097_27 x = .missing ↔ gap check_5e700f32e097_27 x :=
  missing_iff check_5e700f32e097_27 x
example : tests check_5e700f32e097_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第四条（节选）　市、县（市）人民政府应当加强对本行政区域内国土空间规划管理工作的领导，落实主体责任，统筹协调国土空间规划制定、实施和国土空间用途管制中的重大事项。
并列三项任务
-/
def check_ad3f4c51018f_4 : Rule := ⟨"市、县（市）人民政府", "加强对本行政区域内国土空间规划管理工作的领导", "落实主体责任", ["统筹协调国土空间规划制定、实施和国土空间用途管制中的重大事项"]⟩
theorem rule_ad3f4c51018f_4 (x : Record) :
    review check_ad3f4c51018f_4 x = .missing ↔ gap check_ad3f4c51018f_4 x :=
  missing_iff check_ad3f4c51018f_4 x
example : tests check_ad3f4c51018f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第七条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_2171a2ca3155_7 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_2171a2ca3155_7 (x : Record) :
    review check_2171a2ca3155_7 x = .missing ↔ gap check_2171a2ca3155_7 x :=
  missing_iff check_2171a2ca3155_7 x
example : tests check_2171a2ca3155_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五十六条（节选）　市人民代表大会常务委员会应当加强立法智库建设，发挥专家在立法论证咨询、立法理论研究和立法人才培养等方面的作用。
并列两项任务
-/
def check_2171a2ca3155_56 : Rule := ⟨"市人民代表大会常务委员会", "加强立法智库建设", "发挥专家在立法论证咨询、立法理论研究和立法人才培养等方面的作用", []⟩
theorem rule_2171a2ca3155_56 (x : Record) :
    review check_2171a2ca3155_56 x = .missing ↔ gap check_2171a2ca3155_56 x :=
  missing_iff check_2171a2ca3155_56 x
example : tests check_2171a2ca3155_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第十一条（节选）　市、县（市）、区人民政府及其有关部门应当加强城乡社区交通运输、医疗卫生、环境整治、公共安全、消防安全、邮政快递等基础设施建设，建立运行维护机制。
并列两项任务
-/
def check_0adaa575d7d1_11 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", "加强城乡社区交通运输、医疗卫生、环境整治、公共安全、消防安全、邮政快递等基础设施建设", "建立运行维护机制", []⟩
theorem rule_0adaa575d7d1_11 (x : Record) :
    review check_0adaa575d7d1_11 x = .missing ↔ gap check_0adaa575d7d1_11 x :=
  missing_iff check_0adaa575d7d1_11 x
example : tests check_0adaa575d7d1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第三十条（节选）　市、县（市）、区有关部门应当完善社会力量参与城乡社区服务的激励政策，建立健全城乡社区与社会组织、社会工作者、社区志愿者、社会慈善资源的联动机制，引导社会力量参与城乡社区服务。
并列三项任务
-/
def check_0adaa575d7d1_30 : Rule := ⟨"市、县（市）、区有关部门", "完善社会力量参与城乡社区服务的激励政策", "建立健全城乡社区与社会组织、社会工作者、社区志愿者、社会慈善资源的联动机制", ["引导社会力量参与城乡社区服务"]⟩
theorem rule_0adaa575d7d1_30 (x : Record) :
    review check_0adaa575d7d1_30 x = .missing ↔ gap check_0adaa575d7d1_30 x :=
  missing_iff check_0adaa575d7d1_30 x
example : tests check_0adaa575d7d1_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第三十二条（节选）　市、县（市）、区人民政府应当统筹安排使用各级各部门投入城乡社区治理的资金，提高资金使用效率，保障城乡社区治理工作正常开展。
并列三项任务
-/
def check_0adaa575d7d1_32 : Rule := ⟨"市、县（市）、区人民政府", "统筹安排使用各级各部门投入城乡社区治理的资金", "提高资金使用效率", ["保障城乡社区治理工作正常开展"]⟩
theorem rule_0adaa575d7d1_32 (x : Record) :
    review check_0adaa575d7d1_32 x = .missing ↔ gap check_0adaa575d7d1_32 x :=
  missing_iff check_0adaa575d7d1_32 x
example : tests check_0adaa575d7d1_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当推广运用先进技术，推进城市垃圾减量化、资源化、无害化处理。
并列两项任务
-/
def check_207f9aafe634_32 : Rule := ⟨"市、县（市、区）人民政府", "推广运用先进技术", "推进城市垃圾减量化、资源化、无害化处理", []⟩
theorem rule_207f9aafe634_32 (x : Record) :
    review check_207f9aafe634_32 x = .missing ↔ gap check_207f9aafe634_32 x :=
  missing_iff check_207f9aafe634_32 x
example : tests check_207f9aafe634_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立健全大气污染防治议事协调机制，明确大气污染防治协调机构，加强整体统筹协调，督促有关部门依法履行监督管理职责。
并列四项任务
-/
def check_0abe56a7124d_8 : Rule := ⟨"市、县（市、区）人民政府", "建立健全大气污染防治议事协调机制", "明确大气污染防治协调机构", ["加强整体统筹协调", "督促有关部门依法履行监督管理职责"]⟩
theorem rule_0abe56a7124d_8 (x : Record) :
    review check_0abe56a7124d_8 x = .missing ↔ gap check_0abe56a7124d_8 x :=
  missing_iff check_0abe56a7124d_8 x
example : tests check_0abe56a7124d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第十条（节选）　市、县（市、区）人民政府应当鼓励和支持大气污染防治科学技术研究，开展污染源普查和主要污染物来源解析，推进大气污染的精准治理。
并列三项任务
-/
def check_0abe56a7124d_10 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持大气污染防治科学技术研究", "开展污染源普查和主要污染物来源解析", ["推进大气污染的精准治理"]⟩
theorem rule_0abe56a7124d_10 (x : Record) :
    review check_0abe56a7124d_10 x = .missing ↔ gap check_0abe56a7124d_10 x :=
  missing_iff check_0abe56a7124d_10 x
example : tests check_0abe56a7124d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第十八条（节选）　市、县（市）人民政府应当编制集中供热规划，建设和完善供热系统，发展集中供热，扩大集中供热覆盖范围。
并列四项任务
-/
def check_0abe56a7124d_18 : Rule := ⟨"市、县（市）人民政府", "编制集中供热规划", "建设和完善供热系统", ["发展集中供热", "扩大集中供热覆盖范围"]⟩
theorem rule_0abe56a7124d_18 (x : Record) :
    review check_0abe56a7124d_18 x = .missing ↔ gap check_0abe56a7124d_18 x :=
  missing_iff check_0abe56a7124d_18 x
example : tests check_0abe56a7124d_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第十三条（节选）　市、沿河县（区）人民政府应当采取措施，引导大沙河保护区内传统产业转型升级，培育新兴特色产业，促进区域经济绿色发展。
并列四项任务
-/
def check_dbc64dfbe1ad_13 : Rule := ⟨"市、沿河县（区）人民政府", "采取措施", "引导大沙河保护区内传统产业转型升级", ["培育新兴特色产业", "促进区域经济绿色发展"]⟩
theorem rule_dbc64dfbe1ad_13 (x : Record) :
    review check_dbc64dfbe1ad_13 x = .missing ↔ gap check_dbc64dfbe1ad_13 x :=
  missing_iff check_dbc64dfbe1ad_13 x
example : tests check_dbc64dfbe1ad_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第二十三条（节选）　市、沿河县（区）人民政府应当组织开展水源涵养林、水土保持林建设，加强林草植被养护，扩大林草覆盖面积，提升水源涵养和水土保持能力。
并列四项任务
-/
def check_dbc64dfbe1ad_23 : Rule := ⟨"市、沿河县（区）人民政府", "组织开展水源涵养林、水土保持林建设", "加强林草植被养护", ["扩大林草覆盖面积", "提升水源涵养和水土保持能力"]⟩
theorem rule_dbc64dfbe1ad_23 (x : Record) :
    review check_dbc64dfbe1ad_23 x = .missing ↔ gap check_dbc64dfbe1ad_23 x :=
  missing_iff check_dbc64dfbe1ad_23 x
example : tests check_dbc64dfbe1ad_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第九条（节选）　市、温县人民政府文化和旅游、体育等部门应当开展太极拳资源调查，建立太极拳档案资料库和数据库，做好太极拳拳法、套路等的收集、整理、阐释工作。
并列三项任务
-/
def check_39c6edf11b33_9 : Rule := ⟨"市、温县人民政府文化和旅游、体育等部门", "开展太极拳资源调查", "建立太极拳档案资料库和数据库", ["做好太极拳拳法、套路等的收集、整理、阐释工作"]⟩
theorem rule_39c6edf11b33_9 (x : Record) :
    review check_39c6edf11b33_9 x = .missing ↔ gap check_39c6edf11b33_9 x :=
  missing_iff check_39c6edf11b33_9 x
example : tests check_39c6edf11b33_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第十三条（节选）　市、温县人民政府文化和旅游主管部门应当制定太极拳保护发展规划，确定太极拳保护单位。
并列两项任务
-/
def check_39c6edf11b33_13 : Rule := ⟨"市、温县人民政府文化和旅游主管部门", "制定太极拳保护发展规划", "确定太极拳保护单位", []⟩
theorem rule_39c6edf11b33_13 (x : Record) :
    review check_39c6edf11b33_13 x = .missing ↔ gap check_39c6edf11b33_13 x :=
  missing_iff check_39c6edf11b33_13 x
example : tests check_39c6edf11b33_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第三十条（节选）　市、温县人民政府应当加强与其他太极拳传承集中区域所在地同级人民政府的交流协作，建立健全保护区域协作机制，提高太极拳保护传承水平。
并列三项任务
-/
def check_39c6edf11b33_30 : Rule := ⟨"市、温县人民政府", "加强与其他太极拳传承集中区域所在地同级人民政府的交流协作", "建立健全保护区域协作机制", ["提高太极拳保护传承水平"]⟩
theorem rule_39c6edf11b33_30 (x : Record) :
    review check_39c6edf11b33_30 x = .missing ↔ gap check_39c6edf11b33_30 x :=
  missing_iff check_39c6edf11b33_30 x
example : tests check_39c6edf11b33_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第十二条（节选）　网络群组、平台的建立者和管理者应当履行管理责任，规范信息发布等行为。
并列两项任务
-/
def check_9d349b93e0eb_12 : Rule := ⟨"网络群组、平台的建立者和管理者", "履行管理责任", "规范信息发布等行为", []⟩
theorem rule_9d349b93e0eb_12 (x : Record) :
    review check_9d349b93e0eb_12 x = .missing ↔ gap check_9d349b93e0eb_12 x :=
  missing_iff check_9d349b93e0eb_12 x
example : tests check_9d349b93e0eb_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第二十四条（节选）　市、县（市）、区精神文明建设指导委员会办事机构和有关部门应当开展道德模范、身边好人、焦作楷模、身边的榜样等文明行为典型人物选树宣传活动，建立健全文明行为典型选树宣传和帮扶制度。
并列两项任务
-/
def check_9d349b93e0eb_24 : Rule := ⟨"市、县（市）、区精神文明建设指导委员会办事机构和有关部门", "开展道德模范、身边好人、焦作楷模、身边的榜样等文明行为典型人物选树宣传活动", "建立健全文明行为典型选树宣传和帮扶制度", []⟩
theorem rule_9d349b93e0eb_24 (x : Record) :
    review check_9d349b93e0eb_24 x = .missing ↔ gap check_9d349b93e0eb_24 x :=
  missing_iff check_9d349b93e0eb_24 x
example : tests check_9d349b93e0eb_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第十四条（节选）　市、县（市、区）人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制，鼓励单位和个人在生产、生活中减少生活垃圾的产生，促进资源节约。
并列三项任务
-/
def check_a155eacb85eb_14 : Rule := ⟨"市、县（市、区）人民政府", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制", "鼓励单位和个人在生产、生活中减少生活垃圾的产生", ["促进资源节约"]⟩
theorem rule_a155eacb85eb_14 (x : Record) :
    review check_a155eacb85eb_14 x = .missing ↔ gap check_a155eacb85eb_14 x :=
  missing_iff check_a155eacb85eb_14 x
example : tests check_a155eacb85eb_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第四十条（节选）　物业管理、酒店餐饮、旅游等相关行业协会应当制定行业自律规范，开展本行业内的源头减量和生活垃圾分类的培训、指导和评价工作，引导、督促会员单位参与源头减量和生活垃圾分类工作。
并列三项任务
-/
def check_a155eacb85eb_40 : Rule := ⟨"物业管理、酒店餐饮、旅游等相关行业协会", "制定行业自律规范", "开展本行业内的源头减量和生活垃圾分类的培训、指导和评价工作", ["引导、督促会员单位参与源头减量和生活垃圾分类工作"]⟩
theorem rule_a155eacb85eb_40 (x : Record) :
    review check_a155eacb85eb_40 x = .missing ↔ gap check_a155eacb85eb_40 x :=
  missing_iff check_a155eacb85eb_40 x
example : tests check_a155eacb85eb_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

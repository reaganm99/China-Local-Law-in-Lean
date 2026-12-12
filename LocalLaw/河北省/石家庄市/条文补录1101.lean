import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第三十八条（节选）　市、县级人民政府应当设立人才发展专项资金，保障人才发展各项政策和工作的实施。
并列两项任务
-/
def check_39923fbda589_38 : Rule := ⟨"市、县级人民政府", "设立人才发展专项资金", "保障人才发展各项政策和工作的实施", []⟩
theorem rule_39923fbda589_38 (x : Record) :
    review check_39923fbda589_38 x = .missing ↔ gap check_39923fbda589_38 x :=
  missing_iff check_39923fbda589_38 x
example : tests check_39923fbda589_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第四十二条（节选）　市人才工作综合主管部门、人力资源和社会保障等相关部门应当建立对人才的跟踪服务机制，实行人才服务专员制度和用人单位联络员制度。
并列两项任务
-/
def check_39923fbda589_42 : Rule := ⟨"市人才工作综合主管部门、人力资源和社会保障等相关部门", "建立对人才的跟踪服务机制", "实行人才服务专员制度和用人单位联络员制度", []⟩
theorem rule_39923fbda589_42 (x : Record) :
    review check_39923fbda589_42 x = .missing ↔ gap check_39923fbda589_42 x :=
  missing_iff check_39923fbda589_42 x
example : tests check_39923fbda589_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第四十六条（节选）　市科技部门应当建立健全知识产权的侵权预防、预警和应对机制，加强知识产权保护；
并列两项任务
-/
def check_39923fbda589_46 : Rule := ⟨"市科技部门", "建立健全知识产权的侵权预防、预警和应对机制", "加强知识产权保护", []⟩
theorem rule_39923fbda589_46 (x : Record) :
    review check_39923fbda589_46 x = .missing ↔ gap check_39923fbda589_46 x :=
  missing_iff check_39923fbda589_46 x
example : tests check_39923fbda589_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当加强对行业协会、商会的指导监督，建立常态化沟通机制。
并列两项任务
-/
def check_cc0a9c3d7703_17 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强对行业协会、商会的指导监督", "建立常态化沟通机制", []⟩
theorem rule_cc0a9c3d7703_17 (x : Record) :
    review check_cc0a9c3d7703_17 x = .missing ↔ gap check_cc0a9c3d7703_17 x :=
  missing_iff check_cc0a9c3d7703_17 x
example : tests check_cc0a9c3d7703_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当推动经济、文化等方面的国际交流合作，提升教育、医疗、养老等重点领域公共服务国际化水平。
并列两项任务
-/
def check_cc0a9c3d7703_24 : Rule := ⟨"市、县（市、区）人民政府", "推动经济、文化等方面的国际交流合作", "提升教育、医疗、养老等重点领域公共服务国际化水平", []⟩
theorem rule_cc0a9c3d7703_24 (x : Record) :
    review check_cc0a9c3d7703_24 x = .missing ↔ gap check_cc0a9c3d7703_24 x :=
  missing_iff check_cc0a9c3d7703_24 x
example : tests check_cc0a9c3d7703_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强政务服务大厅的规范化建设，建立政务服务大厅进驻事项负面清单制度。
并列两项任务
-/
def check_cc0a9c3d7703_28 : Rule := ⟨"市、县（市、区）人民政府", "加强政务服务大厅的规范化建设", "建立政务服务大厅进驻事项负面清单制度", []⟩
theorem rule_cc0a9c3d7703_28 (x : Record) :
    review check_cc0a9c3d7703_28 x = .missing ↔ gap check_cc0a9c3d7703_28 x :=
  missing_iff check_cc0a9c3d7703_28 x
example : tests check_cc0a9c3d7703_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第五十五条（节选）　人力资源和社会保障部门应当加大对破产企业职工权益的保障力度，协调解决职工劳动报酬争议、社保转移、退休人员社会化管理、档案接转等事项。
并列两项任务
-/
def check_cc0a9c3d7703_55 : Rule := ⟨"人力资源和社会保障部门", "加大对破产企业职工权益的保障力度", "协调解决职工劳动报酬争议、社保转移、退休人员社会化管理、档案接转等事项", []⟩
theorem rule_cc0a9c3d7703_55 (x : Record) :
    review check_cc0a9c3d7703_55 x = .missing ↔ gap check_cc0a9c3d7703_55 x :=
  missing_iff check_cc0a9c3d7703_55 x
example : tests check_cc0a9c3d7703_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第五十九条（节选）　市、县（市、区）人民代表大会常务委员会应当采取听取和审议专项工作报告、执法检查、专题询问、质询、特定问题调查等方式，加强对优化营商环境工作的监督。
并列两项任务
-/
def check_cc0a9c3d7703_59 : Rule := ⟨"市、县（市、区）人民代表大会常务委员会", "采取听取和审议专项工作报告、执法检查、专题询问、质询、特定问题调查等方式", "加强对优化营商环境工作的监督", []⟩
theorem rule_cc0a9c3d7703_59 (x : Record) :
    review check_cc0a9c3d7703_59 x = .missing ↔ gap check_cc0a9c3d7703_59 x :=
  missing_iff check_cc0a9c3d7703_59 x
example : tests check_cc0a9c3d7703_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第二十五条（节选）　市、县（市、区）体育主管部门应当完善体育指导人员队伍标准化建设，加强专业化培训。
并列两项任务
-/
def check_538ab0144956_25 : Rule := ⟨"市、县（市、区）体育主管部门", "完善体育指导人员队伍标准化建设", "加强专业化培训", []⟩
theorem rule_538ab0144956_25 (x : Record) :
    review check_538ab0144956_25 x = .missing ↔ gap check_538ab0144956_25 x :=
  missing_iff check_538ab0144956_25 x
example : tests check_538ab0144956_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第三十条（节选）　市、县（市、区）人民政府应当推动体育与医疗健康的融合发展，加强运动健康干预，发挥全民健身在健康促进、慢性病预防和康复等方面的积极作用。
并列三项任务
-/
def check_538ab0144956_30 : Rule := ⟨"市、县（市、区）人民政府", "推动体育与医疗健康的融合发展", "加强运动健康干预", ["发挥全民健身在健康促进、慢性病预防和康复等方面的积极作用"]⟩
theorem rule_538ab0144956_30 (x : Record) :
    review check_538ab0144956_30 x = .missing ↔ gap check_538ab0144956_30 x :=
  missing_iff check_538ab0144956_30 x
example : tests check_538ab0144956_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第三十二条（节选）　市、县（市、区）体育、旅游主管部门应当鼓励体育旅游业发展，支持推广冰雪运动、山地户外运动、水上运动、汽车摩托车等体育旅游项目。
并列两项任务
-/
def check_538ab0144956_32 : Rule := ⟨"市、县（市、区）体育、旅游主管部门", "鼓励体育旅游业发展", "支持推广冰雪运动、山地户外运动、水上运动、汽车摩托车等体育旅游项目", []⟩
theorem rule_538ab0144956_32 (x : Record) :
    review check_538ab0144956_32 x = .missing ↔ gap check_538ab0144956_32 x :=
  missing_iff check_538ab0144956_32 x
example : tests check_538ab0144956_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当鼓励、支持体育用品制造业、健身活动服务业的发展，提升体育用品的质量水平和承接政府购买服务的能力。
并列两项任务
-/
def check_538ab0144956_33 : Rule := ⟨"市、县（市、区）人民政府", "鼓励、支持体育用品制造业、健身活动服务业的发展", "提升体育用品的质量水平和承接政府购买服务的能力", []⟩
theorem rule_538ab0144956_33 (x : Record) :
    review check_538ab0144956_33 x = .missing ↔ gap check_538ab0144956_33 x :=
  missing_iff check_538ab0144956_33 x
example : tests check_538ab0144956_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第十二条（节选）　市和县（市、区）人民政府及有关部门应当加强文明城市、文明村镇、文明单位、文明校园、文明家庭等建设，组织公共文明工作宣传、评选活动。
并列两项任务
-/
def check_c660a187536d_12 : Rule := ⟨"市和县（市、区）人民政府及有关部门", "加强文明城市、文明村镇、文明单位、文明校园、文明家庭等建设", "组织公共文明工作宣传、评选活动", []⟩
theorem rule_c660a187536d_12 (x : Record) :
    review check_c660a187536d_12 x = .missing ↔ gap check_c660a187536d_12 x :=
  missing_iff check_c660a187536d_12 x
example : tests check_c660a187536d_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第二十二条（节选）　县级以上人大常委会应当加强备案审查制度和能力建设，建立健全备案审查工作机构，加强业务培训，提高备案审查工作水平。
并列四项任务
-/
def check_70986d3f0121_22 : Rule := ⟨"县级以上人大常委会", "加强备案审查制度和能力建设", "建立健全备案审查工作机构", ["加强业务培训", "提高备案审查工作水平"]⟩
theorem rule_70986d3f0121_22 (x : Record) :
    review check_70986d3f0121_22 x = .missing ↔ gap check_70986d3f0121_22 x :=
  missing_iff check_70986d3f0121_22 x
example : tests check_70986d3f0121_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第五十八条（节选）　市、县（市）、区人民政府应当建立健全包括考评、问责、信息共享等在内的违法建设查处工作机制，明确责任分工，加强违法建设查处工作。
并列三项任务
-/
def check_c9f8eb2faa87_58 : Rule := ⟨"市、县（市）、区人民政府", "建立健全包括考评、问责、信息共享等在内的违法建设查处工作机制", "明确责任分工", ["加强违法建设查处工作"]⟩
theorem rule_c9f8eb2faa87_58 (x : Record) :
    review check_c9f8eb2faa87_58 x = .missing ↔ gap check_c9f8eb2faa87_58 x :=
  missing_iff check_c9f8eb2faa87_58 x
example : tests check_c9f8eb2faa87_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第六条（节选）　街道办事处、乡镇人民政府应当配合做好城市更新相关工作，维护辖区内的城市更新活动正常秩序。
并列两项任务
-/
def check_f15c3b689913_6 : Rule := ⟨"街道办事处、乡镇人民政府", "配合做好城市更新相关工作", "维护辖区内的城市更新活动正常秩序", []⟩
theorem rule_f15c3b689913_6 (x : Record) :
    review check_f15c3b689913_6 x = .missing ↔ gap check_f15c3b689913_6 x :=
  missing_iff check_f15c3b689913_6 x
example : tests check_f15c3b689913_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三十一条（节选）　行政审批、住房和城乡建设、自然资源和规划等部门应当建立科学合理的并联审批工作机制，提高项目审批效率。
并列两项任务
-/
def check_f15c3b689913_31 : Rule := ⟨"行政审批、住房和城乡建设、自然资源和规划等部门", "建立科学合理的并联审批工作机制", "提高项目审批效率", []⟩
theorem rule_f15c3b689913_31 (x : Record) :
    review check_f15c3b689913_31 x = .missing ↔ gap check_f15c3b689913_31 x :=
  missing_iff check_f15c3b689913_31 x
example : tests check_f15c3b689913_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第三十条（节选）　市、县级人民政府应当加快发展、推广应用节能环保型和新能源汽车，完善配套基础设施建设。
并列两项任务
-/
def check_685506ab50f3_30 : Rule := ⟨"市、县级人民政府", "加快发展、推广应用节能环保型和新能源汽车", "完善配套基础设施建设", []⟩
theorem rule_685506ab50f3_30 (x : Record) :
    review check_685506ab50f3_30 x = .missing ↔ gap check_685506ab50f3_30 x :=
  missing_iff check_685506ab50f3_30 x
example : tests check_685506ab50f3_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第三十七条（节选）　市、县级人民政府应当优化道路建设和管理，改善道路交通状况，加强行人、自行车交通系统建设，保障和改善城市道路的自行车行驶和行人步行条件。
并列四项任务
-/
def check_685506ab50f3_37 : Rule := ⟨"市、县级人民政府", "优化道路建设和管理", "改善道路交通状况", ["加强行人、自行车交通系统建设", "保障和改善城市道路的自行车行驶和行人步行条件"]⟩
theorem rule_685506ab50f3_37 (x : Record) :
    review check_685506ab50f3_37 x = .missing ↔ gap check_685506ab50f3_37 x :=
  missing_iff check_685506ab50f3_37 x
example : tests check_685506ab50f3_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第九条（节选）　市发展改革、工业和信息化、网信、数据资源管理、通信管理等部门应当统筹推进算力基础设施建设，整合、改造、提升现有数据中心，促进形成布局合理、存算均衡、绿色低碳、安全可控、协同高效的算力基础设施体系。
并列三项任务
-/
def check_fc1a52ed38b8_9 : Rule := ⟨"市发展改革、工业和信息化、网信、数据资源管理、通信管理等部门", "统筹推进算力基础设施建设", "整合、改造、提升现有数据中心", ["促进形成布局合理、存算均衡、绿色低碳、安全可控、协同高效的算力基础设施体系"]⟩
theorem rule_fc1a52ed38b8_9 (x : Record) :
    review check_fc1a52ed38b8_9 x = .missing ↔ gap check_fc1a52ed38b8_9 x :=
  missing_iff check_fc1a52ed38b8_9 x
example : tests check_fc1a52ed38b8_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第十四条（节选）　市、县（市、区）人民政府工业和信息化、发展改革、科学技术等部门应当推动通信设备及系统产业发展，加快推进通信技术、系统和产品的研发创新及产业化，培育打造国内集卫星通信系统设计、产品研发、生产销售、系统集成于一体的全产业链。
并列三项任务
-/
def check_fc1a52ed38b8_14 : Rule := ⟨"市、县（市、区）人民政府工业和信息化、发展改革、科学技术等部门", "推动通信设备及系统产业发展", "加快推进通信技术、系统和产品的研发创新及产业化", ["培育打造国内集卫星通信系统设计、产品研发、生产销售、系统集成于一体的全产业链"]⟩
theorem rule_fc1a52ed38b8_14 (x : Record) :
    review check_fc1a52ed38b8_14 x = .missing ↔ gap check_fc1a52ed38b8_14 x :=
  missing_iff check_fc1a52ed38b8_14 x
example : tests check_fc1a52ed38b8_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第十五条（节选）　市、县（市、区）人民政府工业和信息化、发展改革、科学技术等部门应当推动半导体和集成电路产业创新发展，推动卫星通信芯片、射频芯片、光通信芯片、北斗导航芯片、高端传感器芯片等研发及产业化，推进高端传感器、微波射频电路等特色专用工艺生产线建设；
并列三项任务
-/
def check_fc1a52ed38b8_15 : Rule := ⟨"市、县（市、区）人民政府工业和信息化、发展改革、科学技术等部门", "推动半导体和集成电路产业创新发展", "推动卫星通信芯片、射频芯片、光通信芯片、北斗导航芯片、高端传感器芯片等研发及产业化", ["推进高端传感器、微波射频电路等特色专用工艺生产线建设"]⟩
theorem rule_fc1a52ed38b8_15 (x : Record) :
    review check_fc1a52ed38b8_15 x = .missing ↔ gap check_fc1a52ed38b8_15 x :=
  missing_iff check_fc1a52ed38b8_15 x
example : tests check_fc1a52ed38b8_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第十六条（节选）　市、县（市、区）人民政府工业和信息化、发展改革、科学技术等部门应当推动新型显示产业的发展，培育壮大上游核心材料、中游面板制造、下游终端应用全产业链。
并列两项任务
-/
def check_fc1a52ed38b8_16 : Rule := ⟨"市、县（市、区）人民政府工业和信息化、发展改革、科学技术等部门", "推动新型显示产业的发展", "培育壮大上游核心材料、中游面板制造、下游终端应用全产业链", []⟩
theorem rule_fc1a52ed38b8_16 (x : Record) :
    review check_fc1a52ed38b8_16 x = .missing ↔ gap check_fc1a52ed38b8_16 x :=
  missing_iff check_fc1a52ed38b8_16 x
example : tests check_fc1a52ed38b8_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第十七条（节选）　市、县（市、区）人民政府科学技术、发展改革、工业和信息化等部门应当推动人工智能产业创新发展，推进计算机视听觉、生物特征识别、自然语言理解、机器翻译等人工智能关键技术在相关领域的应用。
并列两项任务
-/
def check_fc1a52ed38b8_17 : Rule := ⟨"市、县（市、区）人民政府科学技术、发展改革、工业和信息化等部门", "推动人工智能产业创新发展", "推进计算机视听觉、生物特征识别、自然语言理解、机器翻译等人工智能关键技术在相关领域的应用", []⟩
theorem rule_fc1a52ed38b8_17 (x : Record) :
    review check_fc1a52ed38b8_17 x = .missing ↔ gap check_fc1a52ed38b8_17 x :=
  missing_iff check_fc1a52ed38b8_17 x
example : tests check_fc1a52ed38b8_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第十九条（节选）　市、县（市、区）人民政府发展改革、科学技术、工业和信息化等部门应当支持卫星导航与位置服务产业创新发展，支持卫星导航技术与装备相关研发机构加强自主核心技术和产品研发；
并列两项任务
-/
def check_fc1a52ed38b8_19 : Rule := ⟨"市、县（市、区）人民政府发展改革、科学技术、工业和信息化等部门", "支持卫星导航与位置服务产业创新发展", "支持卫星导航技术与装备相关研发机构加强自主核心技术和产品研发", []⟩
theorem rule_fc1a52ed38b8_19 (x : Record) :
    review check_fc1a52ed38b8_19 x = .missing ↔ gap check_fc1a52ed38b8_19 x :=
  missing_iff check_fc1a52ed38b8_19 x
example : tests check_fc1a52ed38b8_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第二十条（节选）　市、县（市、区）人民政府工业和信息化、发展改革、科学技术、数据资源管理等部门应当统筹大数据产业发展，完善大数据产业链，推进数据资源要素与各产业的融合，培育大数据产业新技术和新业态。
并列四项任务
-/
def check_fc1a52ed38b8_20 : Rule := ⟨"市、县（市、区）人民政府工业和信息化、发展改革、科学技术、数据资源管理等部门", "统筹大数据产业发展", "完善大数据产业链", ["推进数据资源要素与各产业的融合", "培育大数据产业新技术和新业态"]⟩
theorem rule_fc1a52ed38b8_20 (x : Record) :
    review check_fc1a52ed38b8_20 x = .missing ↔ gap check_fc1a52ed38b8_20 x :=
  missing_iff check_fc1a52ed38b8_20 x
example : tests check_fc1a52ed38b8_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第二十五条（节选）　市、县（市、区）人民政府工业和信息化等部门应当推动生物医药、装备制造、现代食品、钢铁、石油化工等行业加快数字化转型，推动研发设计、生产制造、仓储物流、营销服务等业务环节数字化，培育智能化生产、网络化协同、个性化定制、服务化延伸、数字化管理等智能制造新模式新业态，推广建设柔性生产线、智能车间、智能工厂、智慧供应链，培育智能制造示范企业。
并列五项任务
-/
def check_fc1a52ed38b8_25 : Rule := ⟨"市、县（市、区）人民政府工业和信息化等部门", "推动生物医药、装备制造、现代食品、钢铁、石油化工等行业加快数字化转型", "推动研发设计、生产制造、仓储物流、营销服务等业务环节数字化", ["培育智能化生产、网络化协同、个性化定制、服务化延伸、数字化管理等智能制造新模式新业态", "推广建设柔性生产线、智能车间、智能工厂、智慧供应链", "培育智能制造示范企业"]⟩
theorem rule_fc1a52ed38b8_25 (x : Record) :
    review check_fc1a52ed38b8_25 x = .missing ↔ gap check_fc1a52ed38b8_25 x :=
  missing_iff check_fc1a52ed38b8_25 x
example : tests check_fc1a52ed38b8_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第二十六条（节选）　市、县（市、区）工业和信息化、通信管理等部门应当推动改造升级工业互联网内外网络，推进完善工业互联网标识解析二级节点建设。
并列两项任务
-/
def check_fc1a52ed38b8_26 : Rule := ⟨"市、县（市、区）工业和信息化、通信管理等部门", "推动改造升级工业互联网内外网络", "推进完善工业互联网标识解析二级节点建设", []⟩
theorem rule_fc1a52ed38b8_26 (x : Record) :
    review check_fc1a52ed38b8_26 x = .missing ↔ gap check_fc1a52ed38b8_26 x :=
  missing_iff check_fc1a52ed38b8_26 x
example : tests check_fc1a52ed38b8_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第二十八条（节选）　市、县（市、区）人民政府交通运输、发展改革、城市管理、公安机关交通管理、轨道交通、数据资源管理等部门应当统筹推进智慧交通体系建设，推动新一代信息技术与交通运输融合，加快北斗导航技术应用，构建综合交通信息枢纽，建设涵盖重点领域、重点区域、移动装备的交通运行监测系统。
并列五项任务
-/
def check_fc1a52ed38b8_28 : Rule := ⟨"市、县（市、区）人民政府交通运输、发展改革、城市管理、公安机关交通管理、轨道交通、数据资源管理等部门", "统筹推进智慧交通体系建设", "推动新一代信息技术与交通运输融合", ["加快北斗导航技术应用", "构建综合交通信息枢纽", "建设涵盖重点领域、重点区域、移动装备的交通运行监测系统"]⟩
theorem rule_fc1a52ed38b8_28 (x : Record) :
    review check_fc1a52ed38b8_28 x = .missing ↔ gap check_fc1a52ed38b8_28 x :=
  missing_iff check_fc1a52ed38b8_28 x
example : tests check_fc1a52ed38b8_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第二十九条（节选）　市、县（市、区）人民政府发展改革、商务等部门应当支持智慧口岸建设，完善智能通关系统，促进国际联运办理流程电子化，推动相关企业参与国际铁路运输等物流数字化平台建设与对接。
并列四项任务
-/
def check_fc1a52ed38b8_29 : Rule := ⟨"市、县（市、区）人民政府发展改革、商务等部门", "支持智慧口岸建设", "完善智能通关系统", ["促进国际联运办理流程电子化", "推动相关企业参与国际铁路运输等物流数字化平台建设与对接"]⟩
theorem rule_fc1a52ed38b8_29 (x : Record) :
    review check_fc1a52ed38b8_29 x = .missing ↔ gap check_fc1a52ed38b8_29 x :=
  missing_iff check_fc1a52ed38b8_29 x
example : tests check_fc1a52ed38b8_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第三十一条（节选）　市、县（市、区）人民政府商务、市场监管等部门应当推动超市等传统商业数字化转型，培育直播电商、线上会展等业态，推动本土传统品牌、老字号数字化推广。
并列三项任务
-/
def check_fc1a52ed38b8_31 : Rule := ⟨"市、县（市、区）人民政府商务、市场监管等部门", "推动超市等传统商业数字化转型", "培育直播电商、线上会展等业态", ["推动本土传统品牌、老字号数字化推广"]⟩
theorem rule_fc1a52ed38b8_31 (x : Record) :
    review check_fc1a52ed38b8_31 x = .missing ↔ gap check_fc1a52ed38b8_31 x :=
  missing_iff check_fc1a52ed38b8_31 x
example : tests check_fc1a52ed38b8_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第三十二条（节选）　市、县（市、区）人民政府卫生健康部门应当支持医疗卫生机构数字化改造，促进智慧医疗便民服务；
并列两项任务
-/
def check_fc1a52ed38b8_32 : Rule := ⟨"市、县（市、区）人民政府卫生健康部门", "支持医疗卫生机构数字化改造", "促进智慧医疗便民服务", []⟩
theorem rule_fc1a52ed38b8_32 (x : Record) :
    review check_fc1a52ed38b8_32 x = .missing ↔ gap check_fc1a52ed38b8_32 x :=
  missing_iff check_fc1a52ed38b8_32 x
example : tests check_fc1a52ed38b8_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第三十三条（节选）　市、县（市、区）人民政府民政、卫生健康、体育、文化广电旅游、工业和信息化等部门应当支持智慧健康养老和助残产业发展，扩大适老化数字技术和智能产品的供给，普及数字技术在老年人、残疾人出行、就医、消费、文体等服务事项中的应用。
并列三项任务
-/
def check_fc1a52ed38b8_33 : Rule := ⟨"市、县（市、区）人民政府民政、卫生健康、体育、文化广电旅游、工业和信息化等部门", "支持智慧健康养老和助残产业发展", "扩大适老化数字技术和智能产品的供给", ["普及数字技术在老年人、残疾人出行、就医、消费、文体等服务事项中的应用"]⟩
theorem rule_fc1a52ed38b8_33 (x : Record) :
    review check_fc1a52ed38b8_33 x = .missing ↔ gap check_fc1a52ed38b8_33 x :=
  missing_iff check_fc1a52ed38b8_33 x
example : tests check_fc1a52ed38b8_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第三十五条（节选）　市、县（市、区）人民政府文化广电旅游部门应当支持数字技术在文化旅游领域的应用，推动文化场馆的数字化改造；
并列两项任务
-/
def check_fc1a52ed38b8_35 : Rule := ⟨"市、县（市、区）人民政府文化广电旅游部门", "支持数字技术在文化旅游领域的应用", "推动文化场馆的数字化改造", []⟩
theorem rule_fc1a52ed38b8_35 (x : Record) :
    review check_fc1a52ed38b8_35 x = .missing ↔ gap check_fc1a52ed38b8_35 x :=
  missing_iff check_fc1a52ed38b8_35 x
example : tests check_fc1a52ed38b8_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第四十二条（节选）　市、县（市、区）数据资源管理、商务、民政及综合治理等部门应当推动基层社区治理数字化，构建网格化、精细化、信息化智慧社区服务体系，推动政务、商务、服务、家务等社区功能数字化，加强社区网格化治理平台与智慧社区各系统的协同。
并列四项任务
-/
def check_fc1a52ed38b8_42 : Rule := ⟨"市、县（市、区）数据资源管理、商务、民政及综合治理等部门", "推动基层社区治理数字化", "构建网格化、精细化、信息化智慧社区服务体系", ["推动政务、商务、服务、家务等社区功能数字化", "加强社区网格化治理平台与智慧社区各系统的协同"]⟩
theorem rule_fc1a52ed38b8_42 (x : Record) :
    review check_fc1a52ed38b8_42 x = .missing ↔ gap check_fc1a52ed38b8_42 x :=
  missing_iff check_fc1a52ed38b8_42 x
example : tests check_fc1a52ed38b8_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第四十八条（节选）　市、县（市、区）网信部门应当统筹协调公安、通信管理等有关部门，强化跨领域网络安全信息共享和工作协同，建立全市网络安全监测、预警、应急响应联动机制，提升网络安全态势感知、威胁发现、应急指挥、协同处置和攻击溯源能力。
并列四项任务
-/
def check_fc1a52ed38b8_48 : Rule := ⟨"市、县（市、区）网信部门", "统筹协调公安、通信管理等有关部门", "强化跨领域网络安全信息共享和工作协同", ["建立全市网络安全监测、预警、应急响应联动机制", "提升网络安全态势感知、威胁发现、应急指挥、协同处置和攻击溯源能力"]⟩
theorem rule_fc1a52ed38b8_48 (x : Record) :
    review check_fc1a52ed38b8_48 x = .missing ↔ gap check_fc1a52ed38b8_48 x :=
  missing_iff check_fc1a52ed38b8_48 x
example : tests check_fc1a52ed38b8_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第五十四条（节选）　市、县（市、区）人才工作、人力资源和社会保障、教育等部门应当制定专项政策，加大对急需紧缺、高层次人才的培养；
并列两项任务
-/
def check_fc1a52ed38b8_54 : Rule := ⟨"市、县（市、区）人才工作、人力资源和社会保障、教育等部门", "制定专项政策", "加大对急需紧缺、高层次人才的培养", []⟩
theorem rule_fc1a52ed38b8_54 (x : Record) :
    review check_fc1a52ed38b8_54 x = .missing ↔ gap check_fc1a52ed38b8_54 x :=
  missing_iff check_fc1a52ed38b8_54 x
example : tests check_fc1a52ed38b8_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第五十五条（节选）　市、县（市、区）人民政府及其数据资源管理、科学技术、行政审批、人力资源和社会保障等部门以及税务机关应当推广应用数字技术，开展大数据分析与应用，推动惠企政策智能匹配、快速兑现。
并列三项任务
-/
def check_fc1a52ed38b8_55 : Rule := ⟨"市、县（市、区）人民政府及其数据资源管理、科学技术、行政审批、人力资源和社会保障等部门以及税务机关", "推广应用数字技术", "开展大数据分析与应用", ["推动惠企政策智能匹配、快速兑现"]⟩
theorem rule_fc1a52ed38b8_55 (x : Record) :
    review check_fc1a52ed38b8_55 x = .missing ↔ gap check_fc1a52ed38b8_55 x :=
  missing_iff check_fc1a52ed38b8_55 x
example : tests check_fc1a52ed38b8_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第五十六条（节选）　市人民政府应当编制数字技术创新产品目录，推进创新产品首台、首套示范应用。
并列两项任务
-/
def check_fc1a52ed38b8_56 : Rule := ⟨"市人民政府", "编制数字技术创新产品目录", "推进创新产品首台、首套示范应用", []⟩
theorem rule_fc1a52ed38b8_56 (x : Record) :
    review check_fc1a52ed38b8_56 x = .missing ↔ gap check_fc1a52ed38b8_56 x :=
  missing_iff check_fc1a52ed38b8_56 x
example : tests check_fc1a52ed38b8_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第五十八条（节选）　市、县（市、区）人民政府知识产权管理、司法行政等部门应当支持培育和发展数字经济相关知识产权交易市场、健全知识产权交易规范，促进与数字经济相关的知识产权价值实现。
并列两项任务
-/
def check_fc1a52ed38b8_58 : Rule := ⟨"市、县（市、区）人民政府知识产权管理、司法行政等部门", "支持培育和发展数字经济相关知识产权交易市场、健全知识产权交易规范", "促进与数字经济相关的知识产权价值实现", []⟩
theorem rule_fc1a52ed38b8_58 (x : Record) :
    review check_fc1a52ed38b8_58 x = .missing ↔ gap check_fc1a52ed38b8_58 x :=
  missing_iff check_fc1a52ed38b8_58 x
example : tests check_fc1a52ed38b8_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第三十条（节选）　政府有关职能部门和单位应当加强日常消防安全巡查，做好文物保护及人员密集区域安全应急预案。
并列两项任务
-/
def check_705e708effef_30 : Rule := ⟨"政府有关职能部门和单位", "加强日常消防安全巡查", "做好文物保护及人员密集区域安全应急预案", []⟩
theorem rule_705e708effef_30 (x : Record) :
    review check_705e708effef_30 x = .missing ↔ gap check_705e708effef_30 x :=
  missing_iff check_705e708effef_30 x
example : tests check_705e708effef_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第十八条（节选）　市、沿河县（市、区）人民政府及其有关部门应当制定和完善防洪、水污染、防火、工程设施等突发事件的应急预案，明确责任主体、预警预报与响应程序、应急处置及保障措施、事后恢复等内容。
并列两项任务
-/
def check_63307f983d56_18 : Rule := ⟨"市、沿河县（市、区）人民政府及其有关部门", "制定和完善防洪、水污染、防火、工程设施等突发事件的应急预案", "明确责任主体、预警预报与响应程序、应急处置及保障措施、事后恢复等内容", []⟩
theorem rule_63307f983d56_18 (x : Record) :
    review check_63307f983d56_18 x = .missing ↔ gap check_63307f983d56_18 x :=
  missing_iff check_63307f983d56_18 x
example : tests check_63307f983d56_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第三十二条（节选）　市、沿河县（市、区）人民政府应当加强产业源头管控，调整优化不符合生态环境功能定位的产业布局、规模和结构，促进沿河区域经济绿色低碳循环发展。
并列三项任务
-/
def check_63307f983d56_32 : Rule := ⟨"市、沿河县（市、区）人民政府", "加强产业源头管控", "调整优化不符合生态环境功能定位的产业布局、规模和结构", ["促进沿河区域经济绿色低碳循环发展"]⟩
theorem rule_63307f983d56_32 (x : Record) :
    review check_63307f983d56_32 x = .missing ↔ gap check_63307f983d56_32 x :=
  missing_iff check_63307f983d56_32 x
example : tests check_63307f983d56_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第七条（节选）　市、县级人民政府应当拓宽知识产权对外交流渠道，鼓励和支持企业、高等学校、科研机构、社会组织等依法开展知识产权国际交流合作。
并列两项任务
-/
def check_5e48f562cb68_7 : Rule := ⟨"市、县级人民政府", "拓宽知识产权对外交流渠道", "鼓励和支持企业、高等学校、科研机构、社会组织等依法开展知识产权国际交流合作", []⟩
theorem rule_5e48f562cb68_7 (x : Record) :
    review check_5e48f562cb68_7 x = .missing ↔ gap check_5e48f562cb68_7 x :=
  missing_iff check_5e48f562cb68_7 x
example : tests check_5e48f562cb68_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第九条（节选）　市、县级人民政府应当加强规划引导和政策支持，建立健全知识产权培育创造和转化运用机制，引导企业、高等学校、科研机构等单位和个人围绕重点产业和关键领域开展精准创新，培育和创造高价值知识产权，推动知识产权高效转化运用。
并列五项任务
-/
def check_5e48f562cb68_9 : Rule := ⟨"市、县级人民政府", "加强规划引导和政策支持", "建立健全知识产权培育创造和转化运用机制", ["引导企业、高等学校、科研机构等单位和个人围绕重点产业和关键领域开展精准创新", "培育和创造高价值知识产权", "推动知识产权高效转化运用"]⟩
theorem rule_5e48f562cb68_9 (x : Record) :
    review check_5e48f562cb68_9 x = .missing ↔ gap check_5e48f562cb68_9 x :=
  missing_iff check_5e48f562cb68_9 x
example : tests check_5e48f562cb68_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第十一条（节选）　市、县级人民政府及其市场监督管理等部门应当开展专利转化运用精准对接服务，引导高等学校和科研机构按照产业细分领域向企业匹配推送，促进专利转化和运用。
并列三项任务
-/
def check_5e48f562cb68_11 : Rule := ⟨"市、县级人民政府及其市场监督管理等部门", "开展专利转化运用精准对接服务", "引导高等学校和科研机构按照产业细分领域向企业匹配推送", ["促进专利转化和运用"]⟩
theorem rule_5e48f562cb68_11 (x : Record) :
    review check_5e48f562cb68_11 x = .missing ↔ gap check_5e48f562cb68_11 x :=
  missing_iff check_5e48f562cb68_11 x
example : tests check_5e48f562cb68_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第十二条（节选）　市、县级人民政府及其市场监督管理等部门应当推进商标品牌建设，支持经营主体制定符合自身发展特点的商标战略，培育知名品牌。
并列三项任务
-/
def check_5e48f562cb68_12 : Rule := ⟨"市、县级人民政府及其市场监督管理等部门", "推进商标品牌建设", "支持经营主体制定符合自身发展特点的商标战略", ["培育知名品牌"]⟩
theorem rule_5e48f562cb68_12 (x : Record) :
    review check_5e48f562cb68_12 x = .missing ↔ gap check_5e48f562cb68_12 x :=
  missing_iff check_5e48f562cb68_12 x
example : tests check_5e48f562cb68_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第十四条（节选）　市、县级人民政府及其市场监督管理等部门应当建立健全地理标志产品标准体系、检验检测体系和质量管理体系，开展地理标志宣传推介活动，推动地理标志与特色产业发展、历史文化传承、乡村振兴有机融合，提升石家庄地理标志品牌的知名度和市场竞争力。
并列四项任务
-/
def check_5e48f562cb68_14 : Rule := ⟨"市、县级人民政府及其市场监督管理等部门", "建立健全地理标志产品标准体系、检验检测体系和质量管理体系", "开展地理标志宣传推介活动", ["推动地理标志与特色产业发展、历史文化传承、乡村振兴有机融合", "提升石家庄地理标志品牌的知名度和市场竞争力"]⟩
theorem rule_5e48f562cb68_14 (x : Record) :
    review check_5e48f562cb68_14 x = .missing ↔ gap check_5e48f562cb68_14 x :=
  missing_iff check_5e48f562cb68_14 x
example : tests check_5e48f562cb68_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第十五条（节选）　市、县级人民政府及其版权部门应当采取措施，鼓励和支持文学、文化创意、动漫游戏等方面优秀作品的创作、推广、应用和传播，引导著作权人依法进行著作权登记。
并列三项任务
-/
def check_5e48f562cb68_15 : Rule := ⟨"市、县级人民政府及其版权部门", "采取措施", "鼓励和支持文学、文化创意、动漫游戏等方面优秀作品的创作、推广、应用和传播", ["引导著作权人依法进行著作权登记"]⟩
theorem rule_5e48f562cb68_15 (x : Record) :
    review check_5e48f562cb68_15 x = .missing ↔ gap check_5e48f562cb68_15 x :=
  missing_iff check_5e48f562cb68_15 x
example : tests check_5e48f562cb68_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第十八条（节选）　市、县级人民政府及其负有知识产权管理职责的部门应当加强知识产权交易、产业知识产权运营等平台建设，推进与国家知识产权运营平台、京津冀科技资源创新服务平台的互联互通，提升知识产权转化效益。
并列三项任务
-/
def check_5e48f562cb68_18 : Rule := ⟨"市、县级人民政府及其负有知识产权管理职责的部门", "加强知识产权交易、产业知识产权运营等平台建设", "推进与国家知识产权运营平台、京津冀科技资源创新服务平台的互联互通", ["提升知识产权转化效益"]⟩
theorem rule_5e48f562cb68_18 (x : Record) :
    review check_5e48f562cb68_18 x = .missing ↔ gap check_5e48f562cb68_18 x :=
  missing_iff check_5e48f562cb68_18 x
example : tests check_5e48f562cb68_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第十九条（节选）　市、县级人民政府应当采取贴息补助、风险补偿、保费补助等方式，引导和支持企业开展知识产权质押融资、购买知识产权保险。
并列两项任务
-/
def check_5e48f562cb68_19 : Rule := ⟨"市、县级人民政府", "采取贴息补助、风险补偿、保费补助等方式", "引导和支持企业开展知识产权质押融资、购买知识产权保险", []⟩
theorem rule_5e48f562cb68_19 (x : Record) :
    review check_5e48f562cb68_19 x = .missing ↔ gap check_5e48f562cb68_19 x :=
  missing_iff check_5e48f562cb68_19 x
example : tests check_5e48f562cb68_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第二十五条（节选）　市、县级人民政府及其负有知识产权管理职责的部门应当完善知识产权维权援助机制，提升维权援助服务能力，加强知识产权维权援助与行政执法、行政裁决、司法保护、仲裁调解等工作的衔接。
并列三项任务
-/
def check_5e48f562cb68_25 : Rule := ⟨"市、县级人民政府及其负有知识产权管理职责的部门", "完善知识产权维权援助机制", "提升维权援助服务能力", ["加强知识产权维权援助与行政执法、行政裁决、司法保护、仲裁调解等工作的衔接"]⟩
theorem rule_5e48f562cb68_25 (x : Record) :
    review check_5e48f562cb68_25 x = .missing ↔ gap check_5e48f562cb68_25 x :=
  missing_iff check_5e48f562cb68_25 x
example : tests check_5e48f562cb68_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第二十九条（节选）　市、县级人民政府应当加强知识产权领域诚信体系建设，推进失信联合惩戒机制落实。
并列两项任务
-/
def check_5e48f562cb68_29 : Rule := ⟨"市、县级人民政府", "加强知识产权领域诚信体系建设", "推进失信联合惩戒机制落实", []⟩
theorem rule_5e48f562cb68_29 (x : Record) :
    review check_5e48f562cb68_29 x = .missing ↔ gap check_5e48f562cb68_29 x :=
  missing_iff check_5e48f562cb68_29 x
example : tests check_5e48f562cb68_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第三十九条（节选）　市、县级人民政府及其相关部门应当加强知识产权人才队伍的专业化、职业化建设，完善人才评价激励、流动配置机制。
并列两项任务
-/
def check_5e48f562cb68_39 : Rule := ⟨"市、县级人民政府及其相关部门", "加强知识产权人才队伍的专业化、职业化建设", "完善人才评价激励、流动配置机制", []⟩
theorem rule_5e48f562cb68_39 (x : Record) :
    review check_5e48f562cb68_39 x = .missing ↔ gap check_5e48f562cb68_39 x :=
  missing_iff check_5e48f562cb68_39 x
example : tests check_5e48f562cb68_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

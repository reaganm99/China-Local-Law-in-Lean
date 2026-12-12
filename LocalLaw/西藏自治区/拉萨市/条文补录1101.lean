import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第八条（节选）　市、水系流经的区人民政府及其相关部门应当组织开展水系保护宣传教育，引导公众参与保护工作。
并列两项任务
-/
def check_235a1e614333_8 : Rule := ⟨"市、水系流经的区人民政府及其相关部门", "组织开展水系保护宣传教育", "引导公众参与保护工作", []⟩
theorem rule_235a1e614333_8 (x : Record) :
    review check_235a1e614333_8 x = .missing ↔ gap check_235a1e614333_8 x :=
  missing_iff check_235a1e614333_8 x
example : tests check_235a1e614333_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第四十六条（节选）　市人民代表大会常务委员会工作机构应当加强与承办单位和相关代表的联系，督促代表建议、批评和意见的办理和落实。
并列两项任务
-/
def check_fc288d91b5cd_46 : Rule := ⟨"市人民代表大会常务委员会工作机构", "加强与承办单位和相关代表的联系", "督促代表建议、批评和意见的办理和落实", []⟩
theorem rule_fc288d91b5cd_46 (x : Record) :
    review check_fc288d91b5cd_46 x = .missing ↔ gap check_fc288d91b5cd_46 x :=
  missing_iff check_fc288d91b5cd_46 x
example : tests check_fc288d91b5cd_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第四十七条（节选）　市人民代表大会常务委员会、市人民代表大会专门委员会应当加强同代表的联系，接受代表监督。
并列两项任务
-/
def check_fc288d91b5cd_47 : Rule := ⟨"市人民代表大会常务委员会、市人民代表大会专门委员会", "加强同代表的联系", "接受代表监督", []⟩
theorem rule_fc288d91b5cd_47 (x : Record) :
    review check_fc288d91b5cd_47 x = .missing ↔ gap check_fc288d91b5cd_47 x :=
  missing_iff check_fc288d91b5cd_47 x
example : tests check_fc288d91b5cd_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第四条（节选）　市、县（区）人民政府应当加强对优化营商环境工作的组织领导，保障所需工作经费，统筹推进、督促落实优化营商环境工作。
并列三项任务
-/
def check_d487ee24f5d7_4 : Rule := ⟨"市、县（区）人民政府", "加强对优化营商环境工作的组织领导", "保障所需工作经费", ["统筹推进、督促落实优化营商环境工作"]⟩
theorem rule_d487ee24f5d7_4 (x : Record) :
    review check_d487ee24f5d7_4 x = .missing ↔ gap check_d487ee24f5d7_4 x :=
  missing_iff check_d487ee24f5d7_4 x
example : tests check_d487ee24f5d7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第十二条（节选）　市、县（区）人民政府应当建立健全金融综合服务机制，推动金融产品供需对接、信用信息共享、授信流程优化。
并列两项任务
-/
def check_d487ee24f5d7_12 : Rule := ⟨"市、县（区）人民政府", "建立健全金融综合服务机制", "推动金融产品供需对接、信用信息共享、授信流程优化", []⟩
theorem rule_d487ee24f5d7_12 (x : Record) :
    review check_d487ee24f5d7_12 x = .missing ↔ gap check_d487ee24f5d7_12 x :=
  missing_iff check_d487ee24f5d7_12 x
example : tests check_d487ee24f5d7_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第十四条（节选）　市人民政府应当组织编制重点领域统一招标文本，建立健全智慧化、规范化招投标体系，实行远程异地评标和评定分离。
并列三项任务
-/
def check_d487ee24f5d7_14 : Rule := ⟨"市人民政府", "组织编制重点领域统一招标文本", "建立健全智慧化、规范化招投标体系", ["实行远程异地评标和评定分离"]⟩
theorem rule_d487ee24f5d7_14 (x : Record) :
    review check_d487ee24f5d7_14 x = .missing ↔ gap check_d487ee24f5d7_14 x :=
  missing_iff check_d487ee24f5d7_14 x
example : tests check_d487ee24f5d7_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第十九条（节选）　市、县（区）人民政府及其有关部门应当完善政务服务数据采集与共享机制，推进政务服务平台互联互通，促进政务服务跨层级、跨地域、跨系统、跨部门、跨业务政务数据共享和业务协同。
并列三项任务
-/
def check_d487ee24f5d7_19 : Rule := ⟨"市、县（区）人民政府及其有关部门", "完善政务服务数据采集与共享机制", "推进政务服务平台互联互通", ["促进政务服务跨层级、跨地域、跨系统、跨部门、跨业务政务数据共享和业务协同"]⟩
theorem rule_d487ee24f5d7_19 (x : Record) :
    review check_d487ee24f5d7_19 x = .missing ↔ gap check_d487ee24f5d7_19 x :=
  missing_iff check_d487ee24f5d7_19 x
example : tests check_d487ee24f5d7_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第二十七条（节选）　市、县（区）人民政府及其有关部门应当建立健全知识产权公共服务体系，支持建设知识产权公共服务平台，提供高价值专利培育、商标品牌建设指导、维权援助等公共服务。
并列三项任务
-/
def check_d487ee24f5d7_27 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立健全知识产权公共服务体系", "支持建设知识产权公共服务平台", ["提供高价值专利培育、商标品牌建设指导、维权援助等公共服务"]⟩
theorem rule_d487ee24f5d7_27 (x : Record) :
    review check_d487ee24f5d7_27 x = .missing ↔ gap check_d487ee24f5d7_27 x :=
  missing_iff check_d487ee24f5d7_27 x
example : tests check_d487ee24f5d7_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第二十九条（节选）　产业园区管理机构应当设立一站式服务受理点，提供企业开办、项目建设、人才服务等政务咨询和代办服务。
并列两项任务
-/
def check_d487ee24f5d7_29 : Rule := ⟨"产业园区管理机构", "设立一站式服务受理点", "提供企业开办、项目建设、人才服务等政务咨询和代办服务", []⟩
theorem rule_d487ee24f5d7_29 (x : Record) :
    review check_d487ee24f5d7_29 x = .missing ↔ gap check_d487ee24f5d7_29 x :=
  missing_iff check_d487ee24f5d7_29 x
example : tests check_d487ee24f5d7_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第七条（节选）　市、县（区）人民政府应当建立政府部门、行业、企业、媒体、公众等参与的全域旅游营销机制，宣传旅游产品、推介旅游品牌、增强全域旅游综合吸引力。
并列两项任务
-/
def check_f15b0f499e32_7 : Rule := ⟨"市、县（区）人民政府", "建立政府部门、行业、企业、媒体、公众等参与的全域旅游营销机制", "宣传旅游产品、推介旅游品牌、增强全域旅游综合吸引力", []⟩
theorem rule_f15b0f499e32_7 (x : Record) :
    review check_f15b0f499e32_7 x = .missing ↔ gap check_f15b0f499e32_7 x :=
  missing_iff check_f15b0f499e32_7 x
example : tests check_f15b0f499e32_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第十条（节选）　市、县（区）人民政府应当组织有关部门，编制全域旅游发展规划。
并列两项任务
-/
def check_f15b0f499e32_10 : Rule := ⟨"市、县（区）人民政府", "组织有关部门", "编制全域旅游发展规划", []⟩
theorem rule_f15b0f499e32_10 (x : Record) :
    review check_f15b0f499e32_10 x = .missing ↔ gap check_f15b0f499e32_10 x :=
  missing_iff check_f15b0f499e32_10 x
example : tests check_f15b0f499e32_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第十四条（节选）　市、县（区）人民政府应当统筹推进旅游景区（点）提质升级，推动创建旅游景区、旅游度假区、旅游休闲街区等旅游品牌。
并列两项任务
-/
def check_f15b0f499e32_14 : Rule := ⟨"市、县（区）人民政府", "统筹推进旅游景区（点）提质升级", "推动创建旅游景区、旅游度假区、旅游休闲街区等旅游品牌", []⟩
theorem rule_f15b0f499e32_14 (x : Record) :
    review check_f15b0f499e32_14 x = .missing ↔ gap check_f15b0f499e32_14 x :=
  missing_iff check_f15b0f499e32_14 x
example : tests check_f15b0f499e32_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第三十八条（节选）　市、县（区）人民政府应当加强高原供氧设施的规划布局，鼓励和支持机场、火车站、客运站、景区（点）、饭店（宾馆）等游客密集场所建设高原供氧设施，提供供氧服务。
并列三项任务
-/
def check_f15b0f499e32_38 : Rule := ⟨"市、县（区）人民政府", "加强高原供氧设施的规划布局", "鼓励和支持机场、火车站、客运站、景区（点）、饭店（宾馆）等游客密集场所建设高原供氧设施", ["提供供氧服务"]⟩
theorem rule_f15b0f499e32_38 (x : Record) :
    review check_f15b0f499e32_38 x = .missing ↔ gap check_f15b0f499e32_38 x :=
  missing_iff check_f15b0f499e32_38 x
example : tests check_f15b0f499e32_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第四十一条（节选）　市、县（区）人民政府应当组织开展旅游沿线风貌治理，实施道路沿线、水域岸线、山体周边及村庄的净化、绿化、美化工程。
并列两项任务
-/
def check_f15b0f499e32_41 : Rule := ⟨"市、县（区）人民政府", "组织开展旅游沿线风貌治理", "实施道路沿线、水域岸线、山体周边及村庄的净化、绿化、美化工程", []⟩
theorem rule_f15b0f499e32_41 (x : Record) :
    review check_f15b0f499e32_41 x = .missing ↔ gap check_f15b0f499e32_41 x :=
  missing_iff check_f15b0f499e32_41 x
example : tests check_f15b0f499e32_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第七条（节选）　村（居）民委员会、业主委员会和物业服务企业应当协助管理部门开展宣传工作，引导、督促养犬人遵守文明养犬行为规范。
并列两项任务
-/
def check_d62ee5de5ed7_7 : Rule := ⟨"村（居）民委员会、业主委员会和物业服务企业", "协助管理部门开展宣传工作", "引导、督促养犬人遵守文明养犬行为规范", []⟩
theorem rule_d62ee5de5ed7_7 (x : Record) :
    review check_d62ee5de5ed7_7 x = .missing ↔ gap check_d62ee5de5ed7_7 x :=
  missing_iff check_d62ee5de5ed7_7 x
example : tests check_d62ee5de5ed7_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，健全立法工作机制，统筹各方力量有序参与立法活动，发挥在地方立法工作中的主导作用。
并列四项任务
-/
def check_44fe35306cd6_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调", "健全立法工作机制", ["统筹各方力量有序参与立法活动", "发挥在地方立法工作中的主导作用"]⟩
theorem rule_44fe35306cd6_5 (x : Record) :
    review check_44fe35306cd6_5 x = .missing ↔ gap check_44fe35306cd6_5 x :=
  missing_iff check_44fe35306cd6_5 x
example : tests check_44fe35306cd6_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当推进城市供水节水事业科技进步，提高城市供水节水智能化、信息化水平。
并列两项任务
-/
def check_5dca7e863091_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", "推进城市供水节水事业科技进步", "提高城市供水节水智能化、信息化水平", []⟩
theorem rule_5dca7e863091_6 (x : Record) :
    review check_5dca7e863091_6 x = .missing ↔ gap check_5dca7e863091_6 x :=
  missing_iff check_5dca7e863091_6 x
example : tests check_5dca7e863091_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第七条（节选）　市、县（区）人民政府应当开展节约用水宣传教育，提高全民节约用水的意识。
并列两项任务
-/
def check_5dca7e863091_7 : Rule := ⟨"市、县（区）人民政府", "开展节约用水宣传教育", "提高全民节约用水的意识", []⟩
theorem rule_5dca7e863091_7 (x : Record) :
    review check_5dca7e863091_7 x = .missing ↔ gap check_5dca7e863091_7 x :=
  missing_iff check_5dca7e863091_7 x
example : tests check_5dca7e863091_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第七条（节选）　市人民政府应当统筹组织建设城市运行管理服务平台，实行分级管理，健全监测预警和指挥调度体系，完善信息采集、数据分析、监测预警、指挥调度、督查督办、运行监管、公共服务等功能。
并列四项任务
-/
def check_4cba56d63f79_7 : Rule := ⟨"市人民政府", "统筹组织建设城市运行管理服务平台", "实行分级管理", ["健全监测预警和指挥调度体系", "完善信息采集、数据分析、监测预警、指挥调度、督查督办、运行监管、公共服务等功能"]⟩
theorem rule_4cba56d63f79_7 (x : Record) :
    review check_4cba56d63f79_7 x = .missing ↔ gap check_4cba56d63f79_7 x :=
  missing_iff check_4cba56d63f79_7 x
example : tests check_4cba56d63f79_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第十条（节选）　市、县（区）人民政府应当建立城市体检评估制度，完善城市体检评估指标体系，定期组织开展城市体检评估工作。
并列三项任务
-/
def check_4cba56d63f79_10 : Rule := ⟨"市、县（区）人民政府", "建立城市体检评估制度", "完善城市体检评估指标体系", ["定期组织开展城市体检评估工作"]⟩
theorem rule_4cba56d63f79_10 (x : Record) :
    review check_4cba56d63f79_10 x = .missing ↔ gap check_4cba56d63f79_10 x :=
  missing_iff check_4cba56d63f79_10 x
example : tests check_4cba56d63f79_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第二十一条（节选）　市、县（区）人民政府应当健全城市公园和绿道网络体系，建设口袋公园，推进绿地开放共享。
并列三项任务
-/
def check_4cba56d63f79_21 : Rule := ⟨"市、县（区）人民政府", "健全城市公园和绿道网络体系", "建设口袋公园", ["推进绿地开放共享"]⟩
theorem rule_4cba56d63f79_21 (x : Record) :
    review check_4cba56d63f79_21 x = .missing ↔ gap check_4cba56d63f79_21 x :=
  missing_iff check_4cba56d63f79_21 x
example : tests check_4cba56d63f79_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第二十三条（节选）　市、县（区）人民政府及其城市管理主管部门应当落实建筑垃圾分类管理、全过程管理制度，加强建筑垃圾处置等设施、场所建设。
并列两项任务
-/
def check_4cba56d63f79_23 : Rule := ⟨"市、县（区）人民政府及其城市管理主管部门", "落实建筑垃圾分类管理、全过程管理制度", "加强建筑垃圾处置等设施、场所建设", []⟩
theorem rule_4cba56d63f79_23 (x : Record) :
    review check_4cba56d63f79_23 x = .missing ↔ gap check_4cba56d63f79_23 x :=
  missing_iff check_4cba56d63f79_23 x
example : tests check_4cba56d63f79_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第六条（节选）　市、县（区）人民政府应当采取有效措施，鼓励塑料购物袋替代产品的开发、推广和使用。
并列两项任务
-/
def check_2d1ca9f2a705_6 : Rule := ⟨"市、县（区）人民政府", "采取有效措施", "鼓励塑料购物袋替代产品的开发、推广和使用", []⟩
theorem rule_2d1ca9f2a705_6 (x : Record) :
    review check_2d1ca9f2a705_6 x = .missing ↔ gap check_2d1ca9f2a705_6 x :=
  missing_iff check_2d1ca9f2a705_6 x
example : tests check_2d1ca9f2a705_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第十三条（节选）　市、县（区）人民政府应当统筹城乡建设布局规划和公共服务资源配置，加强流动人口服务管理，引导各民族群众互嵌式居住生活，构建各民族全方位嵌入的社会结构和社区环境，促进各民族群众共居共学、共建共享、共事共乐。
并列五项任务
-/
def check_aab9b8466081_13 : Rule := ⟨"市、县（区）人民政府", "统筹城乡建设布局规划和公共服务资源配置", "加强流动人口服务管理", ["引导各民族群众互嵌式居住生活", "构建各民族全方位嵌入的社会结构和社区环境", "促进各民族群众共居共学、共建共享、共事共乐"]⟩
theorem rule_aab9b8466081_13 (x : Record) :
    review check_aab9b8466081_13 x = .missing ↔ gap check_aab9b8466081_13 x :=
  missing_iff check_aab9b8466081_13 x
example : tests check_aab9b8466081_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第十六条（节选）　市、县（区）人民政府应当制定和完善政策，保障民族平等、促进民族团结、维护社会稳定。
并列两项任务
-/
def check_aab9b8466081_16 : Rule := ⟨"市、县（区）人民政府", "制定和完善政策", "保障民族平等、促进民族团结、维护社会稳定", []⟩
theorem rule_aab9b8466081_16 (x : Record) :
    review check_aab9b8466081_16 x = .missing ↔ gap check_aab9b8466081_16 x :=
  missing_iff check_aab9b8466081_16 x
example : tests check_aab9b8466081_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第四条（节选）　市、县（区）人民政府应当建立海绵城市建设综合协调机制，协调解决海绵城市建设中的重大问题；
并列两项任务
-/
def check_f4b7430b8971_4 : Rule := ⟨"市、县（区）人民政府", "建立海绵城市建设综合协调机制", "协调解决海绵城市建设中的重大问题", []⟩
theorem rule_f4b7430b8971_4 (x : Record) :
    review check_f4b7430b8971_4 x = .missing ↔ gap check_f4b7430b8971_4 x :=
  missing_iff check_f4b7430b8971_4 x
example : tests check_f4b7430b8971_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当加强海绵城市建设宣传，推广海绵城市建设创新举措和经验。
并列两项任务
-/
def check_f4b7430b8971_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强海绵城市建设宣传", "推广海绵城市建设创新举措和经验", []⟩
theorem rule_f4b7430b8971_6 (x : Record) :
    review check_f4b7430b8971_6 x = .missing ↔ gap check_f4b7430b8971_6 x :=
  missing_iff check_f4b7430b8971_6 x
example : tests check_f4b7430b8971_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第二十七条（节选）　市、县（区）人民政府及有关部门应当鼓励、支持海绵城市科学技术研究和成果应用，加强人才队伍建设。
并列两项任务
-/
def check_f4b7430b8971_27 : Rule := ⟨"市、县（区）人民政府及有关部门", "鼓励、支持海绵城市科学技术研究和成果应用", "加强人才队伍建设", []⟩
theorem rule_f4b7430b8971_27 (x : Record) :
    review check_f4b7430b8971_27 x = .missing ↔ gap check_f4b7430b8971_27 x :=
  missing_iff check_f4b7430b8971_27 x
example : tests check_f4b7430b8971_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立海绵城市建设考核制度，定期开展评估和考核。
并列两项任务
-/
def check_f4b7430b8971_31 : Rule := ⟨"市、县（区）人民政府", "建立海绵城市建设考核制度", "定期开展评估和考核", []⟩
theorem rule_f4b7430b8971_31 (x : Record) :
    review check_f4b7430b8971_31 x = .missing ↔ gap check_f4b7430b8971_31 x :=
  missing_iff check_f4b7430b8971_31 x
example : tests check_f4b7430b8971_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第二十二条（节选）　市、县（区）人民政府应当加强心理健康科普宣传，普及精神卫生和心理健康知识，建立健全心理健康服务机制，引导公众正确维护自身心理健康，提高公众对精神障碍的识别和防治能力。
并列五项任务
-/
def check_89b5bd1e1f8d_22 : Rule := ⟨"市、县（区）人民政府", "加强心理健康科普宣传", "普及精神卫生和心理健康知识", ["建立健全心理健康服务机制", "引导公众正确维护自身心理健康", "提高公众对精神障碍的识别和防治能力"]⟩
theorem rule_89b5bd1e1f8d_22 (x : Record) :
    review check_89b5bd1e1f8d_22 x = .missing ↔ gap check_89b5bd1e1f8d_22 x :=
  missing_iff check_89b5bd1e1f8d_22 x
example : tests check_89b5bd1e1f8d_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第二十三条（节选）　市、县（区）人民政府应当开展烟草危害健康和公共场所控烟宣传教育，加强对戒烟服务的宣传和推广。
并列两项任务
-/
def check_89b5bd1e1f8d_23 : Rule := ⟨"市、县（区）人民政府", "开展烟草危害健康和公共场所控烟宣传教育", "加强对戒烟服务的宣传和推广", []⟩
theorem rule_89b5bd1e1f8d_23 (x : Record) :
    review check_89b5bd1e1f8d_23 x = .missing ↔ gap check_89b5bd1e1f8d_23 x :=
  missing_iff check_89b5bd1e1f8d_23 x
example : tests check_89b5bd1e1f8d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第二十条（节选）　市、县（区）人民政府应当开展大规模国土绿化行动，加快植树造林，实施生态修复，促进乡村振兴，建设生态宜居美丽乡村。
并列五项任务
-/
def check_e4e2300e5ea0_20 : Rule := ⟨"市、县（区）人民政府", "开展大规模国土绿化行动", "加快植树造林", ["实施生态修复", "促进乡村振兴", "建设生态宜居美丽乡村"]⟩
theorem rule_e4e2300e5ea0_20 (x : Record) :
    review check_e4e2300e5ea0_20 x = .missing ↔ gap check_e4e2300e5ea0_20 x :=
  missing_iff check_e4e2300e5ea0_20 x
example : tests check_e4e2300e5ea0_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第七条（节选）　市、县（区）人民政府应当加强网格化服务管理宣传，推广先进典型和经验做法。
并列两项任务
-/
def check_03d3aea62d63_7 : Rule := ⟨"市、县（区）人民政府", "加强网格化服务管理宣传", "推广先进典型和经验做法", []⟩
theorem rule_03d3aea62d63_7 (x : Record) :
    review check_03d3aea62d63_7 x = .missing ↔ gap check_03d3aea62d63_7 x :=
  missing_iff check_03d3aea62d63_7 x
example : tests check_03d3aea62d63_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

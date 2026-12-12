import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第四十四条（节选）　有关国家机关在代表建议、批评和意见全部办结后，应当及时向市人民代表大会常务委员会综合报告办理情况，并向下次代表大会报告。
条件下的两项义务
-/
def check_fc288d91b5cd_44 : Branch := ⟨.dd, "有关国家机关在代表建议、批评和意见全部办结后", "", "及时向市人民代表大会常务委员会综合报告办理情况", "向下次代表大会报告"⟩
theorem rule_fc288d91b5cd_44 (e) :
    evaluate check_fc288d91b5cd_44 e = .opposed ↔ Violated check_fc288d91b5cd_44 e :=
  conflict_iff _ _
example : tests check_fc288d91b5cd_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第十一条（节选）　供水、供电、供气等公用企事业单位不得以指定交易、拖延服务等方式强迫市场主体接受不合理条件，不得以任何名义收取不合理费用。
两项禁止
-/
def check_d487ee24f5d7_11 : Branch := ⟨.bb, "", "供水、供电、供气等公用企事业单位", "以指定交易、拖延服务等方式强迫市场主体接受不合理条件", "以任何名义收取不合理费用"⟩
theorem rule_d487ee24f5d7_11 (e) :
    evaluate check_d487ee24f5d7_11 e = .opposed ↔ Violated check_d487ee24f5d7_11 e :=
  conflict_iff _ _
example : tests check_d487ee24f5d7_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第四十六条（节选）　公安、交通运输、文化和旅游、市场监管等部门在接到旅游投诉举报后，应当按照各自职责，依法及时处理。
分句条件义务
-/
def check_f15b0f499e32_46 : Branch := ⟨.d, "公安、交通运输、文化和旅游、市场监管等部门在接到旅游投诉举报后", "", "按照各自职责，依法及时处理", ""⟩
theorem rule_f15b0f499e32_46 (e) :
    evaluate check_f15b0f499e32_46 e = .opposed ↔ Violated check_f15b0f499e32_46 e :=
  conflict_iff _ _
example : tests check_f15b0f499e32_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第二十条（节选）　公安机关在收到养犬申请后，应当对符合条件的予以登记并发放养犬登记证和犬只标识；
分句条件义务
-/
def check_d62ee5de5ed7_20 : Branch := ⟨.d, "公安机关在收到养犬申请后", "", "对符合条件的予以登记并发放养犬登记证和犬只标识", ""⟩
theorem rule_d62ee5de5ed7_20 (e) :
    evaluate check_d62ee5de5ed7_20 e = .opposed ↔ Violated check_d62ee5de5ed7_20 e :=
  conflict_iff _ _
example : tests check_d62ee5de5ed7_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第二十三条（节选）　携带犬只进入本市行政区域的，应当持有犬只免疫证明；
分句条件义务
-/
def check_d62ee5de5ed7_23 : Branch := ⟨.d, "携带犬只进入本市行政区域的", "", "持有犬只免疫证明", ""⟩
theorem rule_d62ee5de5ed7_23 (e) :
    evaluate check_d62ee5de5ed7_23 e = .opposed ↔ Violated check_d62ee5de5ed7_23 e :=
  conflict_iff _ _
example : tests check_d62ee5de5ed7_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第二十八条（节选）　养犬人发现饲养的犬只患有或者疑似患有狂犬病的，应当立即采取隔离控制措施，并及时报告公安机关和农业农村部门。
条件下的两项义务
-/
def check_d62ee5de5ed7_28 : Branch := ⟨.dd, "养犬人发现饲养的犬只患有或者疑似患有狂犬病的", "", "立即采取隔离控制措施", "及时报告公安机关和农业农村部门"⟩
theorem rule_d62ee5de5ed7_28 (e) :
    evaluate check_d62ee5de5ed7_28 e = .opposed ↔ Violated check_d62ee5de5ed7_28 e :=
  conflict_iff _ _
example : tests check_d62ee5de5ed7_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第二十八条（节选）　占用土地的，应当及时退回；
分句条件义务
-/
def check_e7117aa80d4e_28 : Branch := ⟨.d, "占用土地的", "", "及时退回", ""⟩
theorem rule_e7117aa80d4e_28 (e) :
    evaluate check_e7117aa80d4e_28 e = .opposed ↔ Violated check_e7117aa80d4e_28 e :=
  conflict_iff _ _
example : tests check_e7117aa80d4e_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第六十五条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_e7117aa80d4e_65 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_e7117aa80d4e_65 (e) :
    evaluate check_e7117aa80d4e_65 e = .opposed ↔ Violated check_e7117aa80d4e_65 e :=
  conflict_iff _ _
example : tests check_e7117aa80d4e_65 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第十四条（节选）　城市供水工程竣工后，应当按照国家规定组织验收；
分句条件义务
-/
def check_5dca7e863091_14 : Branch := ⟨.d, "城市供水工程竣工后", "", "按照国家规定组织验收", ""⟩
theorem rule_5dca7e863091_14 (e) :
    evaluate check_5dca7e863091_14 e = .opposed ↔ Violated check_5dca7e863091_14 e :=
  conflict_iff _ _
example : tests check_5dca7e863091_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第十八条（节选）　确需连接的，应当经城市公共供水单位同意，并在管道连接处采取必要的防护措施。
条件下的两项义务
-/
def check_5dca7e863091_18 : Branch := ⟨.dd, "确需连接的", "", "经城市公共供水单位同意", "在管道连接处采取必要的防护措施"⟩
theorem rule_5dca7e863091_18 (e) :
    evaluate check_5dca7e863091_18 e = .opposed ↔ Violated check_5dca7e863091_18 e :=
  conflict_iff _ _
example : tests check_5dca7e863091_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第九条（节选）　确需修改的，应当按照原程序报批。
分句条件义务
-/
def check_4cba56d63f79_9 : Branch := ⟨.d, "确需修改的", "", "按照原程序报批", ""⟩
theorem rule_4cba56d63f79_9 (e) :
    evaluate check_4cba56d63f79_9 e = .opposed ↔ Violated check_4cba56d63f79_9 e :=
  conflict_iff _ _
example : tests check_4cba56d63f79_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第十二条（节选）　按照设计施工规范不能入地或者现场不具备入地条件的，应当规范设置。
分句条件义务
-/
def check_4cba56d63f79_12 : Branch := ⟨.d, "按照设计施工规范不能入地或者现场不具备入地条件的", "", "规范设置", ""⟩
theorem rule_4cba56d63f79_12 (e) :
    evaluate check_4cba56d63f79_12 e = .opposed ↔ Violated check_4cba56d63f79_12 e :=
  conflict_iff _ _
example : tests check_4cba56d63f79_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第十五条（节选）　出现破损、脱落、污秽等影响市容的，所有人、管理人应当及时整修、清洗、更换。
分句条件义务
-/
def check_4cba56d63f79_15 : Branch := ⟨.d, "出现破损、脱落、污秽等影响市容的", "所有人、管理人", "及时整修、清洗、更换", ""⟩
theorem rule_4cba56d63f79_15 (e) :
    evaluate check_4cba56d63f79_15 e = .opposed ↔ Violated check_4cba56d63f79_15 e :=
  conflict_iff _ _
example : tests check_4cba56d63f79_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第二十条（节选）　出现破旧、污损的，建设或者管理单位应当及时粉刷、修饰。
分句条件义务
-/
def check_bd5b83cfad63_20 : Branch := ⟨.d, "出现破旧、污损的", "建设或者管理单位", "及时粉刷、修饰", ""⟩
theorem rule_bd5b83cfad63_20 (e) :
    evaluate check_bd5b83cfad63_20 e = .opposed ↔ Violated check_bd5b83cfad63_20 e :=
  conflict_iff _ _
example : tests check_bd5b83cfad63_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第二十一条（节选）　城市道路以及附属设施出现破旧、污损的，应当及时清洗、修复、更换；
分句条件义务
-/
def check_bd5b83cfad63_21 : Branch := ⟨.d, "城市道路以及附属设施出现破旧、污损的", "", "及时清洗、修复、更换", ""⟩
theorem rule_bd5b83cfad63_21 (e) :
    evaluate check_bd5b83cfad63_21 e = .opposed ↔ Violated check_bd5b83cfad63_21 e :=
  conflict_iff _ _
example : tests check_bd5b83cfad63_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第三十八条（节选）　收购废旧物品的经营者应当保持收购场所整洁，不得乱堆乱放、焚烧废旧物品。
义务与禁止
-/
def check_bd5b83cfad63_38 : Branch := ⟨.db, "", "收购废旧物品的经营者", "保持收购场所整洁", "乱堆乱放、焚烧废旧物品"⟩
theorem rule_bd5b83cfad63_38 (e) :
    evaluate check_bd5b83cfad63_38 e = .opposed ↔ Violated check_bd5b83cfad63_38 e :=
  conflict_iff _ _
example : tests check_bd5b83cfad63_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第十七条（节选）　建筑垃圾运输过程中造成道路污染的，运输责任人应当自行及时清理；
分句条件义务
-/
def check_d62f32ccbf35_17 : Branch := ⟨.d, "建筑垃圾运输过程中造成道路污染的", "运输责任人", "自行及时清理", ""⟩
theorem rule_d62f32ccbf35_17 (e) :
    evaluate check_d62f32ccbf35_17 e = .opposed ↔ Violated check_d62f32ccbf35_17 e :=
  conflict_iff _ _
example : tests check_d62f32ccbf35_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第十八条（节选）　工程竣工验收时，必须有水行政主管部门参加。
分句条件义务
-/
def check_f6f1d07f3e52_18 : Branch := ⟨.d, "工程竣工验收时", "", "有水行政主管部门参加", ""⟩
theorem rule_f6f1d07f3e52_18 (e) :
    evaluate check_f6f1d07f3e52_18 e = .opposed ↔ Violated check_f6f1d07f3e52_18 e :=
  conflict_iff _ _
example : tests check_f6f1d07f3e52_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第四条（节选）　市、县（区）人民政府在制定城市、工业发展规划和计划时，应当以水资源评价为重要依据，并征求同级水主管部门的意见。
条件下的两项义务
-/
def check_d3f1b09438f5_4 : Branch := ⟨.dd, "市、县（区）人民政府在制定城市、工业发展规划和计划时", "", "以水资源评价为重要依据", "征求同级水主管部门的意见"⟩
theorem rule_d3f1b09438f5_4 (e) :
    evaluate check_d3f1b09438f5_4 e = .opposed ↔ Violated check_d3f1b09438f5_4 e :=
  conflict_iff _ _
example : tests check_d3f1b09438f5_4 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第十四条（节选）　自然资源主管部门供应城市建设用地时，应当依据国土空间详细规划将雨水年径流总量控制率等海绵城市建设的控制性指标纳入规划条件，并作为审批建设项目设计方案的依据。
条件下的两项义务
-/
def check_f4b7430b8971_14 : Branch := ⟨.dd, "自然资源主管部门供应城市建设用地时", "", "依据国土空间详细规划将雨水年径流总量控制率等海绵城市建设的控制性指标纳入规划条件", "作为审批建设项目设计方案的依据"⟩
theorem rule_f4b7430b8971_14 (e) :
    evaluate check_f4b7430b8971_14 e = .opposed ↔ Violated check_f4b7430b8971_14 e :=
  conflict_iff _ _
example : tests check_f4b7430b8971_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第二十一条（节选）　建设项目竣工验收合格后，建设单位应当按照有关规定将海绵城市设施竣工资料纳入工程档案，并将海绵城市设施以及相关资料移交海绵城市设施运行维护责任人。
条件下的两项义务
-/
def check_f4b7430b8971_21 : Branch := ⟨.dd, "建设项目竣工验收合格后", "建设单位", "按照有关规定将海绵城市设施竣工资料纳入工程档案", "将海绵城市设施以及相关资料移交海绵城市设施运行维护责任人"⟩
theorem rule_f4b7430b8971_21 (e) :
    evaluate check_f4b7430b8971_21 e = .opposed ↔ Violated check_f4b7430b8971_21 e :=
  conflict_iff _ _
example : tests check_f4b7430b8971_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第二十五条（节选）　确需挖掘、拆除、改动、占用海绵城市设施的，应当经相关主管部门批准；
分句条件义务
-/
def check_f4b7430b8971_25 : Branch := ⟨.d, "确需挖掘、拆除、改动、占用海绵城市设施的", "", "经相关主管部门批准", ""⟩
theorem rule_f4b7430b8971_25 (e) :
    evaluate check_f4b7430b8971_25 e = .opposed ↔ Violated check_f4b7430b8971_25 e :=
  conflict_iff _ _
example : tests check_f4b7430b8971_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第五十九条（节选）　业主因维修物业或者公共利益需要确需临时占用、挖掘的，应当征得业主委员会和物业服务人的同意；
分句条件义务
-/
def check_6ce3c5d2fad8_59 : Branch := ⟨.d, "业主因维修物业或者公共利益需要确需临时占用、挖掘的", "", "征得业主委员会和物业服务人的同意", ""⟩
theorem rule_6ce3c5d2fad8_59 (e) :
    evaluate check_6ce3c5d2fad8_59 e = .opposed ↔ Violated check_6ce3c5d2fad8_59 e :=
  conflict_iff _ _
example : tests check_6ce3c5d2fad8_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第六十条（节选）　业主装饰装修房屋的，应当事先告知物业服务人，并与物业服务人签订装饰装修管理服务规约。
条件下的两项义务
-/
def check_6ce3c5d2fad8_60 : Branch := ⟨.dd, "业主装饰装修房屋的", "", "事先告知物业服务人", "与物业服务人签订装饰装修管理服务规约"⟩
theorem rule_6ce3c5d2fad8_60 (e) :
    evaluate check_6ce3c5d2fad8_60 e = .opposed ↔ Violated check_6ce3c5d2fad8_60 e :=
  conflict_iff _ _
example : tests check_6ce3c5d2fad8_60 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第十条（节选）　城市绿化规划在编制过程中，应当采取多种形式征求社会公众和专家的意见；
分句条件义务
-/
def check_e4e2300e5ea0_10 : Branch := ⟨.d, "城市绿化规划在编制过程中", "", "采取多种形式征求社会公众和专家的意见", ""⟩
theorem rule_e4e2300e5ea0_10 (e) :
    evaluate check_e4e2300e5ea0_10 e = .opposed ↔ Violated check_e4e2300e5ea0_10 e :=
  conflict_iff _ _
example : tests check_e4e2300e5ea0_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第十五条（节选）　绿化工程竣工验收合格后，建设单位应当制作绿地平面图标牌，并在显著位置进行永久公示。
条件下的两项义务
-/
def check_e4e2300e5ea0_15 : Branch := ⟨.dd, "绿化工程竣工验收合格后", "建设单位", "制作绿地平面图标牌", "在显著位置进行永久公示"⟩
theorem rule_e4e2300e5ea0_15 (e) :
    evaluate check_e4e2300e5ea0_15 e = .opposed ↔ Violated check_e4e2300e5ea0_15 e :=
  conflict_iff _ _
example : tests check_e4e2300e5ea0_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第十二条（节选）　有关单位应当依托已划分的网格开展工作，不得另行划分网格。
义务与禁止
-/
def check_03d3aea62d63_12 : Branch := ⟨.db, "", "有关单位", "依托已划分的网格开展工作", "另行划分网格"⟩
theorem rule_03d3aea62d63_12 (e) :
    evaluate check_03d3aea62d63_12 e = .opposed ↔ Violated check_03d3aea62d63_12 e :=
  conflict_iff _ _
example : tests check_03d3aea62d63_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第十八条（节选）　任何单位和个人应当对网格化服务管理工作给予协助与配合，不得阻碍网格员正常履职。
义务与禁止
-/
def check_03d3aea62d63_18 : Branch := ⟨.db, "", "任何单位和个人", "对网格化服务管理工作给予协助与配合", "阻碍网格员正常履职"⟩
theorem rule_03d3aea62d63_18 (e) :
    evaluate check_03d3aea62d63_18 e = .opposed ↔ Violated check_03d3aea62d63_18 e :=
  conflict_iff _ _
example : tests check_03d3aea62d63_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第十五条（节选）　老城区保护范围内的古建大院及传统建（构）筑物被确定为文物的，拉萨市人民政府应当按照《中华人民共和国文物保护法》的规定进行管理，并设立保护标志。
条件下的两项义务
-/
def check_f03be32c6508_15 : Branch := ⟨.dd, "老城区保护范围内的古建大院及传统建（构）筑物被确定为文物的", "拉萨市人民政府", "按照《中华人民共和国文物保护法》的规定进行管理", "设立保护标志"⟩
theorem rule_f03be32c6508_15 (e) :
    evaluate check_f03be32c6508_15 e = .opposed ↔ Violated check_f03be32c6508_15 e :=
  conflict_iff _ _
example : tests check_f03be32c6508_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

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

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第三十七条（节选）　制定高层次和急需紧缺人才评定标准时，应当将同行评价、市场评价和社会评价纳入人才评价要素，突出用人单位等市场主体的主导地位。
分句条件义务
-/
def check_5f37970b3d5d_37 : Branch := ⟨.d, "制定高层次和急需紧缺人才评定标准时", "", "将同行评价、市场评价和社会评价纳入人才评价要素，突出用人单位等市场主体的主导地位", ""⟩
theorem rule_5f37970b3d5d_37 (e) :
    evaluate check_5f37970b3d5d_37 e = .opposed ↔ Violated check_5f37970b3d5d_37 e :=
  conflict_iff _ _
example : tests check_5f37970b3d5d_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第十五条（节选）　确需开发的，应当征求园林行政主管部门的意见，并依法办理规划许可。
条件下的两项义务
-/
def check_ef5102b19337_15 : Branch := ⟨.dd, "确需开发的", "", "征求园林行政主管部门的意见", "依法办理规划许可"⟩
theorem rule_ef5102b19337_15 (e) :
    evaluate check_ef5102b19337_15 e = .opposed ↔ Violated check_ef5102b19337_15 e :=
  conflict_iff _ _
example : tests check_ef5102b19337_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第二十七条（节选）　拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，应当通过听证会、论证会等形式听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_8f14e4ea4198_27 : Branch := ⟨.dd, "拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的", "", "通过听证会、论证会等形式听取意见", "向制定机关作出书面说明"⟩
theorem rule_8f14e4ea4198_27 (e) :
    evaluate check_8f14e4ea4198_27 e = .opposed ↔ Violated check_8f14e4ea4198_27 e :=
  conflict_iff _ _
example : tests check_8f14e4ea4198_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第八十六条（节选）　需要对本市多部地方性法规进行集中修改、废止的，应当一并提出有关建议。
分句条件义务
-/
def check_8f14e4ea4198_86 : Branch := ⟨.d, "需要对本市多部地方性法规进行集中修改、废止的", "", "一并提出有关建议", ""⟩
theorem rule_8f14e4ea4198_86 (e) :
    evaluate check_8f14e4ea4198_86 e = .opposed ↔ Violated check_8f14e4ea4198_86 e :=
  conflict_iff _ _
example : tests check_8f14e4ea4198_86 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第二十一条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经自然资源主管部门会同同级文化旅游主管部门批准，并依照有关法律法规的规定办理相关手续。
条件下的两项义务
-/
def check_80df0ed8ef3c_21 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经自然资源主管部门会同同级文化旅游主管部门批准", "依照有关法律法规的规定办理相关手续"⟩
theorem rule_80df0ed8ef3c_21 (e) :
    evaluate check_80df0ed8ef3c_21 e = .opposed ↔ Violated check_80df0ed8ef3c_21 e :=
  conflict_iff _ _
example : tests check_80df0ed8ef3c_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第三十三条（节选）　新区开发、旧区改造以及新建住宅小区时，建设单位应当按照规划要求配套设置公共厕所、垃圾中转站和封闭式垃圾容器等环境卫生设施，所需经费纳入建设工程预算。
分句条件义务
-/
def check_da9342de2aa1_33 : Branch := ⟨.d, "新区开发、旧区改造以及新建住宅小区时", "建设单位", "按照规划要求配套设置公共厕所、垃圾中转站和封闭式垃圾容器等环境卫生设施，所需经费纳入建设工程预算", ""⟩
theorem rule_da9342de2aa1_33 (e) :
    evaluate check_da9342de2aa1_33 e = .opposed ↔ Violated check_da9342de2aa1_33 e :=
  conflict_iff _ _
example : tests check_da9342de2aa1_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第四十二条（节选）　因教学、科研以及其他特殊需要饲养的，应当实行圈养，不得影响环境卫生。
条件下的义务与禁止
-/
def check_da9342de2aa1_42 : Branch := ⟨.db, "因教学、科研以及其他特殊需要饲养的", "", "实行圈养", "影响环境卫生"⟩
theorem rule_da9342de2aa1_42 (e) :
    evaluate check_da9342de2aa1_42 e = .opposed ↔ Violated check_da9342de2aa1_42 e :=
  conflict_iff _ _
example : tests check_da9342de2aa1_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第十六条（节选）　已经建设的，应当按照湖光岩景区总体规划逐步迁出。
分句条件义务
-/
def check_d16a7ba4c34c_16 : Branch := ⟨.d, "已经建设的", "", "按照湖光岩景区总体规划逐步迁出", ""⟩
theorem rule_d16a7ba4c34c_16 (e) :
    evaluate check_d16a7ba4c34c_16 e = .opposed ↔ Violated check_d16a7ba4c34c_16 e :=
  conflict_iff _ _
example : tests check_d16a7ba4c34c_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第四十条（节选）　在物业管理区域内使用电动自行车、电动轻便摩托车、电动摩托车的，应当遵守法律法规规定和管理规约约定，不得在公共门厅、疏散走道、安全出口、楼梯间以及不符合消防安全条件的室内场所或者架空层停放或者充电。
条件下的义务与禁止
-/
def check_fe565ba2ea69_40 : Branch := ⟨.db, "在物业管理区域内使用电动自行车、电动轻便摩托车、电动摩托车的", "", "遵守法律法规规定和管理规约约定", "在公共门厅、疏散走道、安全出口、楼梯间以及不符合消防安全条件的室内场所或者架空层停放或者充电"⟩
theorem rule_fe565ba2ea69_40 (e) :
    evaluate check_fe565ba2ea69_40 e = .opposed ↔ Violated check_fe565ba2ea69_40 e :=
  conflict_iff _ _
example : tests check_fe565ba2ea69_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第九条（节选）　现有生活垃圾分类收集、转运和处理设施达不到标准要求的，市、县（市、区）人民政府应当及时制定治理计划，并责令有关单位限期整改。
条件下的两项义务
-/
def check_2c29fa8beeac_9 : Branch := ⟨.dd, "现有生活垃圾分类收集、转运和处理设施达不到标准要求的", "市、县（市、区）人民政府", "及时制定治理计划", "责令有关单位限期整改"⟩
theorem rule_2c29fa8beeac_9 (e) :
    evaluate check_2c29fa8beeac_9 e = .opposed ↔ Violated check_2c29fa8beeac_9 e :=
  conflict_iff _ _
example : tests check_2c29fa8beeac_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第二十六条（节选）　使用其他行政区域的生活垃圾处理设施的，应当根据生活垃圾处理数量，向垃圾处理设施单位支付生态补偿费。
分句条件义务
-/
def check_2c29fa8beeac_26 : Branch := ⟨.d, "使用其他行政区域的生活垃圾处理设施的", "", "根据生活垃圾处理数量，向垃圾处理设施单位支付生态补偿费", ""⟩
theorem rule_2c29fa8beeac_26 (e) :
    evaluate check_2c29fa8beeac_26 e = .opposed ↔ Violated check_2c29fa8beeac_26 e :=
  conflict_iff _ _
example : tests check_2c29fa8beeac_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第十六条（节选）　公安机关交通管理部门在办理电动自行车登记时，应当通过播放宣传片、发放宣传资料等方式，增强电动自行车驾驶人的交通安全意识。
分句条件义务
-/
def check_78d00f07eaef_16 : Branch := ⟨.d, "公安机关交通管理部门在办理电动自行车登记时", "", "通过播放宣传片、发放宣传资料等方式，增强电动自行车驾驶人的交通安全意识", ""⟩
theorem rule_78d00f07eaef_16 (e) :
    evaluate check_78d00f07eaef_16 e = .opposed ↔ Violated check_78d00f07eaef_16 e :=
  conflict_iff _ _
example : tests check_78d00f07eaef_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第二十九条（节选）　居民委员会、村民委员会在依法履行消防安全管理职责时，应当将电动自行车的消防安全管理工作作为重要内容，加强对电动自行车停放、充电的防火安全检查。
分句条件义务
-/
def check_78d00f07eaef_29 : Branch := ⟨.d, "居民委员会、村民委员会在依法履行消防安全管理职责时", "", "将电动自行车的消防安全管理工作作为重要内容，加强对电动自行车停放、充电的防火安全检查", ""⟩
theorem rule_78d00f07eaef_29 (e) :
    evaluate check_78d00f07eaef_29 e = .opposed ↔ Violated check_78d00f07eaef_29 e :=
  conflict_iff _ _
example : tests check_78d00f07eaef_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第三十二条（节选）　电动自行车所有人应当将电动自行车的废铅蓄电池送交销售者或者其他有危险废物经营资质的单位，不得随意丢弃。
义务与禁止
-/
def check_78d00f07eaef_32 : Branch := ⟨.db, "", "电动自行车所有人", "将电动自行车的废铅蓄电池送交销售者或者其他有危险废物经营资质的单位", "随意丢弃"⟩
theorem rule_78d00f07eaef_32 (e) :
    evaluate check_78d00f07eaef_32 e = .opposed ↔ Violated check_78d00f07eaef_32 e :=
  conflict_iff _ _
example : tests check_78d00f07eaef_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第九条（节选）　确需修改、调整的，应当按照规划编制程序进行，并报原审批机关批准。
条件下的两项义务
-/
def check_40ff8699c5b7_9 : Branch := ⟨.dd, "确需修改、调整的", "", "按照规划编制程序进行", "报原审批机关批准"⟩
theorem rule_40ff8699c5b7_9 (e) :
    evaluate check_40ff8699c5b7_9 e = .opposed ↔ Violated check_40ff8699c5b7_9 e :=
  conflict_iff _ _
example : tests check_40ff8699c5b7_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第十二条（节选）　在自然保护区组织参观、旅游活动的，应当严格按照规定的方案进行，并加强管理；
条件下的两项义务
-/
def check_40ff8699c5b7_12 : Branch := ⟨.dd, "在自然保护区组织参观、旅游活动的", "", "严格按照规定的方案进行", "加强管理"⟩
theorem rule_40ff8699c5b7_12 (e) :
    evaluate check_40ff8699c5b7_12 e = .opposed ↔ Violated check_40ff8699c5b7_12 e :=
  conflict_iff _ _
example : tests check_40ff8699c5b7_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第二十一条（节选）　在鹤地水库饮用水水源二级保护区内从事旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_ee0619a55864_21 : Branch := ⟨.d, "在鹤地水库饮用水水源二级保护区内从事旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_ee0619a55864_21 (e) :
    evaluate check_ee0619a55864_21 e = .opposed ↔ Violated check_ee0619a55864_21 e :=
  conflict_iff _ _
example : tests check_ee0619a55864_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

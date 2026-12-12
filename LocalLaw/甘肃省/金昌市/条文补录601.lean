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

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第三十四条（节选）　法制委员会统一审议法规案时，应当邀请有关专门委员会的成员列席会议；
分句条件义务
-/
def check_a7ab5fc4ae73_34 : Branch := ⟨.d, "法制委员会统一审议法规案时", "", "邀请有关专门委员会的成员列席会议", ""⟩
theorem rule_a7ab5fc4ae73_34 (e) :
    evaluate check_a7ab5fc4ae73_34 e = .opposed ↔ Violated check_a7ab5fc4ae73_34 e :=
  conflict_iff _ _
example : tests check_a7ab5fc4ae73_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第二十八条（节选）　任何单位和个人应当爱护花草树木，不得乱圈围、乱种植。
义务与禁止
-/
def check_70b5883bd33c_28 : Branch := ⟨.db, "", "任何单位和个人", "爱护花草树木", "乱圈围、乱种植"⟩
theorem rule_70b5883bd33c_28 (e) :
    evaluate check_70b5883bd33c_28 e = .opposed ↔ Violated check_70b5883bd33c_28 e :=
  conflict_iff _ _
example : tests check_70b5883bd33c_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第三十条（节选）　竣工后，施工单位或者建设单位应当及时清除弃物弃料和围墙（挡）、临时厕所、垃圾收集等设施。
分句条件义务
-/
def check_70b5883bd33c_30 : Branch := ⟨.d, "竣工后", "施工单位或者建设单位", "及时清除弃物弃料和围墙（挡）、临时厕所、垃圾收集等设施", ""⟩
theorem rule_70b5883bd33c_30 (e) :
    evaluate check_70b5883bd33c_30 e = .opposed ↔ Violated check_70b5883bd33c_30 e :=
  conflict_iff _ _
example : tests check_70b5883bd33c_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第三十五条（节选）　任何单位和个人不得侵占、损坏和擅自拆除、封闭环境卫生设施，不得擅自改变环境卫生设施的用途。
两项禁止
-/
def check_70b5883bd33c_35 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏和擅自拆除、封闭环境卫生设施", "擅自改变环境卫生设施的用途"⟩
theorem rule_70b5883bd33c_35 (e) :
    evaluate check_70b5883bd33c_35 e = .opposed ↔ Violated check_70b5883bd33c_35 e :=
  conflict_iff _ _
example : tests check_70b5883bd33c_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第二十四条（节选）　参加慈善公益活动表现突出的个人或者其家庭生活遇到困难的，慈善组织应当优先帮扶。
分句条件义务
-/
def check_50a9c0b106b1_24 : Branch := ⟨.d, "参加慈善公益活动表现突出的个人或者其家庭生活遇到困难的", "慈善组织", "优先帮扶", ""⟩
theorem rule_50a9c0b106b1_24 (e) :
    evaluate check_50a9c0b106b1_24 e = .opposed ↔ Violated check_50a9c0b106b1_24 e :=
  conflict_iff _ _
example : tests check_50a9c0b106b1_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第三十八条（节选）　建设单位销售房屋及其附属设施时，应当在销售场所公示经批准的规划设计方案总平面图、配套设施平面图、前期物业服务合同和物业服务用房、物业共用部位、共用设施设备等信息材料，并向物业买受人提供书面告知材料。
条件下的两项义务
-/
def check_376494846322_38 : Branch := ⟨.dd, "建设单位销售房屋及其附属设施时", "", "在销售场所公示经批准的规划设计方案总平面图、配套设施平面图、前期物业服务合同和物业服务用房、物业共用部位、共用设施设备等信息材料", "向物业买受人提供书面告知材料"⟩
theorem rule_376494846322_38 (e) :
    evaluate check_376494846322_38 e = .opposed ↔ Violated check_376494846322_38 e :=
  conflict_iff _ _
example : tests check_376494846322_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第五十九条（节选）　劝阻、制止无效的，应当及时报告有关行政主管部门。
分句条件义务
-/
def check_376494846322_59 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告有关行政主管部门", ""⟩
theorem rule_376494846322_59 (e) :
    evaluate check_376494846322_59 e = .opposed ↔ Violated check_376494846322_59 e :=
  conflict_iff _ _
example : tests check_376494846322_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

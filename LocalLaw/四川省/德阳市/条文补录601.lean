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

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第二十三条（节选）　市和区（市、县）人民政府及其有关部门应当严格依法依规向市场主体作出政策承诺，不得违法违规承诺优惠条件。
义务与禁止
-/
def check_493a3e7989c6_23 : Branch := ⟨.db, "", "市和区（市、县）人民政府及其有关部门", "严格依法依规向市场主体作出政策承诺", "违法违规承诺优惠条件"⟩
theorem rule_493a3e7989c6_23 (e) :
    evaluate check_493a3e7989c6_23 e = .opposed ↔ Violated check_493a3e7989c6_23 e :=
  conflict_iff _ _
example : tests check_493a3e7989c6_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第四十三条（节选）　在接到投诉、举报后，应当依法及时处理，并为投诉人、举报人保密。
条件下的两项义务
-/
def check_493a3e7989c6_43 : Branch := ⟨.dd, "在接到投诉、举报后", "", "依法及时处理", "为投诉人、举报人保密"⟩
theorem rule_493a3e7989c6_43 (e) :
    evaluate check_493a3e7989c6_43 e = .opposed ↔ Violated check_493a3e7989c6_43 e :=
  conflict_iff _ _
example : tests check_493a3e7989c6_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第十七条（节选）　任何单位和个人不得擅自占用城市园林绿地或者改变城市绿化规划用地性质，不得损坏城市花草树木和园林绿化设施。
两项禁止
-/
def check_44fc5c5e9d0f_17 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用城市园林绿地或者改变城市绿化规划用地性质", "损坏城市花草树木和园林绿化设施"⟩
theorem rule_44fc5c5e9d0f_17 (e) :
    evaluate check_44fc5c5e9d0f_17 e = .opposed ↔ Violated check_44fc5c5e9d0f_17 e :=
  conflict_iff _ _
example : tests check_44fc5c5e9d0f_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第二十九条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_2f28138581ab_29 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_2f28138581ab_29 (e) :
    evaluate check_2f28138581ab_29 e = .opposed ↔ Violated check_2f28138581ab_29 e :=
  conflict_iff _ _
example : tests check_2f28138581ab_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第三十一条（节选）　在配套设立专用烟道的商住综合楼等开设餐饮服务项目的，应当通过专用烟道排放油烟，不得封堵、改变专用烟道。
条件下的义务与禁止
-/
def check_2f28138581ab_31 : Branch := ⟨.db, "在配套设立专用烟道的商住综合楼等开设餐饮服务项目的", "", "通过专用烟道排放油烟", "封堵、改变专用烟道"⟩
theorem rule_2f28138581ab_31 (e) :
    evaluate check_2f28138581ab_31 e = .opposed ↔ Violated check_2f28138581ab_31 e :=
  conflict_iff _ _
example : tests check_2f28138581ab_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第三十七条（节选）　单位和个人应当配合执行市人民政府发布的重污染天气应急措施，不得擅自向社会发布重污染天气预报预警信息。
义务与禁止
-/
def check_2f28138581ab_37 : Branch := ⟨.db, "", "单位和个人", "配合执行市人民政府发布的重污染天气应急措施", "擅自向社会发布重污染天气预报预警信息"⟩
theorem rule_2f28138581ab_37 (e) :
    evaluate check_2f28138581ab_37 e = .opposed ↔ Violated check_2f28138581ab_37 e :=
  conflict_iff _ _
example : tests check_2f28138581ab_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第二十九条（节选）　在接到投诉、举报后，应当依法及时处理，并为投诉人、举报人保密。
条件下的两项义务
-/
def check_75944c281c74_29 : Branch := ⟨.dd, "在接到投诉、举报后", "", "依法及时处理", "为投诉人、举报人保密"⟩
theorem rule_75944c281c74_29 (e) :
    evaluate check_75944c281c74_29 e = .opposed ↔ Violated check_75944c281c74_29 e :=
  conflict_iff _ _
example : tests check_75944c281c74_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第十二条（节选）　自然资源和规划部门在供应城市建设用地时，应当依据国土空间详细规划，将海绵城市建设主要指标纳入规划条件。
分句条件义务
-/
def check_6807aac419f3_12 : Branch := ⟨.d, "自然资源和规划部门在供应城市建设用地时", "", "依据国土空间详细规划，将海绵城市建设主要指标纳入规划条件", ""⟩
theorem rule_6807aac419f3_12 (e) :
    evaluate check_6807aac419f3_12 e = .opposed ↔ Violated check_6807aac419f3_12 e :=
  conflict_iff _ _
example : tests check_6807aac419f3_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第十条（节选）　在物业管理活动中，应当依法保护业主、物业使用人的隐私和个人信息，不得泄露或者将个人信息用于与物业管理无关的活动。
条件下的义务与禁止
-/
def check_aaa98b92eee5_10 : Branch := ⟨.db, "在物业管理活动中", "", "依法保护业主、物业使用人的隐私和个人信息", "泄露或者将个人信息用于与物业管理无关的活动"⟩
theorem rule_aaa98b92eee5_10 (e) :
    evaluate check_aaa98b92eee5_10 e = .opposed ↔ Violated check_aaa98b92eee5_10 e :=
  conflict_iff _ _
example : tests check_aaa98b92eee5_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第十一条（节选）　建设单位不得承诺、诱导物业买受人实施违法建设或者违法装修，不得将属于业主共有的部位、场所和设施交由部分或者个别业主排他使用。
两项禁止
-/
def check_aaa98b92eee5_11 : Branch := ⟨.bb, "", "建设单位", "承诺、诱导物业买受人实施违法建设或者违法装修", "将属于业主共有的部位、场所和设施交由部分或者个别业主排他使用"⟩
theorem rule_aaa98b92eee5_11 (e) :
    evaluate check_aaa98b92eee5_11 e = .opposed ↔ Violated check_aaa98b92eee5_11 e :=
  conflict_iff _ _
example : tests check_aaa98b92eee5_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第十二条（节选）　法规草案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的，起草单位应当依法采取听证会、论证会等形式听取意见。
条件义务
-/
def check_fe4c05c628f2_12 : Clause := .duty "法规草案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的" "起草单位" "依法采取听证会、论证会等形式听取意见"
theorem rule_fe4c05c628f2_12 (f : Key → Fact) :
    evaluate check_fe4c05c628f2_12 f = .opposed ↔ Opposed check_fe4c05c628f2_12 f :=
  opposed_iff _ _
example : probes check_fe4c05c628f2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第十四条（节选）　采取修正、修订方式修改地方性法规的，应当提交修改前后对照文本。
条件义务
-/
def check_fe4c05c628f2_14 : Clause := .duty "采取修正、修订方式修改地方性法规的" "" "提交修改前后对照文本"
theorem rule_fe4c05c628f2_14 (f : Key → Fact) :
    evaluate check_fe4c05c628f2_14 f = .opposed ↔ Opposed check_fe4c05c628f2_14 f :=
  opposed_iff _ _
example : probes check_fe4c05c628f2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第三十二条（节选）　不列入会议议程的，应当向市人民代表大会常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_fe4c05c628f2_32 : Clause := .duty "不列入会议议程的" "" "向市人民代表大会常务委员会会议报告或者向提案人说明"
theorem rule_fe4c05c628f2_32 (f : Key → Fact) :
    evaluate check_fe4c05c628f2_32 f = .opposed ↔ Opposed check_fe4c05c628f2_32 f :=
  opposed_iff _ _
example : probes check_fe4c05c628f2_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第三十八条（节选）　对市人民代表大会专门委员会、市人民代表大会常务委员会有关工作机构提出的审查意见没有采纳的，应当向其反馈。
条件义务
-/
def check_fe4c05c628f2_38 : Clause := .duty "对市人民代表大会专门委员会、市人民代表大会常务委员会有关工作机构提出的审查意见没有采纳的" "" "向其反馈"
theorem rule_fe4c05c628f2_38 (f : Key → Fact) :
    evaluate check_fe4c05c628f2_38 f = .opposed ↔ Opposed check_fe4c05c628f2_38 f :=
  opposed_iff _ _
example : probes check_fe4c05c628f2_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第六十二条（节选）　地方性法规部分条文被修改的，应当全文公布修改后的文本。
条件义务
-/
def check_fe4c05c628f2_62 : Clause := .duty "地方性法规部分条文被修改的" "" "全文公布修改后的文本"
theorem rule_fe4c05c628f2_62 (f : Key → Fact) :
    evaluate check_fe4c05c628f2_62 f = .opposed ↔ Opposed check_fe4c05c628f2_62 f :=
  opposed_iff _ _
example : probes check_fe4c05c628f2_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第十三条（节选）　在汪氏家族墓地保护范围和建设控制地带内开展考古发掘的，应当依法履行报批手续。
条件义务
-/
def check_cc4364dfccc8_13 : Clause := .duty "在汪氏家族墓地保护范围和建设控制地带内开展考古发掘的" "" "依法履行报批手续"
theorem rule_cc4364dfccc8_13 (f : Key → Fact) :
    evaluate check_cc4364dfccc8_13 f = .opposed ↔ Opposed check_cc4364dfccc8_13 f :=
  opposed_iff _ _
example : probes check_cc4364dfccc8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第九条（节选）　供热设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_f61ebcd47d51_9 : Clause := .ban "供热设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_f61ebcd47d51_9 (f : Key → Fact) :
    evaluate check_f61ebcd47d51_9 f = .opposed ↔ Opposed check_f61ebcd47d51_9 f :=
  opposed_iff _ _
example : probes check_f61ebcd47d51_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第八条（节选）　生产经营岷县当归种子的，应当依法办理种子生产经营许可证。
条件义务
-/
def check_4ea9200a929a_8 : Clause := .duty "生产经营岷县当归种子的" "" "依法办理种子生产经营许可证"
theorem rule_4ea9200a929a_8 (f : Key → Fact) :
    evaluate check_4ea9200a929a_8 f = .opposed ↔ Opposed check_4ea9200a929a_8 f :=
  opposed_iff _ _
example : probes check_4ea9200a929a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第八条（节选）　市、县（区）人民政府应当按照法定标准划定气象探测环境保护范围，并纳入国土空间规划。
并列义务
-/
def check_4ab5d237a6d7_8 : Clause := .both "市、县（区）人民政府" "按照法定标准划定气象探测环境保护范围" "纳入国土空间规划"
theorem rule_4ab5d237a6d7_8 (f : Key → Fact) :
    evaluate check_4ab5d237a6d7_8 f = .opposed ↔ Opposed check_4ab5d237a6d7_8 f :=
  opposed_iff _ _
example : probes check_4ab5d237a6d7_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第十条（节选）　市、县（区）人民政府应当建立气象灾害防御重点单位管理制度，并向社会公布重点单位名录。
并列义务
-/
def check_4ab5d237a6d7_10 : Clause := .both "市、县（区）人民政府" "建立气象灾害防御重点单位管理制度" "向社会公布重点单位名录"
theorem rule_4ab5d237a6d7_10 (f : Key → Fact) :
    evaluate check_4ab5d237a6d7_10 f = .opposed ↔ Opposed check_4ab5d237a6d7_10 f :=
  opposed_iff _ _
example : probes check_4ab5d237a6d7_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第二十七条（节选）　委托物业服务人清理的，应当支付清理费用。
条件义务
-/
def check_a5538cdc7801_27 : Clause := .duty "委托物业服务人清理的" "" "支付清理费用"
theorem rule_a5538cdc7801_27 (f : Key → Fact) :
    evaluate check_a5538cdc7801_27 f = .opposed ↔ Opposed check_a5538cdc7801_27 f :=
  opposed_iff _ _
example : probes check_a5538cdc7801_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第三十三条（节选）　车主对车辆有保管要求的，应当与物业服务人另行签订车辆保管合同。
条件义务
-/
def check_a5538cdc7801_33 : Clause := .duty "车主对车辆有保管要求的" "" "与物业服务人另行签订车辆保管合同"
theorem rule_a5538cdc7801_33 (f : Key → Fact) :
    evaluate check_a5538cdc7801_33 f = .opposed ↔ Opposed check_a5538cdc7801_33 f :=
  opposed_iff _ _
example : probes check_a5538cdc7801_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第三十八条（节选）　维修、更新和改造造成相邻业主、物业使用人的专用部位、自用设备损坏或者其他财产损失的，责任人应当赔偿。
条件义务
-/
def check_a5538cdc7801_38 : Clause := .duty "维修、更新和改造造成相邻业主、物业使用人的专用部位、自用设备损坏或者其他财产损失的" "责任人" "赔偿"
theorem rule_a5538cdc7801_38 (f : Key → Fact) :
    evaluate check_a5538cdc7801_38 f = .opposed ↔ Opposed check_a5538cdc7801_38 f :=
  opposed_iff _ _
example : probes check_a5538cdc7801_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第十五条（节选）　开展考古调查、勘探、发掘的，应当依法履行报批手续。
条件义务
-/
def check_d193f1f3c781_15 : Clause := .duty "开展考古调查、勘探、发掘的" "" "依法履行报批手续"
theorem rule_d193f1f3c781_15 (f : Key → Fact) :
    evaluate check_d193f1f3c781_15 f = .opposed ↔ Opposed check_d193f1f3c781_15 f :=
  opposed_iff _ _
example : probes check_d193f1f3c781_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第二十五条（节选）　公安机关、文物主管部门应当受理投诉举报，并对投诉举报事项及时依法做出处理。
并列义务
-/
def check_d193f1f3c781_25 : Clause := .both "公安机关、文物主管部门" "受理投诉举报" "对投诉举报事项及时依法做出处理"
theorem rule_d193f1f3c781_25 (f : Key → Fact) :
    evaluate check_d193f1f3c781_25 f = .opposed ↔ Opposed check_d193f1f3c781_25 f :=
  opposed_iff _ _
example : probes check_d193f1f3c781_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

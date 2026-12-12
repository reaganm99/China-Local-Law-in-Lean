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
第八条（节选）　提出立法项目建议时，应当送交立法项目建议书。
阶段义务
-/
def check_fe4c05c628f2_8 : Clause := .duty "提出立法项目建议时" "" "送交立法项目建议书"
theorem rule_fe4c05c628f2_8 (f : Key → Fact) :
    evaluate check_fe4c05c628f2_8 f = .opposed ↔ Opposed check_fe4c05c628f2_8 f :=
  opposed_iff _ _
example : probes check_fe4c05c628f2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第十条（节选）　年度立法计划在正式确定前，应当与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见。
阶段义务
-/
def check_fe4c05c628f2_10 : Clause := .duty "年度立法计划在正式确定前" "" "与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见"
theorem rule_fe4c05c628f2_10 (f : Key → Fact) :
    evaluate check_fe4c05c628f2_10 f = .opposed ↔ Opposed check_fe4c05c628f2_10 f :=
  opposed_iff _ _
example : probes check_fe4c05c628f2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第十七条（节选）　法规草案起草任务完成后，起草单位应当将法规草案送审稿、说明和参考资料分别送市人民代表大会常务委员会有关工作机构和法制工作机构征求意见。
阶段义务
-/
def check_fe4c05c628f2_17 : Clause := .duty "法规草案起草任务完成后" "起草单位" "将法规草案送审稿、说明和参考资料分别送市人民代表大会常务委员会有关工作机构和法制工作机构征求意见"
theorem rule_fe4c05c628f2_17 (f : Key → Fact) :
    evaluate check_fe4c05c628f2_17 f = .opposed ↔ Opposed check_fe4c05c628f2_17 f :=
  opposed_iff _ _
example : probes check_fe4c05c628f2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第十二条（节选）　气象灾害防御重点单位接收到气象灾害预警信息后，应当根据应急预案组织实施应急处置。
阶段义务
-/
def check_4ab5d237a6d7_12 : Clause := .duty "气象灾害防御重点单位接收到气象灾害预警信息后" "" "根据应急预案组织实施应急处置"
theorem rule_4ab5d237a6d7_12 (f : Key → Fact) :
    evaluate check_4ab5d237a6d7_12 f = .opposed ↔ Opposed check_4ab5d237a6d7_12 f :=
  opposed_iff _ _
example : probes check_4ab5d237a6d7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第十三条（节选）　气象台站发布暴雨（雪）、雷雨大风等重大灾害性天气橙色或者红色预警信息时，气象主管机构应当立即启动叫应机制。
阶段义务
-/
def check_4ab5d237a6d7_13 : Clause := .duty "气象台站发布暴雨（雪）、雷雨大风等重大灾害性天气橙色或者红色预警信息时" "气象主管机构" "立即启动叫应机制"
theorem rule_4ab5d237a6d7_13 (f : Key → Fact) :
    evaluate check_4ab5d237a6d7_13 f = .opposed ↔ Opposed check_4ab5d237a6d7_13 f :=
  opposed_iff _ _
example : probes check_4ab5d237a6d7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第三十四条（节选）　业主要求查阅相关凭证时，业主委员会或物业管理委员会应当提供。
阶段义务
-/
def check_a5538cdc7801_34 : Clause := .duty "业主要求查阅相关凭证时" "业主委员会或物业管理委员会" "提供"
theorem rule_a5538cdc7801_34 (f : Key → Fact) :
    evaluate check_a5538cdc7801_34 f = .opposed ↔ Opposed check_a5538cdc7801_34 f :=
  opposed_iff _ _
example : probes check_a5538cdc7801_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第十四条（节选）　文物主管等相关部门在接到报告后，应当及时依法采取保护措施。
阶段义务
-/
def check_d193f1f3c781_14 : Clause := .duty "文物主管等相关部门在接到报告后" "" "及时依法采取保护措施"
theorem rule_d193f1f3c781_14 (f : Key → Fact) :
    evaluate check_d193f1f3c781_14 f = .opposed ↔ Opposed check_d193f1f3c781_14 f :=
  opposed_iff _ _
example : probes check_d193f1f3c781_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

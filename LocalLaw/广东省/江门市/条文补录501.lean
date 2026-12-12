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

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第五条（节选）　制定产业发展规划时，应当研究分析侨乡广府菜产业数据、发展态势和市场运行情况。
阶段义务
-/
def check_a0ddec8975c2_5 : Clause := .duty "制定产业发展规划时" "" "研究分析侨乡广府菜产业数据、发展态势和市场运行情况"
theorem rule_a0ddec8975c2_5 (f : Key → Fact) :
    evaluate check_a0ddec8975c2_5 f = .opposed ↔ Opposed check_a0ddec8975c2_5 f :=
  opposed_iff _ _
example : probes check_a0ddec8975c2_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第五十条（节选）　专门委员会之间、常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_3fd52927ae36_50 : Clause := .duty "专门委员会之间、常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_3fd52927ae36_50 (f : Key → Fact) :
    evaluate check_3fd52927ae36_50 f = .opposed ↔ Opposed check_3fd52927ae36_50 f :=
  opposed_iff _ _
example : probes check_3fd52927ae36_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第九条（节选）　竣工验收合格后，任何单位和个人不得擅自改变建筑外立面。
阶段禁止
-/
def check_46c3ea00d35f_9 : Clause := .ban "竣工验收合格后" "任何单位和个人" "擅自改变建筑外立面"
theorem rule_46c3ea00d35f_9 (f : Key → Fact) :
    evaluate check_46c3ea00d35f_9 f = .opposed ↔ Opposed check_46c3ea00d35f_9 f :=
  opposed_iff _ _
example : probes check_46c3ea00d35f_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第八条（节选）　自然资源部门在审查建设项目设计方案和核实规划条件时，应当征求当地民政部门、镇（街道）的意见。
阶段义务
-/
def check_84d14424f208_8 : Clause := .duty "自然资源部门在审查建设项目设计方案和核实规划条件时" "" "征求当地民政部门、镇（街道）的意见"
theorem rule_84d14424f208_8 (f : Key → Fact) :
    evaluate check_84d14424f208_8 f = .opposed ↔ Opposed check_84d14424f208_8 f :=
  opposed_iff _ _
example : probes check_84d14424f208_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第三十九条（节选）　公安机关依法查处单位和个人涉嫌非法集资、诈骗、传销等违法犯罪行为时，其他有关单位和个人应当配合协助。
阶段义务
-/
def check_84d14424f208_39 : Clause := .duty "公安机关依法查处单位和个人涉嫌非法集资、诈骗、传销等违法犯罪行为时" "其他有关单位和个人" "配合协助"
theorem rule_84d14424f208_39 (f : Key → Fact) :
    evaluate check_84d14424f208_39 f = .opposed ↔ Opposed check_84d14424f208_39 f :=
  opposed_iff _ _
example : probes check_84d14424f208_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第十九条（节选）　各级人民政府在规划和建设重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及低空飞行等新业态项目时，应当统筹考虑气象灾害防御设施建设。
阶段义务
-/
def check_253c90111840_19 : Clause := .duty "各级人民政府在规划和建设重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及低空飞行等新业态项目时" "" "统筹考虑气象灾害防御设施建设"
theorem rule_253c90111840_19 (f : Key → Fact) :
    evaluate check_253c90111840_19 f = .opposed ↔ Opposed check_253c90111840_19 f :=
  opposed_iff _ _
example : probes check_253c90111840_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第三十五条（节选）　气象灾害预警信号生效期间，单位和个人应当按照相应的防御指引或者标准规范采取应对措施。
阶段义务
-/
def check_253c90111840_35 : Clause := .duty "气象灾害预警信号生效期间" "单位和个人" "按照相应的防御指引或者标准规范采取应对措施"
theorem rule_253c90111840_35 (f : Key → Fact) :
    evaluate check_253c90111840_35 f = .opposed ↔ Opposed check_253c90111840_35 f :=
  opposed_iff _ _
example : probes check_253c90111840_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

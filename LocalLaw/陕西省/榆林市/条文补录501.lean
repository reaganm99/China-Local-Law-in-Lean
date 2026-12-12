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

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第三十条（节选）　有关的委员会之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_ddab9aed31ca_30 : Clause := .duty "有关的委员会之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_ddab9aed31ca_30 (f : Key → Fact) :
    evaluate check_ddab9aed31ca_30 f = .opposed ↔ Opposed check_ddab9aed31ca_30 f :=
  opposed_iff _ _
example : probes check_ddab9aed31ca_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第五十一条（节选）　向市人民代表大会常务委员会提出法规案时，应当提供第三方评估报告。
阶段义务
-/
def check_ddab9aed31ca_51 : Clause := .duty "向市人民代表大会常务委员会提出法规案时" "" "提供第三方评估报告"
theorem rule_ddab9aed31ca_51 (f : Key → Fact) :
    evaluate check_ddab9aed31ca_51 f = .opposed ↔ Opposed check_ddab9aed31ca_51 f :=
  opposed_iff _ _
example : probes check_ddab9aed31ca_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第五十六条（节选）　市地方性法规修改后，应当公布新的法规文本。
阶段义务
-/
def check_ddab9aed31ca_56 : Clause := .duty "市地方性法规修改后" "" "公布新的法规文本"
theorem rule_ddab9aed31ca_56 (f : Key → Fact) :
    evaluate check_ddab9aed31ca_56 f = .opposed ↔ Opposed check_ddab9aed31ca_56 f :=
  opposed_iff _ _
example : probes check_ddab9aed31ca_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后，主要负责执行的部门应当将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会。
阶段义务
-/
def check_ddab9aed31ca_61 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后" "主要负责执行的部门" "将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会"
theorem rule_ddab9aed31ca_61 (f : Key → Fact) :
    evaluate check_ddab9aed31ca_61 f = .opposed ↔ Opposed check_ddab9aed31ca_61 f :=
  opposed_iff _ _
example : probes check_ddab9aed31ca_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第八条（节选）　新建、扩建和改建的居民住宅用水水压需求超过城镇公共供水管网正常压力时，建设单位应当配套建设二次供水设施。
阶段义务
-/
def check_294fc514050a_8 : Clause := .duty "新建、扩建和改建的居民住宅用水水压需求超过城镇公共供水管网正常压力时" "建设单位" "配套建设二次供水设施"
theorem rule_294fc514050a_8 (f : Key → Fact) :
    evaluate check_294fc514050a_8 f = .opposed ↔ Opposed check_294fc514050a_8 f :=
  opposed_iff _ _
example : probes check_294fc514050a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第十四条（节选）　未经供水单位同意，任何单位和个人不得擅自将二次供水设施与城镇公共供水管网连接。
批准或同意等前提
-/
def check_294fc514050a_14 : Clause := .ban "未经供水单位同意" "任何单位和个人" "擅自将二次供水设施与城镇公共供水管网连接"
theorem rule_294fc514050a_14 (f : Key → Fact) :
    evaluate check_294fc514050a_14 f = .opposed ↔ Opposed check_294fc514050a_14 f :=
  opposed_iff _ _
example : probes check_294fc514050a_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第十六条（节选）　在统万城遗址建设控制地带内进行建设工程前，应当进行考古勘探、环境影响评价。
阶段义务
-/
def check_e57a31b82af3_16 : Clause := .duty "在统万城遗址建设控制地带内进行建设工程前" "" "进行考古勘探、环境影响评价"
theorem rule_e57a31b82af3_16 (f : Key → Fact) :
    evaluate check_e57a31b82af3_16 f = .opposed ↔ Opposed check_e57a31b82af3_16 f :=
  opposed_iff _ _
example : probes check_e57a31b82af3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第二十三条（节选）　未经批准，任何单位或者个人不得私自发掘。
批准或同意等前提
-/
def check_e57a31b82af3_23 : Clause := .ban "未经批准" "任何单位或者个人" "私自发掘"
theorem rule_e57a31b82af3_23 (f : Key → Fact) :
    evaluate check_e57a31b82af3_23 f = .opposed ↔ Opposed check_e57a31b82af3_23 f :=
  opposed_iff _ _
example : probes check_e57a31b82af3_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第二十四条（节选）　靖边县文物行政部门接到报告后，应当采取保护措施并依法处理。
阶段义务
-/
def check_e57a31b82af3_24 : Clause := .duty "靖边县文物行政部门接到报告后" "" "采取保护措施并依法处理"
theorem rule_e57a31b82af3_24 (f : Key → Fact) :
    evaluate check_e57a31b82af3_24 f = .opposed ↔ Opposed check_e57a31b82af3_24 f :=
  opposed_iff _ _
example : probes check_e57a31b82af3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第三十七条（节选）　建设城镇生活污水集中排放和处理设施时，应当配套建设再生水、雨水输配水管网等设施。
阶段义务
-/
def check_749cf656eb43_37 : Clause := .duty "建设城镇生活污水集中排放和处理设施时" "" "配套建设再生水、雨水输配水管网等设施"
theorem rule_749cf656eb43_37 (f : Key → Fact) :
    evaluate check_749cf656eb43_37 f = .opposed ↔ Opposed check_749cf656eb43_37 f :=
  opposed_iff _ _
example : probes check_749cf656eb43_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

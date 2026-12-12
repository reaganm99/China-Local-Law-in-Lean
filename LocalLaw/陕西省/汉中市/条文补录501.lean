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

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第三十九条（节选）　专业经营单位对专业设施设备进行维修、养护、更新时，业主和物业服务人应当配合。
阶段义务
-/
def check_6e1c84881818_39 : Clause := .duty "专业经营单位对专业设施设备进行维修、养护、更新时" "业主和物业服务人" "配合"
theorem rule_6e1c84881818_39 (f : Key → Fact) :
    evaluate check_6e1c84881818_39 f = .opposed ↔ Opposed check_6e1c84881818_39 f :=
  opposed_iff _ _
example : probes check_6e1c84881818_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第三十二条（节选）　专门委员会、工作委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_38e1a8e9af7a_32 : Clause := .duty "专门委员会、工作委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_38e1a8e9af7a_32 (f : Key → Fact) :
    evaluate check_38e1a8e9af7a_32 f = .opposed ↔ Opposed check_38e1a8e9af7a_32 f :=
  opposed_iff _ _
example : probes check_38e1a8e9af7a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第五十一条（节选）　向市人民代表大会常务委员会提出法规案时，应当提供第三方评估报告。
阶段义务
-/
def check_38e1a8e9af7a_51 : Clause := .duty "向市人民代表大会常务委员会提出法规案时" "" "提供第三方评估报告"
theorem rule_38e1a8e9af7a_51 (f : Key → Fact) :
    evaluate check_38e1a8e9af7a_51 f = .opposed ↔ Opposed check_38e1a8e9af7a_51 f :=
  opposed_iff _ _
example : probes check_38e1a8e9af7a_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后，主要负责执行的部门应当将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会。
阶段义务
-/
def check_38e1a8e9af7a_61 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后" "主要负责执行的部门" "将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会"
theorem rule_38e1a8e9af7a_61 (f : Key → Fact) :
    evaluate check_38e1a8e9af7a_61 f = .opposed ↔ Opposed check_38e1a8e9af7a_61 f :=
  opposed_iff _ _
example : probes check_38e1a8e9af7a_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第十二条（节选）　在张骞墓建设控制地带内进行工程建设前，应当进行考古勘探和生态环境影响评价。
阶段义务
-/
def check_cdf153830a86_12 : Clause := .duty "在张骞墓建设控制地带内进行工程建设前" "" "进行考古勘探和生态环境影响评价"
theorem rule_cdf153830a86_12 (f : Key → Fact) :
    evaluate check_cdf153830a86_12 f = .opposed ↔ Opposed check_cdf153830a86_12 f :=
  opposed_iff _ _
example : probes check_cdf153830a86_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第十五条（节选）　文物行政主管部门接到报告后，应当立即采取保护措施。
阶段义务
-/
def check_cdf153830a86_15 : Clause := .duty "文物行政主管部门接到报告后" "" "立即采取保护措施"
theorem rule_cdf153830a86_15 (f : Key → Fact) :
    evaluate check_cdf153830a86_15 f = .opposed ↔ Opposed check_cdf153830a86_15 f :=
  opposed_iff _ _
example : probes check_cdf153830a86_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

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

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第二条（节选）　在政府工程建设项目招标投标、政府采购、国有土地使用权出让、矿业权出让、国有产权交易等过程中，不得违反国家规定设置限制或者排斥民营企业的条件。
阶段禁止
-/
def check_cca7a7a95ac1_2 : Clause := .ban "在政府工程建设项目招标投标、政府采购、国有土地使用权出让、矿业权出让、国有产权交易等过程中" "" "违反国家规定设置限制或者排斥民营企业的条件"
theorem rule_cca7a7a95ac1_2 (f : Key → Fact) :
    evaluate check_cca7a7a95ac1_2 f = .opposed ↔ Opposed check_cca7a7a95ac1_2 f :=
  opposed_iff _ _
example : probes check_cca7a7a95ac1_2 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第三十八条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_95b01c94bf01_38 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_95b01c94bf01_38 (f : Key → Fact) :
    evaluate check_95b01c94bf01_38 f = .opposed ↔ Opposed check_95b01c94bf01_38 f :=
  opposed_iff _ _
example : probes check_95b01c94bf01_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第十四条（节选）　有关行政主管部门依法批准前，应当征求龙峡山保护管理机构的意见。
阶段义务
-/
def check_775a4520fdea_14 : Clause := .duty "有关行政主管部门依法批准前" "" "征求龙峡山保护管理机构的意见"
theorem rule_775a4520fdea_14 (f : Key → Fact) :
    evaluate check_775a4520fdea_14 f = .opposed ↔ Opposed check_775a4520fdea_14 f :=
  opposed_iff _ _
example : probes check_775a4520fdea_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

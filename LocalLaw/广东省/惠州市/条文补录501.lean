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

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第十三条（节选）　法规项目列入年度立法计划前，应当对其立法必要性、可行性和主要内容等进行论证。
阶段义务
-/
def check_7ec086671e9d_13 : Clause := .duty "法规项目列入年度立法计划前" "" "对其立法必要性、可行性和主要内容等进行论证"
theorem rule_7ec086671e9d_13 (f : Key → Fact) :
    evaluate check_7ec086671e9d_13 f = .opposed ↔ Opposed check_7ec086671e9d_13 f :=
  opposed_iff _ _
example : probes check_7ec086671e9d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第二十条（节选）　市人民政府城乡规划主管部门在组织编制历史文化名城保护规划时，应当明确历史城区保护范围内建筑高度的分区控制要求。
阶段义务
-/
def check_635bac02ae35_20 : Clause := .duty "市人民政府城乡规划主管部门在组织编制历史文化名城保护规划时" "" "明确历史城区保护范围内建筑高度的分区控制要求"
theorem rule_635bac02ae35_20 (f : Key → Fact) :
    evaluate check_635bac02ae35_20 f = .opposed ↔ Opposed check_635bac02ae35_20 f :=
  opposed_iff _ _
example : probes check_635bac02ae35_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

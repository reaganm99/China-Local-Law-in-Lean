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

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第十四条（节选）　市人大常委会法制工作机构编制立法规划、立法计划时，应当征求省人大常委会法制工作机构的意见。
阶段义务
-/
def check_739ad2d3b121_14 : Clause := .duty "市人大常委会法制工作机构编制立法规划、立法计划时" "" "征求省人大常委会法制工作机构的意见"
theorem rule_739ad2d3b121_14 (f : Key → Fact) :
    evaluate check_739ad2d3b121_14 f = .opposed ↔ Opposed check_739ad2d3b121_14 f :=
  opposed_iff _ _
example : probes check_739ad2d3b121_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第四十一条（节选）　法制委员会、有关专门委员会和常委会工作机构审议、审查地方性法规案时，应当听取各方面的意见。
阶段义务
-/
def check_739ad2d3b121_41 : Clause := .duty "法制委员会、有关专门委员会和常委会工作机构审议、审查地方性法规案时" "" "听取各方面的意见"
theorem rule_739ad2d3b121_41 (f : Key → Fact) :
    evaluate check_739ad2d3b121_41 f = .opposed ↔ Opposed check_739ad2d3b121_41 f :=
  opposed_iff _ _
example : probes check_739ad2d3b121_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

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

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第五十三条（节选）　紧急情况解除后，应当按照规定补充说明情况。
阶段义务
-/
def check_719fa6e5c2d3_53 : Clause := .duty "紧急情况解除后" "" "按照规定补充说明情况"
theorem rule_719fa6e5c2d3_53 (f : Key → Fact) :
    evaluate check_719fa6e5c2d3_53 f = .opposed ↔ Opposed check_719fa6e5c2d3_53 f :=
  opposed_iff _ _
example : probes check_719fa6e5c2d3_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

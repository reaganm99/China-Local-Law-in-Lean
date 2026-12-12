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

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第二十条（节选）　市人大常委会通过国家机关工作人员的任免后，应当予以公布并发文通知有关机关。
阶段义务
-/
def check_6d38f7a3b3a0_20 : Clause := .duty "市人大常委会通过国家机关工作人员的任免后" "" "予以公布并发文通知有关机关"
theorem rule_6d38f7a3b3a0_20 (f : Key → Fact) :
    evaluate check_6d38f7a3b3a0_20 f = .opposed ↔ Opposed check_6d38f7a3b3a0_20 f :=
  opposed_iff _ _
example : probes check_6d38f7a3b3a0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第十二条（节选）　编制立法规划、立法计划时，应当征求省人大常委会法制工作机构的意见。
阶段义务
-/
def check_31c058ae6067_12 : Clause := .duty "编制立法规划、立法计划时" "" "征求省人大常委会法制工作机构的意见"
theorem rule_31c058ae6067_12 (f : Key → Fact) :
    evaluate check_31c058ae6067_12 f = .opposed ↔ Opposed check_31c058ae6067_12 f :=
  opposed_iff _ _
example : probes check_31c058ae6067_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第四十二条（节选）　法制委员会、市人民代表大会有关专门委员会和市人大常委会工作机构审议、审查地方性法规案时，应当听取各方面的意见。
阶段义务
-/
def check_31c058ae6067_42 : Clause := .duty "法制委员会、市人民代表大会有关专门委员会和市人大常委会工作机构审议、审查地方性法规案时" "" "听取各方面的意见"
theorem rule_31c058ae6067_42 (f : Key → Fact) :
    evaluate check_31c058ae6067_42 f = .opposed ↔ Opposed check_31c058ae6067_42 f :=
  opposed_iff _ _
example : probes check_31c058ae6067_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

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

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_820c4fada633_26 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_820c4fada633_26 (f : Key → Fact) :
    evaluate check_820c4fada633_26 f = .opposed ↔ Opposed check_820c4fada633_26 f :=
  opposed_iff _ _
example : probes check_820c4fada633_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第三十三条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_820c4fada633_33 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_820c4fada633_33 (f : Key → Fact) :
    evaluate check_820c4fada633_33 f = .opposed ↔ Opposed check_820c4fada633_33 f :=
  opposed_iff _ _
example : probes check_820c4fada633_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第三十八条（节选）　法规实施满两年的，法规实施机关应当将法规实施情况书面报送有关的专门委员会、常务委员会工作机构。
条件义务
-/
def check_820c4fada633_38 : Clause := .duty "法规实施满两年的" "法规实施机关" "将法规实施情况书面报送有关的专门委员会、常务委员会工作机构"
theorem rule_820c4fada633_38 (f : Key → Fact) :
    evaluate check_820c4fada633_38 f = .opposed ↔ Opposed check_820c4fada633_38 f :=
  opposed_iff _ _
example : probes check_820c4fada633_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

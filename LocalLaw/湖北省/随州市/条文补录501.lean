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

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第二十七条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_fa2edce6597d_27 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_fa2edce6597d_27 (f : Key → Fact) :
    evaluate check_fa2edce6597d_27 f = .opposed ↔ Opposed check_fa2edce6597d_27 f :=
  opposed_iff _ _
example : probes check_fa2edce6597d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第十七条（节选）　古银杏树移植后，古银杏树主管部门应当及时办理移植登记、变更养护责任人和更新档案。
阶段义务
-/
def check_c530c4d65959_17 : Clause := .duty "古银杏树移植后" "古银杏树主管部门" "及时办理移植登记、变更养护责任人和更新档案"
theorem rule_c530c4d65959_17 (f : Key → Fact) :
    evaluate check_c530c4d65959_17 f = .opposed ↔ Opposed check_c530c4d65959_17 f :=
  opposed_iff _ _
example : probes check_c530c4d65959_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第十二条（节选）　在历史遗留矿山生态修复过程中，不得借生态修复之名非法采矿。
阶段禁止
-/
def check_36ecfb962fd3_12 : Clause := .ban "在历史遗留矿山生态修复过程中" "" "借生态修复之名非法采矿"
theorem rule_36ecfb962fd3_12 (f : Key → Fact) :
    evaluate check_36ecfb962fd3_12 f = .opposed ↔ Opposed check_36ecfb962fd3_12 f :=
  opposed_iff _ _
example : probes check_36ecfb962fd3_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

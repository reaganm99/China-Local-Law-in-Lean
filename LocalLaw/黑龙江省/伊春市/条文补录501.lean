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

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第四十九条（节选）　常务委员会会议审议法规案时，常务委员会组成人员应当围绕法规案提出简洁、明确的审议意见。
阶段义务
-/
def check_b49fe23c210b_49 : Clause := .duty "常务委员会会议审议法规案时" "常务委员会组成人员" "围绕法规案提出简洁、明确的审议意见"
theorem rule_b49fe23c210b_49 (f : Key → Fact) :
    evaluate check_b49fe23c210b_49 f = .opposed ↔ Opposed check_b49fe23c210b_49 f :=
  opposed_iff _ _
example : probes check_b49fe23c210b_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第十九条（节选）　修改城市、镇总体规划或者制定新一轮近期建设规划前，组织编制机关应当先对城市、镇总体规划的实施情况进行评估。
阶段义务
-/
def check_e661935c6fa3_19 : Clause := .duty "修改城市、镇总体规划或者制定新一轮近期建设规划前" "组织编制机关" "先对城市、镇总体规划的实施情况进行评估"
theorem rule_e661935c6fa3_19 (f : Key → Fact) :
    evaluate check_e661935c6fa3_19 f = .opposed ↔ Opposed check_e661935c6fa3_19 f :=
  opposed_iff _ _
example : probes check_e661935c6fa3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第四十二条（节选）　在建设工程竣工后，建设单位应当向城乡规划主管部门申请规划条件核实。
阶段义务
-/
def check_e661935c6fa3_42 : Clause := .duty "在建设工程竣工后" "建设单位" "向城乡规划主管部门申请规划条件核实"
theorem rule_e661935c6fa3_42 (f : Key → Fact) :
    evaluate check_e661935c6fa3_42 f = .opposed ↔ Opposed check_e661935c6fa3_42 f :=
  opposed_iff _ _
example : probes check_e661935c6fa3_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

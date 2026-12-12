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

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第七条（节选）　提出立法建议项目时，应当送交立法项目建议书。
阶段义务
-/
def check_2655412843ea_7 : Clause := .duty "提出立法建议项目时" "" "送交立法项目建议书"
theorem rule_2655412843ea_7 (f : Key → Fact) :
    evaluate check_2655412843ea_7 f = .opposed ↔ Opposed check_2655412843ea_7 f :=
  opposed_iff _ _
example : probes check_2655412843ea_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第十九条（节选）　法规草案起草任务完成后，起草单位应当将法规草案送审稿、说明和参考资料分别送市人民代表大会常务委员会有关工作机构和法制工作机构征求意见。
阶段义务
-/
def check_2655412843ea_19 : Clause := .duty "法规草案起草任务完成后" "起草单位" "将法规草案送审稿、说明和参考资料分别送市人民代表大会常务委员会有关工作机构和法制工作机构征求意见"
theorem rule_2655412843ea_19 (f : Key → Fact) :
    evaluate check_2655412843ea_19 f = .opposed ↔ Opposed check_2655412843ea_19 f :=
  opposed_iff _ _
example : probes check_2655412843ea_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第二十八条（节选）　治理任务完成后，应当向受理部门提出验收申请。
阶段义务
-/
def check_39c0eee88c4c_28 : Clause := .duty "治理任务完成后" "" "向受理部门提出验收申请"
theorem rule_39c0eee88c4c_28 (f : Key → Fact) :
    evaluate check_39c0eee88c4c_28 f = .opposed ↔ Opposed check_39c0eee88c4c_28 f :=
  opposed_iff _ _
example : probes check_39c0eee88c4c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第二十九条（节选）　市、县（区）人民政府生态环境行政主管部门在审批生态环境影响报告时，应当就报告中有关防沙治沙的内容征求同级林业草原行政主管部门意见。
阶段义务
-/
def check_39c0eee88c4c_29 : Clause := .duty "市、县（区）人民政府生态环境行政主管部门在审批生态环境影响报告时" "" "就报告中有关防沙治沙的内容征求同级林业草原行政主管部门意见"
theorem rule_39c0eee88c4c_29 (f : Key → Fact) :
    evaluate check_39c0eee88c4c_29 f = .opposed ↔ Opposed check_39c0eee88c4c_29 f :=
  opposed_iff _ _
example : probes check_39c0eee88c4c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

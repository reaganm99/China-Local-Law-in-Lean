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

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第十二条（节选）　城市园林绿化工程项目竣工验收合格后，建设单位应当按照有关规定将城市园林绿化工程档案资料移交城建档案管理部门。
阶段义务
-/
def check_0b0dd09056fd_12 : Clause := .duty "城市园林绿化工程项目竣工验收合格后" "建设单位" "按照有关规定将城市园林绿化工程档案资料移交城建档案管理部门"
theorem rule_0b0dd09056fd_12 (f : Key → Fact) :
    evaluate check_0b0dd09056fd_12 f = .opposed ↔ Opposed check_0b0dd09056fd_12 f :=
  opposed_iff _ _
example : probes check_0b0dd09056fd_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第二十四条（节选）　调研结束后，有关的专门委员会、常务委员会有关工作机构应当及时向主任会议提交书面调研报告。
阶段义务
-/
def check_ff8c0b74d175_24 : Clause := .duty "调研结束后" "有关的专门委员会、常务委员会有关工作机构" "及时向主任会议提交书面调研报告"
theorem rule_ff8c0b74d175_24 (f : Key → Fact) :
    evaluate check_ff8c0b74d175_24 f = .opposed ↔ Opposed check_ff8c0b74d175_24 f :=
  opposed_iff _ _
example : probes check_ff8c0b74d175_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

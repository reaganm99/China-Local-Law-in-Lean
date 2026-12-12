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

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第八条（节选）　未经市政设施主管部门和公安机关交通管理部门批准，任何单位或者个人不得擅自占用或者挖掘城市道路。
批准或同意等前提
-/
def check_f4b7ae0af577_8 : Clause := .ban "未经市政设施主管部门和公安机关交通管理部门批准" "任何单位或者个人" "擅自占用或者挖掘城市道路"
theorem rule_f4b7ae0af577_8 (f : Key → Fact) :
    evaluate check_f4b7ae0af577_8 f = .opposed ↔ Opposed check_f4b7ae0af577_8 f :=
  opposed_iff _ _
example : probes check_f4b7ae0af577_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第六条（节选）　发展和改革、生态环境、住房和城乡建设、交通运输、农业农村、自然资源和规划等部门在编制涉及河道的相关规划时，应当征求水行政主管部门的意见。
阶段义务
-/
def check_f9994dfa1545_6 : Clause := .duty "发展和改革、生态环境、住房和城乡建设、交通运输、农业农村、自然资源和规划等部门在编制涉及河道的相关规划时" "" "征求水行政主管部门的意见"
theorem rule_f9994dfa1545_6 (f : Key → Fact) :
    evaluate check_f9994dfa1545_6 f = .opposed ↔ Opposed check_f9994dfa1545_6 f :=
  opposed_iff _ _
example : probes check_f9994dfa1545_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

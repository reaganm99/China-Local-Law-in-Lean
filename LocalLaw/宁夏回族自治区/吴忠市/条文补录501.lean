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

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第二十三条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_de56739a2c3a_23 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_de56739a2c3a_23 (f : Key → Fact) :
    evaluate check_de56739a2c3a_23 f = .opposed ↔ Opposed check_de56739a2c3a_23 f :=
  opposed_iff _ _
example : probes check_de56739a2c3a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第十三条（节选）　建设工程验收合格后，建设单位应当将海绵城市设施完整资料与主体工程一并移交运行维护责任人。
阶段义务
-/
def check_437c84a13893_13 : Clause := .duty "建设工程验收合格后" "建设单位" "将海绵城市设施完整资料与主体工程一并移交运行维护责任人"
theorem rule_437c84a13893_13 (f : Key → Fact) :
    evaluate check_437c84a13893_13 f = .opposed ↔ Opposed check_437c84a13893_13 f :=
  opposed_iff _ _
example : probes check_437c84a13893_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第十八条（节选）　市、清水河流域县（区）人民政府及其有关部门在涉及清水河流域保护的政策制定、规划编制时，应当加强与固原市、中卫市同级人民政府及其相关部门的沟通协调。
阶段义务
-/
def check_53c37b4b4f46_18 : Clause := .duty "市、清水河流域县（区）人民政府及其有关部门在涉及清水河流域保护的政策制定、规划编制时" "" "加强与固原市、中卫市同级人民政府及其相关部门的沟通协调"
theorem rule_53c37b4b4f46_18 (f : Key → Fact) :
    evaluate check_53c37b4b4f46_18 f = .opposed ↔ Opposed check_53c37b4b4f46_18 f :=
  opposed_iff _ _
example : probes check_53c37b4b4f46_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

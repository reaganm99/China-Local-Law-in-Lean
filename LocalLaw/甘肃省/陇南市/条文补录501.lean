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

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第八条（节选）　提出立法建议项目时，应当同时提供立法的必要性、可行性、立法依据和法规拟规范的主要内容等说明。
阶段义务
-/
def check_344d81a25f43_8 : Clause := .duty "提出立法建议项目时" "" "同时提供立法的必要性、可行性、立法依据和法规拟规范的主要内容等说明"
theorem rule_344d81a25f43_8 (f : Key → Fact) :
    evaluate check_344d81a25f43_8 f = .opposed ↔ Opposed check_344d81a25f43_8 f :=
  opposed_iff _ _
example : probes check_344d81a25f43_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第九条（节选）　年度立法计划在正式确定前，应当与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见。
阶段义务
-/
def check_344d81a25f43_9 : Clause := .duty "年度立法计划在正式确定前" "" "与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见"
theorem rule_344d81a25f43_9 (f : Key → Fact) :
    evaluate check_344d81a25f43_9 f = .opposed ↔ Opposed check_344d81a25f43_9 f :=
  opposed_iff _ _
example : probes check_344d81a25f43_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第十二条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论通过。
阶段义务
-/
def check_a64400ca802b_12 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论通过"
theorem rule_a64400ca802b_12 (f : Key → Fact) :
    evaluate check_a64400ca802b_12 f = .opposed ↔ Opposed check_a64400ca802b_12 f :=
  opposed_iff _ _
example : probes check_a64400ca802b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第三十九条（节选）　业主装饰装修房屋时，应当事先告知物业服务人。
阶段义务
-/
def check_7c74d41aef51_39 : Clause := .duty "业主装饰装修房屋时" "" "事先告知物业服务人"
theorem rule_7c74d41aef51_39 (f : Key → Fact) :
    evaluate check_7c74d41aef51_39 f = .opposed ↔ Opposed check_7c74d41aef51_39 f :=
  opposed_iff _ _
example : probes check_7c74d41aef51_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

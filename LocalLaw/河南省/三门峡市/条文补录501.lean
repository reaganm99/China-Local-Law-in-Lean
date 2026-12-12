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

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第十四条（节选）　在制定涉及仰韶文化遗址的保护规划与保护措施、审批与仰韶文化遗址有关的建设工程、决定与仰韶文化遗址保护有关的其他重大事项时，应当听取专家意见。
阶段义务
-/
def check_249386732b22_14 : Clause := .duty "在制定涉及仰韶文化遗址的保护规划与保护措施、审批与仰韶文化遗址有关的建设工程、决定与仰韶文化遗址保护有关的其他重大事项时" "" "听取专家意见"
theorem rule_249386732b22_14 (f : Key → Fact) :
    evaluate check_249386732b22_14 f = .opposed ↔ Opposed check_249386732b22_14 f :=
  opposed_iff _ _
example : probes check_249386732b22_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第九条（节选）　在传统村落保护发展规划的编制、传统建筑保护、修缮、利用等工作中，应当听取相关专家意见。
阶段义务
-/
def check_f9f1e2a64f0d_9 : Clause := .duty "在传统村落保护发展规划的编制、传统建筑保护、修缮、利用等工作中" "" "听取相关专家意见"
theorem rule_f9f1e2a64f0d_9 (f : Key → Fact) :
    evaluate check_f9f1e2a64f0d_9 f = .opposed ↔ Opposed check_f9f1e2a64f0d_9 f :=
  opposed_iff _ _
example : probes check_f9f1e2a64f0d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第十三条（节选）　古树名木保护范围划定后，应当及时纳入国土空间规划实施监督信息系统。
阶段义务
-/
def check_14725648f1b8_13 : Clause := .duty "古树名木保护范围划定后" "" "及时纳入国土空间规划实施监督信息系统"
theorem rule_14725648f1b8_13 (f : Key → Fact) :
    evaluate check_14725648f1b8_13 f = .opposed ↔ Opposed check_14725648f1b8_13 f :=
  opposed_iff _ _
example : probes check_14725648f1b8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第八条（节选）　市人民政府有关部门在实施产业转移的承接与合作时，应当执行国家和省有关产业结构调整规定和准入标准。
阶段义务
-/
def check_6706978b09b5_8 : Clause := .duty "市人民政府有关部门在实施产业转移的承接与合作时" "" "执行国家和省有关产业结构调整规定和准入标准"
theorem rule_6706978b09b5_8 (f : Key → Fact) :
    evaluate check_6706978b09b5_8 f = .opposed ↔ Opposed check_6706978b09b5_8 f :=
  opposed_iff _ _
example : probes check_6706978b09b5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第二十九条（节选）　林业行政主管部门和管理机构接报后，应当及时采取救护措施。
阶段义务
-/
def check_2667b19caf67_29 : Clause := .duty "林业行政主管部门和管理机构接报后" "" "及时采取救护措施"
theorem rule_2667b19caf67_29 (f : Key → Fact) :
    evaluate check_2667b19caf67_29 f = .opposed ↔ Opposed check_2667b19caf67_29 f :=
  opposed_iff _ _
example : probes check_2667b19caf67_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第十五条（节选）　自然资源和规划、生态环境、文化广电和旅游等部门在组织编制国土空间规划以及环境保护、文化旅游发展等专项规划时，应当体现红色资源保护的要求。
阶段义务
-/
def check_481235dcac19_15 : Clause := .duty "自然资源和规划、生态环境、文化广电和旅游等部门在组织编制国土空间规划以及环境保护、文化旅游发展等专项规划时" "" "体现红色资源保护的要求"
theorem rule_481235dcac19_15 (f : Key → Fact) :
    evaluate check_481235dcac19_15 f = .opposed ↔ Opposed check_481235dcac19_15 f :=
  opposed_iff _ _
example : probes check_481235dcac19_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

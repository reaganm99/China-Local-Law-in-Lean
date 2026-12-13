import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第四十一条（节选）　负有名城保护职责的国家机关及其工作人员违反本条例规定，发现违法行为不依法查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法处理。
完整前件与指定办理分支
-/
def check_f75aaeb10db0_41 : Rule :=
  ⟨"负有名城保护职责的国家机关及其工作人员违反本条例规定，发现违法行为不依法查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的", "由有权机关对直接负责的主管人员和其他直接责任人员依法处理", .assignment⟩
theorem rule_f75aaeb10db0_41 (e : Evidence) :
    applyRule check_f75aaeb10db0_41 e = result check_f75aaeb10db0_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f75aaeb10db0_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f75aaeb10db0_41.response = .yes :=
  triggered_iff check_f75aaeb10db0_41 e
example : tests check_f75aaeb10db0_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

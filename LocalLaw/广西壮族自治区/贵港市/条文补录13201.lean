import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第十六条（节选）　城市道路建设工程未完成交接工作或者因建设单位过错造成延期交接的，由建设单位负责管理和维护，所产生的费用由建设单位承担。
完整前件与指定办理分支
-/
def check_64044345efd6_16 : Rule :=
  ⟨"城市道路建设工程未完成交接工作或者因建设单位过错造成延期交接的", "由建设单位负责管理和维护，所产生的费用由建设单位承担", .assignment⟩
theorem rule_64044345efd6_16 (e : Evidence) :
    applyRule check_64044345efd6_16 e = result check_64044345efd6_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64044345efd6_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64044345efd6_16.response = .yes :=
  triggered_iff check_64044345efd6_16 e
example : tests check_64044345efd6_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

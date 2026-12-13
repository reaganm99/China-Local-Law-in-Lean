import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第十九条（节选）　住宅小区电梯的更新、改造、修理费用按照有关规定从住宅专项维修资金中列支，资金不足部分或者无住宅专项维修资金的，由电梯所有权人筹集。
完整前件与指定办理分支
-/
def check_21708708c562_19 : Rule :=
  ⟨"住宅小区电梯的更新、改造、修理费用按照有关规定从住宅专项维修资金中列支，资金不足部分或者无住宅专项维修资金的", "由电梯所有权人筹集", .assignment⟩
theorem rule_21708708c562_19 (e : Evidence) :
    applyRule check_21708708c562_19 e = result check_21708708c562_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_21708708c562_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_21708708c562_19.response = .yes :=
  triggered_iff check_21708708c562_19 e
example : tests check_21708708c562_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

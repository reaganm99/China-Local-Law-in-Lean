import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《衡阳市平安村社区建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee
原文节选
第八条（节选）　有关单位未依法履行平安建设责任的，由市、县（市、区）平安建设组织协调机构督促整改。
完整前件与指定办理分支
-/
def check_59f11169e48f_8 : Rule :=
  ⟨"有关单位未依法履行平安建设责任的", "由市、县（市、区）平安建设组织协调机构督促整改", .assignment⟩
theorem rule_59f11169e48f_8 (e : Evidence) :
    applyRule check_59f11169e48f_8 e = result check_59f11169e48f_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59f11169e48f_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59f11169e48f_8.response = .yes :=
  triggered_iff check_59f11169e48f_8 e
example : tests check_59f11169e48f_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

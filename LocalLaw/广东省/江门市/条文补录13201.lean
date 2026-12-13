import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第十八条（节选）　所有权人、管理人或者使用人等责任人对建筑外立面管理责任有约定的，从其约定。
完整前件与适用依据分支
-/
def check_46c3ea00d35f_18 : Rule :=
  ⟨"所有权人、管理人或者使用人等责任人对建筑外立面管理责任有约定的", "从其约定", .referral⟩
theorem rule_46c3ea00d35f_18 (e : Evidence) :
    applyRule check_46c3ea00d35f_18 e = result check_46c3ea00d35f_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_46c3ea00d35f_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_46c3ea00d35f_18.response = .yes :=
  triggered_iff check_46c3ea00d35f_18 e
example : tests check_46c3ea00d35f_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

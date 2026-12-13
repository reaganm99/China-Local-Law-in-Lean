import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第二十条（节选）　申请人对法律援助机构的不予受理决定有异议的，可以自收到书面通知之日起十五日内，向主管该法律援助机构的司法行政部门提出。
完整前件与可选分支
-/
def check_0d78b7c20544_20 : Rule :=
  ⟨"申请人对法律援助机构的不予受理决定有异议的", "可以自收到书面通知之日起十五日内，向主管该法律援助机构的司法行政部门提出", .option⟩
theorem rule_0d78b7c20544_20 (e : Evidence) :
    applyRule check_0d78b7c20544_20 e = result check_0d78b7c20544_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0d78b7c20544_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0d78b7c20544_20.response = .yes :=
  triggered_iff check_0d78b7c20544_20 e
example : tests check_0d78b7c20544_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

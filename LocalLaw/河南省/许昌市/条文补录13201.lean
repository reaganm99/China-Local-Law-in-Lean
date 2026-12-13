import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第二十四条（节选）　申请人存在不良信用记录或者曾作出虚假承诺等情形的，在信用修复前不适用告知承诺制。
完整前件与排除分支
-/
def check_c8ebe208d210_24 : Rule :=
  ⟨"申请人存在不良信用记录或者曾作出虚假承诺等情形的", "在信用修复前不适用告知承诺制", .exclusion⟩
theorem rule_c8ebe208d210_24 (e : Evidence) :
    applyRule check_c8ebe208d210_24 e = result check_c8ebe208d210_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c8ebe208d210_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c8ebe208d210_24.response = .yes :=
  triggered_iff check_c8ebe208d210_24 e
example : tests check_c8ebe208d210_24 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

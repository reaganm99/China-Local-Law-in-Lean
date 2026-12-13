import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第二十九条（节选）　申请人有较严重不良信用记录或者存在曾作出虚假承诺等情形的，在信用修复前不适用告知承诺制。
完整前件与排除分支
-/
def check_d835a1b409e5_29 : Rule :=
  ⟨"申请人有较严重不良信用记录或者存在曾作出虚假承诺等情形的", "在信用修复前不适用告知承诺制", .exclusion⟩
theorem rule_d835a1b409e5_29 (e : Evidence) :
    applyRule check_d835a1b409e5_29 e = result check_d835a1b409e5_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d835a1b409e5_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d835a1b409e5_29.response = .yes :=
  triggered_iff check_d835a1b409e5_29 e
example : tests check_d835a1b409e5_29 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

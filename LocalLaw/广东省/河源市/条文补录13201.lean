import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第三十二条（节选）　按规定调整由乡镇人民政府、街道办事处实施的，从其规定。
完整前件与适用依据分支
-/
def check_e5f345f5d0d8_32 : Rule :=
  ⟨"按规定调整由乡镇人民政府、街道办事处实施的", "从其规定", .referral⟩
theorem rule_e5f345f5d0d8_32 (e : Evidence) :
    applyRule check_e5f345f5d0d8_32 e = result check_e5f345f5d0d8_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e5f345f5d0d8_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e5f345f5d0d8_32.response = .yes :=
  triggered_iff check_e5f345f5d0d8_32 e
example : tests check_e5f345f5d0d8_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

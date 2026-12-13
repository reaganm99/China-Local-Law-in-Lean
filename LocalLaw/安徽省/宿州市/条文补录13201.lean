import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第四十二条（节选）　有关饮用水水源地保护的行为及其法律责任，本条例未作规定，其他法律、法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_3287b0b949c7_42 : Rule :=
  ⟨"有关饮用水水源地保护的行为及其法律责任，本条例未作规定，其他法律、法规已有规定的", "从其规定", .referral⟩
theorem rule_3287b0b949c7_42 (e : Evidence) :
    applyRule check_3287b0b949c7_42 e = result check_3287b0b949c7_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3287b0b949c7_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3287b0b949c7_42.response = .yes :=
  triggered_iff check_3287b0b949c7_42 e
example : tests check_3287b0b949c7_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

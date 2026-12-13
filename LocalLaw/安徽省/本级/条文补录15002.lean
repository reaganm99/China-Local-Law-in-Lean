import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第三十条（节选）　被批准服现役的应征公民，是机关、团体、事业单位或者国有企业工作人员的，退出现役后可以依法选择复职复工。
完整前件与可选分支
-/
def check_57076d6f3e8a_30 : Rule :=
  ⟨"被批准服现役的应征公民，是机关、团体、事业单位或者国有企业工作人员的", "退出现役后可以依法选择复职复工", .option⟩
theorem rule_57076d6f3e8a_30 (e : Evidence) :
    applyRule check_57076d6f3e8a_30 e = result check_57076d6f3e8a_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57076d6f3e8a_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57076d6f3e8a_30.response = .yes :=
  triggered_iff check_57076d6f3e8a_30 e
example : tests check_57076d6f3e8a_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

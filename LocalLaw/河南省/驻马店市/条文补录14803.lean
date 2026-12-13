import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第三十一条（节选）　因城市建设确需临时开挖、截断中小学校、幼儿园外部通行道路的，建设单位应当在开工七日前书面通知中小学校、幼儿园，并采取相应的安全措施。
完整前件与应办分支
-/
def check_2e9d104412a2_31 : Rule :=
  ⟨"因城市建设确需临时开挖、截断中小学校、幼儿园外部通行道路的", "建设单位应当在开工七日前书面通知中小学校、幼儿园，并采取相应的安全措施", .duty⟩
theorem rule_2e9d104412a2_31 (e : Evidence) :
    applyRule check_2e9d104412a2_31 e = result check_2e9d104412a2_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e9d104412a2_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e9d104412a2_31.response = .yes :=
  triggered_iff check_2e9d104412a2_31 e
example : tests check_2e9d104412a2_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

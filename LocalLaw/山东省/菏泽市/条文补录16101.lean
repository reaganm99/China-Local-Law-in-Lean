import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第二十五条（节选）　养犬人违反本条例规定，一年内累计受到行政处罚三次以上的，两年内不予办理养犬登记。
分句明示条件·完整前件与排除分支
-/
def check_617c9c77aa82_25 : Rule :=
  ⟨"养犬人违反本条例规定，一年内累计受到行政处罚三次以上的", "两年内不予办理养犬登记", .exclusion⟩
theorem rule_617c9c77aa82_25 (e : Evidence) :
    applyRule check_617c9c77aa82_25 e = result check_617c9c77aa82_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_617c9c77aa82_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_617c9c77aa82_25.response = .yes :=
  triggered_iff check_617c9c77aa82_25 e
example : tests check_617c9c77aa82_25 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

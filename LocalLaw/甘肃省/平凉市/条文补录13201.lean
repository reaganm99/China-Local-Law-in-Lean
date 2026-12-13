import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第三十八条（节选）　法律、法规对本条例规定的扬尘污染防治活动及其监督管理已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_73e2ce57868f_38 : Rule :=
  ⟨"法律、法规对本条例规定的扬尘污染防治活动及其监督管理已有规定的", "从其规定", .referral⟩
theorem rule_73e2ce57868f_38 (e : Evidence) :
    applyRule check_73e2ce57868f_38 e = result check_73e2ce57868f_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73e2ce57868f_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73e2ce57868f_38.response = .yes :=
  triggered_iff check_73e2ce57868f_38 e
example : tests check_73e2ce57868f_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

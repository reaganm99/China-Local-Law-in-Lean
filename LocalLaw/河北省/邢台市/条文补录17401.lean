import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第十三条（节选）　保修期满后，按照国家和本省有关规定在住宅专项维修资金中列支。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7ea45063f623_13 : Rule :=
  ⟨"保修期满后", "按照国家和本省有关规定在住宅专项维修资金中列支", .referral⟩
theorem rule_7ea45063f623_13 (e : Evidence) :
    applyRule check_7ea45063f623_13 e = result check_7ea45063f623_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ea45063f623_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ea45063f623_13.response = .yes :=
  triggered_iff check_7ea45063f623_13 e
example : tests check_7ea45063f623_13 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第二条（节选）　法律、行政法规、省地方性法规对有关行政管理部门从事城市管理执法活动另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_4f39c0c07268_2 : Rule :=
  ⟨"法律、行政法规、省地方性法规对有关行政管理部门从事城市管理执法活动另有规定的", "从其规定", .referral⟩
theorem rule_4f39c0c07268_2 (e : Evidence) :
    applyRule check_4f39c0c07268_2 e = result check_4f39c0c07268_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f39c0c07268_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f39c0c07268_2.response = .yes :=
  triggered_iff check_4f39c0c07268_2 e
example : tests check_4f39c0c07268_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

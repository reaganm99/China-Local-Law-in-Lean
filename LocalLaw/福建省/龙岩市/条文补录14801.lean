import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第二十八条（节选）　法律、法规对文物、历史建筑、古树名木、非物质文化遗产等保护对象的保护责任人及其保护责任已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_2a2e8e301f15_28 : Rule :=
  ⟨"法律、法规对文物、历史建筑、古树名木、非物质文化遗产等保护对象的保护责任人及其保护责任已有规定的", "从其规定", .referral⟩
theorem rule_2a2e8e301f15_28 (e : Evidence) :
    applyRule check_2a2e8e301f15_28 e = result check_2a2e8e301f15_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a2e8e301f15_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a2e8e301f15_28.response = .yes :=
  triggered_iff check_2a2e8e301f15_28 e
example : tests check_2a2e8e301f15_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

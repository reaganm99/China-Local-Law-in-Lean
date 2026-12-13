import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第四十五条（节选）　对违反本条例的行为，有关法律、法规已经规定法律责任的，依照法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_05738ec084b0_45 : Rule :=
  ⟨"对违反本条例的行为，有关法律、法规已经规定法律责任的", "依照法律、法规的规定处理", .referral⟩
theorem rule_05738ec084b0_45 (e : Evidence) :
    applyRule check_05738ec084b0_45 e = result check_05738ec084b0_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_05738ec084b0_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_05738ec084b0_45.response = .yes :=
  triggered_iff check_05738ec084b0_45 e
example : tests check_05738ec084b0_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第十五条（节选）　海岸带范围内，属于自然保护区、风景名胜区、饮用水水源保护区、湿地公园、地质公园等有关法律、法规作出更为严格的保护规定的，适用其规定。
完整前件与适用依据分支
-/
def check_f21cdff5701b_15 : Rule :=
  ⟨"海岸带范围内，属于自然保护区、风景名胜区、饮用水水源保护区、湿地公园、地质公园等有关法律、法规作出更为严格的保护规定的", "适用其规定", .referral⟩
theorem rule_f21cdff5701b_15 (e : Evidence) :
    applyRule check_f21cdff5701b_15 e = result check_f21cdff5701b_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f21cdff5701b_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f21cdff5701b_15.response = .yes :=
  triggered_iff check_f21cdff5701b_15 e
example : tests check_f21cdff5701b_15 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

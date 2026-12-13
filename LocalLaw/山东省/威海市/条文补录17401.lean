import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第二十二条（节选）　风景名胜区、自然保护区、森林公园、地质公园、饮用水水源保护区、海岸带等区域内的山体纳入山体保护区域的，其他法律法规作出更为严格保护规定的，适用其他法律法规的规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_59c3e7be575d_22 : Rule :=
  ⟨"风景名胜区、自然保护区、森林公园、地质公园、饮用水水源保护区、海岸带等区域内的山体纳入山体保护区域的，其他法律法规作出更为严格保护规定的", "适用其他法律法规的规定", .referral⟩
theorem rule_59c3e7be575d_22 (e : Evidence) :
    applyRule check_59c3e7be575d_22 e = result check_59c3e7be575d_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59c3e7be575d_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59c3e7be575d_22.response = .yes :=
  triggered_iff check_59c3e7be575d_22 e
example : tests check_59c3e7be575d_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

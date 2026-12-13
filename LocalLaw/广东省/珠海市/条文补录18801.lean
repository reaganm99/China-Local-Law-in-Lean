import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第五十条（节选）　渔港以及渔港水域的交通安全，由渔业行政管理部门和渔政渔港监督管理机构按照法律、法规的有关规定负责管理。
事项与原文指定办理方
-/
def check_3c4dcfe661fa_50 : Rule :=
  ⟨"渔港以及渔港水域的交通安全，", "由渔业行政管理部门和渔政渔港监督管理机构按照法律、法规的有关规定负责管理", .assignment⟩
theorem rule_3c4dcfe661fa_50 (e : Evidence) :
    applyRule check_3c4dcfe661fa_50 e = result check_3c4dcfe661fa_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3c4dcfe661fa_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3c4dcfe661fa_50.response = .yes :=
  triggered_iff check_3c4dcfe661fa_50 e
example : tests check_3c4dcfe661fa_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

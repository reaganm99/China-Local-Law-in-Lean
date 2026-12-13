import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第二十条（节选）　农村村民建设住房有未经批准、超出批准范围或者采取欺骗手段骗取批准等行为的，依照《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律法规进行处理。
完整前件与适用依据分支
-/
def check_0116f0dbdeb8_20 : Rule :=
  ⟨"农村村民建设住房有未经批准、超出批准范围或者采取欺骗手段骗取批准等行为的", "依照《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律法规进行处理", .referral⟩
theorem rule_0116f0dbdeb8_20 (e : Evidence) :
    applyRule check_0116f0dbdeb8_20 e = result check_0116f0dbdeb8_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0116f0dbdeb8_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0116f0dbdeb8_20.response = .yes :=
  triggered_iff check_0116f0dbdeb8_20 e
example : tests check_0116f0dbdeb8_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

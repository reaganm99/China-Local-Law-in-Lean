import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第二条（节选）　法律法规对自然保护区、风景名胜区、水源保护区、湿地、林地，以及古树名木等另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_82f56865cb01_2 : Rule :=
  ⟨"法律法规对自然保护区、风景名胜区、水源保护区、湿地、林地，以及古树名木等另有规定的", "从其规定", .referral⟩
theorem rule_82f56865cb01_2 (e : Evidence) :
    applyRule check_82f56865cb01_2 e = result check_82f56865cb01_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_82f56865cb01_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_82f56865cb01_2.response = .yes :=
  triggered_iff check_82f56865cb01_2 e
example : tests check_82f56865cb01_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

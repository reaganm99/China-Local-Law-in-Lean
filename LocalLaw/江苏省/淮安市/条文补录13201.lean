import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第三条（节选）　淮安国家历史文化名城保护范围内的不可移动文物、地下文物埋藏区、古树名木、非物质文化遗产等的保护，法律、法规另有规定的，还应当依照其规定执行。
完整前件与应办分支
-/
def check_97295f9ae7d5_3 : Rule :=
  ⟨"淮安国家历史文化名城保护范围内的不可移动文物、地下文物埋藏区、古树名木、非物质文化遗产等的保护，法律、法规另有规定的", "还应当依照其规定执行", .duty⟩
theorem rule_97295f9ae7d5_3 (e : Evidence) :
    applyRule check_97295f9ae7d5_3 e = result check_97295f9ae7d5_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97295f9ae7d5_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97295f9ae7d5_3.response = .yes :=
  triggered_iff check_97295f9ae7d5_3 e
example : tests check_97295f9ae7d5_3 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

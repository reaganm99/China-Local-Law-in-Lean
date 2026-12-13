import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第九条（节选）　在北庭故城遗址建设工程或者作业的，依据《中华人民共和国文物保护法》及相关法律法规执行。
完整前件与适用依据分支
-/
def check_557ac8777303_9 : Rule :=
  ⟨"在北庭故城遗址建设工程或者作业的", "依据《中华人民共和国文物保护法》及相关法律法规执行", .referral⟩
theorem rule_557ac8777303_9 (e : Evidence) :
    applyRule check_557ac8777303_9 e = result check_557ac8777303_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_557ac8777303_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_557ac8777303_9.response = .yes :=
  triggered_iff check_557ac8777303_9 e
example : tests check_557ac8777303_9 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

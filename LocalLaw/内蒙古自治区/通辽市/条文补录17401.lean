import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第十九条（节选）　对违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国防沙治沙法》等有关法律、法规已经作出具体处罚规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_9fc27101db85_19 : Rule :=
  ⟨"对违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国防沙治沙法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .referral⟩
theorem rule_9fc27101db85_19 (e : Evidence) :
    applyRule check_9fc27101db85_19 e = result check_9fc27101db85_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fc27101db85_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fc27101db85_19.response = .yes :=
  triggered_iff check_9fc27101db85_19 e
example : tests check_9fc27101db85_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

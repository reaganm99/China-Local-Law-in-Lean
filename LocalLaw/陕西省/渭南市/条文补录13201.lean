import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第三十八条（节选）　传统村落保护范围内涉及文物、非物质文化遗产、历史建筑、古树名木保护的，依照相关法律、法规执行。
完整前件与适用依据分支
-/
def check_6bd8705c5241_38 : Rule :=
  ⟨"传统村落保护范围内涉及文物、非物质文化遗产、历史建筑、古树名木保护的", "依照相关法律、法规执行", .referral⟩
theorem rule_6bd8705c5241_38 (e : Evidence) :
    applyRule check_6bd8705c5241_38 e = result check_6bd8705c5241_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6bd8705c5241_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6bd8705c5241_38.response = .yes :=
  triggered_iff check_6bd8705c5241_38 e
example : tests check_6bd8705c5241_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第五十二条（节选）　韩城古城保护范围内涉及文物的，按照文物保护有关法律、法规执行。
完整前件与适用依据分支
-/
def check_8710586137b1_52 : Rule :=
  ⟨"韩城古城保护范围内涉及文物的", "按照文物保护有关法律、法规执行", .referral⟩
theorem rule_8710586137b1_52 (e : Evidence) :
    applyRule check_8710586137b1_52 e = result check_8710586137b1_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8710586137b1_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8710586137b1_52.response = .yes :=
  triggered_iff check_8710586137b1_52 e
example : tests check_8710586137b1_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

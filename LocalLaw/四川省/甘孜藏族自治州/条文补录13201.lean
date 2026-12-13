import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第二十七条（节选）　本补充规定未作规定的，按照《四川省河道采砂管理条例》和有关法律法规执行。
完整前件与适用依据分支
-/
def check_6a4b5f84a57c_27 : Rule :=
  ⟨"本补充规定未作规定的", "按照《四川省河道采砂管理条例》和有关法律法规执行", .referral⟩
theorem rule_6a4b5f84a57c_27 (e : Evidence) :
    applyRule check_6a4b5f84a57c_27 e = result check_6a4b5f84a57c_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a4b5f84a57c_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a4b5f84a57c_27.response = .yes :=
  triggered_iff check_6a4b5f84a57c_27 e
example : tests check_6a4b5f84a57c_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第三十四条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定。
完整前件与适用依据分支
-/
def check_87f7cfd59687_34 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已规定法律责任的", "依照其规定", .referral⟩
theorem rule_87f7cfd59687_34 (e : Evidence) :
    applyRule check_87f7cfd59687_34 e = result check_87f7cfd59687_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87f7cfd59687_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87f7cfd59687_34.response = .yes :=
  triggered_iff check_87f7cfd59687_34 e
example : tests check_87f7cfd59687_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

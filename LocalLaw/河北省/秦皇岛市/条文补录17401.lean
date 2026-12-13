import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第二十九条（节选）　违反本条例规定危害电力设施的，《中华人民共和国电力法》《电力设施保护条例》等法律法规就相关违法行为规定了处罚的，按照其规定处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_c52397c7c526_29 : Rule :=
  ⟨"违反本条例规定危害电力设施的，《中华人民共和国电力法》《电力设施保护条例》等法律法规就相关违法行为规定了处罚的", "按照其规定处罚", .referral⟩
theorem rule_c52397c7c526_29 (e : Evidence) :
    applyRule check_c52397c7c526_29 e = result check_c52397c7c526_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c52397c7c526_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c52397c7c526_29.response = .yes :=
  triggered_iff check_c52397c7c526_29 e
example : tests check_c52397c7c526_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

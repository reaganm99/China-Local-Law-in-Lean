import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第三十一条（节选）　大专院校毕业生进入居家养老服务机构、医养结合机构工作的，按照有关规定给予入职奖励和补贴；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e7d352b9b692_31 : Rule :=
  ⟨"大专院校毕业生进入居家养老服务机构、医养结合机构工作的", "按照有关规定给予入职奖励和补贴", .referral⟩
theorem rule_e7d352b9b692_31 (e : Evidence) :
    applyRule check_e7d352b9b692_31 e = result check_e7d352b9b692_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e7d352b9b692_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e7d352b9b692_31.response = .yes :=
  triggered_iff check_e7d352b9b692_31 e
example : tests check_e7d352b9b692_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

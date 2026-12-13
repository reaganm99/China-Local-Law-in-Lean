import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第二十一条（节选）　欠缴税款的纳税人或者其法定代表人在出境前未按照规定结清应纳税款、滞纳金，又不提供担保的，税务机关可以依法通知出入境管理机关阻止其出境。
完整前件与可选分支
-/
def check_7fee84fa050b_21 : Rule :=
  ⟨"欠缴税款的纳税人或者其法定代表人在出境前未按照规定结清应纳税款、滞纳金，又不提供担保的", "税务机关可以依法通知出入境管理机关阻止其出境", .option⟩
theorem rule_7fee84fa050b_21 (e : Evidence) :
    applyRule check_7fee84fa050b_21 e = result check_7fee84fa050b_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fee84fa050b_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fee84fa050b_21.response = .yes :=
  triggered_iff check_7fee84fa050b_21 e
example : tests check_7fee84fa050b_21 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

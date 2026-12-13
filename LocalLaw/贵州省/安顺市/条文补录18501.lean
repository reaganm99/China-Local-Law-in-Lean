import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第五十条（节选）　市人民政府认为应当制定地方性法规但条件尚不成熟的事项，因行政管理迫切需要的，可以先行制定地方政府规章，在实施满两年需要继续实施规章规定的行政措施的，应当向市人民代表大会及其常务委员会提出法规案，制定地方性法规。
按条内指引核对完整前件与应办分支
-/
def check_f014f29b09b3_50 : Rule :=
  ⟨"市人民政府认为应当制定地方性法规但条件尚不成熟的事项，因行政管理迫切需要的，可以先行制定地方政府规章，在实施满两年需要继续实施规章规定的行政措施的", "应当向市人民代表大会及其常务委员会提出法规案，制定地方性法规", .duty⟩
theorem rule_f014f29b09b3_50 (e : Evidence) :
    applyRule check_f014f29b09b3_50 e = result check_f014f29b09b3_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f014f29b09b3_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f014f29b09b3_50.response = .yes :=
  triggered_iff check_f014f29b09b3_50 e
example : tests check_f014f29b09b3_50 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

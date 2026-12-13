import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第四十二条（节选）　省人民代表大会常务委员会不予批准的法规，根据本市实际情况必须制定该法规的，由常务委员会主任会议决定，依据本条例第三章第二节、第三节规定的程序进行修改、审议，通过后再报请省人民代表大会常务委员会批准。
按条内指引核对完整前件与指定办理分支
-/
def check_f5c889cb55a4_42 : Rule :=
  ⟨"省人民代表大会常务委员会不予批准的法规，根据本市实际情况必须制定该法规的", "由常务委员会主任会议决定，依据本条例第三章第二节、第三节规定的程序进行修改、审议，通过后再报请省人民代表大会常务委员会批准", .assignment⟩
theorem rule_f5c889cb55a4_42 (e : Evidence) :
    applyRule check_f5c889cb55a4_42 e = result check_f5c889cb55a4_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f5c889cb55a4_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f5c889cb55a4_42.response = .yes :=
  triggered_iff check_f5c889cb55a4_42 e
example : tests check_f5c889cb55a4_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

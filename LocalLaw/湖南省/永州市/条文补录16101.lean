import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规之间，特别规定与一般规定不一致的，适用特别规定；
分句明示条件·完整前件与适用依据分支
-/
def check_bb2df585d2b3_48 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规之间，特别规定与一般规定不一致的", "适用特别规定", .referral⟩
theorem rule_bb2df585d2b3_48 (e : Evidence) :
    applyRule check_bb2df585d2b3_48 e = result check_bb2df585d2b3_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb2df585d2b3_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb2df585d2b3_48.response = .yes :=
  triggered_iff check_bb2df585d2b3_48 e
example : tests check_bb2df585d2b3_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

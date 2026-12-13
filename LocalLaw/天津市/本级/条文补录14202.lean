import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第六十二条（节选）　补选代表适用本章规定，本章没有规定的，适用本实施细则其他有关规定。
完整前件与适用依据分支
-/
def check_6c08b68ed8d9_62 : Rule :=
  ⟨"补选代表适用本章规定，本章没有规定的", "适用本实施细则其他有关规定", .referral⟩
theorem rule_6c08b68ed8d9_62 (e : Evidence) :
    applyRule check_6c08b68ed8d9_62 e = result check_6c08b68ed8d9_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c08b68ed8d9_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c08b68ed8d9_62.response = .yes :=
  triggered_iff check_6c08b68ed8d9_62 e
example : tests check_6c08b68ed8d9_62 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第三十九条（节选）　违反本条例规定实施不文明行为，当事人主动消除或者减轻危害后果的，可以从轻或者减轻行政处罚。
分句明示条件·完整前件与可选分支
-/
def check_edc6d03ca419_39 : Rule :=
  ⟨"违反本条例规定实施不文明行为，当事人主动消除或者减轻危害后果的", "可以从轻或者减轻行政处罚", .option⟩
theorem rule_edc6d03ca419_39 (e : Evidence) :
    applyRule check_edc6d03ca419_39 e = result check_edc6d03ca419_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edc6d03ca419_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edc6d03ca419_39.response = .yes :=
  triggered_iff check_edc6d03ca419_39 e
example : tests check_edc6d03ca419_39 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

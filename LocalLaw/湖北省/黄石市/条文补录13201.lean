import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第二条（节选）　对已认定为文物的工业遗产的保护，文物保护法律法规另有规定的，按有关规定执行。
完整前件与适用依据分支
-/
def check_50efdab57984_2 : Rule :=
  ⟨"对已认定为文物的工业遗产的保护，文物保护法律法规另有规定的", "按有关规定执行", .referral⟩
theorem rule_50efdab57984_2 (e : Evidence) :
    applyRule check_50efdab57984_2 e = result check_50efdab57984_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50efdab57984_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50efdab57984_2.response = .yes :=
  triggered_iff check_50efdab57984_2 e
example : tests check_50efdab57984_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

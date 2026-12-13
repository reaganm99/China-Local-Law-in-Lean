import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第二十二条（节选）　经处罚后仍未改正的，乡（镇）人民政府可以自行或者委托他人代履行，所需费用由违法行为人承担。
分句明示条件·完整前件与可选分支
-/
def check_d0d36481cb91_22 : Rule :=
  ⟨"经处罚后仍未改正的", "乡（镇）人民政府可以自行或者委托他人代履行，所需费用由违法行为人承担", .option⟩
theorem rule_d0d36481cb91_22 (e : Evidence) :
    applyRule check_d0d36481cb91_22 e = result check_d0d36481cb91_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d0d36481cb91_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d0d36481cb91_22.response = .yes :=
  triggered_iff check_d0d36481cb91_22 e
example : tests check_d0d36481cb91_22 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

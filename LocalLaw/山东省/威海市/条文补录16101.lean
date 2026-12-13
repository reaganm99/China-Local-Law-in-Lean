import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第二十条（节选）　禁止新设探矿权、采矿权，本条例施行前依法设立的探矿权、采矿权期限届满的，不再续期。
分句明示条件·完整前件与排除分支
-/
def check_59c3e7be575d_20 : Rule :=
  ⟨"禁止新设探矿权、采矿权，本条例施行前依法设立的探矿权、采矿权期限届满的", "不再续期", .exclusion⟩
theorem rule_59c3e7be575d_20 (e : Evidence) :
    applyRule check_59c3e7be575d_20 e = result check_59c3e7be575d_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59c3e7be575d_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59c3e7be575d_20.response = .yes :=
  triggered_iff check_59c3e7be575d_20 e
example : tests check_59c3e7be575d_20 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第十二条（节选）　违反本条第一款第二项规定，乘坐电梯时跳跃、打闹或者击打电梯的，电梯所有人、使用人或者电梯安全管理人员应当进行劝阻；
分句明示条件·完整前件与应办分支
-/
def check_7605d4e0e6dc_12 : Rule :=
  ⟨"违反本条第一款第二项规定，乘坐电梯时跳跃、打闹或者击打电梯的", "电梯所有人、使用人或者电梯安全管理人员应当进行劝阻", .duty⟩
theorem rule_7605d4e0e6dc_12 (e : Evidence) :
    applyRule check_7605d4e0e6dc_12 e = result check_7605d4e0e6dc_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7605d4e0e6dc_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7605d4e0e6dc_12.response = .yes :=
  triggered_iff check_7605d4e0e6dc_12 e
example : tests check_7605d4e0e6dc_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

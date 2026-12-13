import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第八条（节选）　既没有代管人也没有使用人的，由建筑所在地街道办事处或乡（镇）人民政府指定代管人。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_bad13381ab3a_8 : Rule :=
  ⟨"既没有代管人也没有使用人的", "由建筑所在地街道办事处或乡（镇）人民政府指定代管人", .assignment⟩
theorem rule_bad13381ab3a_8 (e : Evidence) :
    applyRule check_bad13381ab3a_8 e = result check_bad13381ab3a_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bad13381ab3a_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bad13381ab3a_8.response = .yes :=
  triggered_iff check_bad13381ab3a_8 e
example : tests check_bad13381ab3a_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

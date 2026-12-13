import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第二十一条（节选）　传统建筑有灭失危险，所有权人或者使用权人不具备维护修缮能力的，由传统村落所在地镇人民政府、街道办事处组织抢救修缮。
分句明示条件·完整前件与指定办理分支
-/
def check_0d3a89d2005b_21 : Rule :=
  ⟨"传统建筑有灭失危险，所有权人或者使用权人不具备维护修缮能力的", "由传统村落所在地镇人民政府、街道办事处组织抢救修缮", .assignment⟩
theorem rule_0d3a89d2005b_21 (e : Evidence) :
    applyRule check_0d3a89d2005b_21 e = result check_0d3a89d2005b_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0d3a89d2005b_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0d3a89d2005b_21.response = .yes :=
  triggered_iff check_0d3a89d2005b_21 e
example : tests check_0d3a89d2005b_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

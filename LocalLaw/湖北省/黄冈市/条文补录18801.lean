import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第十六条（节选）　禁养区和限养区的范围，由市、县（市）人民政府划定并向社会公布；
事项与原文指定办理方
-/
def check_32969c8180e7_16 : Rule :=
  ⟨"禁养区和限养区的范围，", "由市、县（市）人民政府划定并向社会公布", .assignment⟩
theorem rule_32969c8180e7_16 (e : Evidence) :
    applyRule check_32969c8180e7_16 e = result check_32969c8180e7_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32969c8180e7_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32969c8180e7_16.response = .yes :=
  triggered_iff check_32969c8180e7_16 e
example : tests check_32969c8180e7_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第十一条（节选）　重点管理区由市公安机关划定并向社会公布。
事项与原文指定办理方
-/
def check_d62ee5de5ed7_11 : Rule :=
  ⟨"重点管理区", "由市公安机关划定并向社会公布", .assignment⟩
theorem rule_d62ee5de5ed7_11 (e : Evidence) :
    applyRule check_d62ee5de5ed7_11 e = result check_d62ee5de5ed7_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d62ee5de5ed7_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d62ee5de5ed7_11.response = .yes :=
  triggered_iff check_d62ee5de5ed7_11 e
example : tests check_d62ee5de5ed7_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第十五条（节选）　禁养犬只名录由市公安机关会同市农业农村部门确定，并向社会公布。
事项与原文指定办理方
-/
def check_d62ee5de5ed7_15 : Rule :=
  ⟨"禁养犬只名录", "由市公安机关会同市农业农村部门确定，并向社会公布", .assignment⟩
theorem rule_d62ee5de5ed7_15 (e : Evidence) :
    applyRule check_d62ee5de5ed7_15 e = result check_d62ee5de5ed7_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d62ee5de5ed7_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d62ee5de5ed7_15.response = .yes :=
  triggered_iff check_d62ee5de5ed7_15 e
example : tests check_d62ee5de5ed7_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

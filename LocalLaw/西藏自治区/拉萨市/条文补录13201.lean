import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第十九条（节选）　修改地方性法规的，还应当提交修改前后的对照文本。
完整前件与应办分支
-/
def check_44fe35306cd6_19 : Rule :=
  ⟨"修改地方性法规的", "还应当提交修改前后的对照文本", .duty⟩
theorem rule_44fe35306cd6_19 (e : Evidence) :
    applyRule check_44fe35306cd6_19 e = result check_44fe35306cd6_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44fe35306cd6_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44fe35306cd6_19.response = .yes :=
  triggered_iff check_44fe35306cd6_19 e
example : tests check_44fe35306cd6_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

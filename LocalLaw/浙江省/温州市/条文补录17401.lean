import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第五十一条（节选）　合作运营的，由相关方按照合作协议承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c206b574bfef_51 : Rule :=
  ⟨"合作运营的", "由相关方按照合作协议承担", .assignment⟩
theorem rule_c206b574bfef_51 (e : Evidence) :
    applyRule check_c206b574bfef_51 e = result check_c206b574bfef_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c206b574bfef_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c206b574bfef_51.response = .yes :=
  triggered_iff check_c206b574bfef_51 e
example : tests check_c206b574bfef_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第十二条（节选）　无法避让的，有关单位应当按照市城市园林绿化行政主管部门的要求采取保护措施。
完整前件与应办分支
-/
def check_ea376b4fdee0_12 : Rule :=
  ⟨"无法避让的", "有关单位应当按照市城市园林绿化行政主管部门的要求采取保护措施", .duty⟩
theorem rule_ea376b4fdee0_12 (e : Evidence) :
    applyRule check_ea376b4fdee0_12 e = result check_ea376b4fdee0_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea376b4fdee0_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea376b4fdee0_12.response = .yes :=
  triggered_iff check_ea376b4fdee0_12 e
example : tests check_ea376b4fdee0_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第二十八条（节选）　对于所有人或者责任人不明的沉没物、漂浮物，以及责任人不明的海上油污等安全隐患清除作业所产生的费用，由市、区（县级市）人民政府统筹解决。
事项与原文指定办理方
-/
def check_8fc48d1f0467_28 : Rule :=
  ⟨"对于所有人或者责任人不明的沉没物、漂浮物，以及责任人不明的海上油污等安全隐患清除作业所产生的费用，", "由市、区（县级市）人民政府统筹解决", .assignment⟩
theorem rule_8fc48d1f0467_28 (e : Evidence) :
    applyRule check_8fc48d1f0467_28 e = result check_8fc48d1f0467_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fc48d1f0467_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fc48d1f0467_28.response = .yes :=
  triggered_iff check_8fc48d1f0467_28 e
example : tests check_8fc48d1f0467_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四十二条（节选）　已由城镇管理主管部门行使行政处罚权的，原行政管理部门应当做好日常监督管理工作，对巡查中发现以及群众投诉举报的违法行为及时受理并核查。
分句明示条件·完整前件与应办分支
-/
def check_0a398d4df8c8_42 : Rule :=
  ⟨"已由城镇管理主管部门行使行政处罚权的", "原行政管理部门应当做好日常监督管理工作，对巡查中发现以及群众投诉举报的违法行为及时受理并核查", .duty⟩
theorem rule_0a398d4df8c8_42 (e : Evidence) :
    applyRule check_0a398d4df8c8_42 e = result check_0a398d4df8c8_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a398d4df8c8_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a398d4df8c8_42.response = .yes :=
  triggered_iff check_0a398d4df8c8_42 e
example : tests check_0a398d4df8c8_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

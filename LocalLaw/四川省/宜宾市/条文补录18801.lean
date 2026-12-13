import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第二十二条（节选）　城市道路上的电动自行车停放区域由公安机关交通管理部门会同城市管理部门根据道路条件、交通状况和停放需求，统一设置。
事项与原文指定办理方
-/
def check_9c7c73fd3ca0_22 : Rule :=
  ⟨"城市道路上的电动自行车停放区域", "由公安机关交通管理部门会同城市管理部门根据道路条件、交通状况和停放需求，统一设置", .assignment⟩
theorem rule_9c7c73fd3ca0_22 (e : Evidence) :
    applyRule check_9c7c73fd3ca0_22 e = result check_9c7c73fd3ca0_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c7c73fd3ca0_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c7c73fd3ca0_22.response = .yes :=
  triggered_iff check_9c7c73fd3ca0_22 e
example : tests check_9c7c73fd3ca0_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

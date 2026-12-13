import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第十二条（节选）　城市道路交通安全设施未移交或者移交后仍在质量保修期内的，由建设单位负责管理和维护。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_946462194ae8_12 : Rule :=
  ⟨"城市道路交通安全设施未移交或者移交后仍在质量保修期内的", "由建设单位负责管理和维护", .assignment⟩
theorem rule_946462194ae8_12 (e : Evidence) :
    applyRule check_946462194ae8_12 e = result check_946462194ae8_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_946462194ae8_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_946462194ae8_12.response = .yes :=
  triggered_iff check_946462194ae8_12 e
example : tests check_946462194ae8_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第十九条（节选）　在不影响交通安全以及行人车辆通行的情况下，由城市管理部门会同公安机关交通管理部门按照有关规定,在城市道路范围内设置道路停车泊位。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_946462194ae8_19 : Rule :=
  ⟨"在不影响交通安全以及行人车辆通行的情况下", "由城市管理部门会同公安机关交通管理部门按照有关规定,在城市道路范围内设置道路停车泊位", .assignment⟩
theorem rule_946462194ae8_19 (e : Evidence) :
    applyRule check_946462194ae8_19 e = result check_946462194ae8_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_946462194ae8_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_946462194ae8_19.response = .yes :=
  triggered_iff check_946462194ae8_19 e
example : tests check_946462194ae8_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

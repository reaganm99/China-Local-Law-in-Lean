import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第十二条（节选）　公安机关交通管理部门对申请备案登记的电动摩托车，其所有人提交车辆存在明显安全隐患或者提供虚假证明的，不予备案登记。
分句明示条件·完整前件与排除分支
-/
def check_a1ac5bac45f4_12 : Rule :=
  ⟨"公安机关交通管理部门对申请备案登记的电动摩托车，其所有人提交车辆存在明显安全隐患或者提供虚假证明的", "不予备案登记", .exclusion⟩
theorem rule_a1ac5bac45f4_12 (e : Evidence) :
    applyRule check_a1ac5bac45f4_12 e = result check_a1ac5bac45f4_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1ac5bac45f4_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1ac5bac45f4_12.response = .yes :=
  triggered_iff check_a1ac5bac45f4_12 e
example : tests check_a1ac5bac45f4_12 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第十七条（节选）　环卫、快递等专用电动三轮车确需加装载物车厢的，应当按照市人民政府公安机关交通管理部门与相关主管部门共同确定的外形尺寸、箱体颜色等标准进行统一加装，经查验合格后，方可申请办理登记。
分句明示条件·完整前件与应办分支
-/
def check_a1ac5bac45f4_17 : Rule :=
  ⟨"环卫、快递等专用电动三轮车确需加装载物车厢的", "应当按照市人民政府公安机关交通管理部门与相关主管部门共同确定的外形尺寸、箱体颜色等标准进行统一加装，经查验合格后，方可申请办理登记", .duty⟩
theorem rule_a1ac5bac45f4_17 (e : Evidence) :
    applyRule check_a1ac5bac45f4_17 e = result check_a1ac5bac45f4_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1ac5bac45f4_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1ac5bac45f4_17.response = .yes :=
  triggered_iff check_a1ac5bac45f4_17 e
example : tests check_a1ac5bac45f4_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

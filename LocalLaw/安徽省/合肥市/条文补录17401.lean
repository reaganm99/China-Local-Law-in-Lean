import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第二十八条（节选）　逾期不改正的，由三河镇人民政府强制清除。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_bc246a44de47_28 : Rule :=
  ⟨"逾期不改正的", "由三河镇人民政府强制清除", .assignment⟩
theorem rule_bc246a44de47_28 (e : Evidence) :
    applyRule check_bc246a44de47_28 e = result check_bc246a44de47_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc246a44de47_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc246a44de47_28.response = .yes :=
  triggered_iff check_bc246a44de47_28 e
example : tests check_bc246a44de47_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第二十七条（节选）　不配备驾驶人的，由公安机关交通管理部门依法对车辆所有人、管理人进行处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_58d4255729b2_27 : Rule :=
  ⟨"不配备驾驶人的", "由公安机关交通管理部门依法对车辆所有人、管理人进行处理", .assignment⟩
theorem rule_58d4255729b2_27 (e : Evidence) :
    applyRule check_58d4255729b2_27 e = result check_58d4255729b2_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_58d4255729b2_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_58d4255729b2_27.response = .yes :=
  triggered_iff check_58d4255729b2_27 e
example : tests check_58d4255729b2_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

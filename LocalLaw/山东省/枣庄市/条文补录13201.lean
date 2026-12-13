import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第二十五条（节选）　因国土空间规划调整或者城市建设造成农村城市化、公路街道化的，由有关区（市）交通运输主管部门、镇人民政府与城市道路管理部门协商后，将相应路段移交城市道路管理部门管理。
完整前件与指定办理分支
-/
def check_896bd4a8338d_25 : Rule :=
  ⟨"因国土空间规划调整或者城市建设造成农村城市化、公路街道化的", "由有关区（市）交通运输主管部门、镇人民政府与城市道路管理部门协商后，将相应路段移交城市道路管理部门管理", .assignment⟩
theorem rule_896bd4a8338d_25 (e : Evidence) :
    applyRule check_896bd4a8338d_25 e = result check_896bd4a8338d_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_896bd4a8338d_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_896bd4a8338d_25.response = .yes :=
  triggered_iff check_896bd4a8338d_25 e
example : tests check_896bd4a8338d_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

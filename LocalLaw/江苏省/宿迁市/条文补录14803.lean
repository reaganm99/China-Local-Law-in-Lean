import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第十二条（节选）　业主对筹备组成员有异议的，由街道办事处（乡镇人民政府）协调解决。
完整前件与指定办理分支
-/
def check_9df7081475d8_12 : Rule :=
  ⟨"业主对筹备组成员有异议的", "由街道办事处（乡镇人民政府）协调解决", .assignment⟩
theorem rule_9df7081475d8_12 (e : Evidence) :
    applyRule check_9df7081475d8_12 e = result check_9df7081475d8_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9df7081475d8_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9df7081475d8_12.response = .yes :=
  triggered_iff check_9df7081475d8_12 e
example : tests check_9df7081475d8_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第二十条（节选）　对携犬进入作出限制的，应当规范设置禁入标识或者说明。
完整前件与应办分支
-/
def check_c80d78761488_20 : Rule :=
  ⟨"对携犬进入作出限制的", "应当规范设置禁入标识或者说明", .duty⟩
theorem rule_c80d78761488_20 (e : Evidence) :
    applyRule check_c80d78761488_20 e = result check_c80d78761488_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c80d78761488_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c80d78761488_20.response = .yes :=
  triggered_iff check_c80d78761488_20 e
example : tests check_c80d78761488_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第二十八条（节选）　违反本规定，被责令补种树木的，应当按照林业行政主管部门确定的数量、树种和指定的地点补种，并确保成活。
完整前件与应办分支
-/
def check_bba5986f57b5_28 : Rule :=
  ⟨"违反本规定，被责令补种树木的", "应当按照林业行政主管部门确定的数量、树种和指定的地点补种，并确保成活", .duty⟩
theorem rule_bba5986f57b5_28 (e : Evidence) :
    applyRule check_bba5986f57b5_28 e = result check_bba5986f57b5_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bba5986f57b5_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bba5986f57b5_28.response = .yes :=
  triggered_iff check_bba5986f57b5_28 e
example : tests check_bba5986f57b5_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第十二条（节选）　违反用水、用电及用气规定的，由油区管理部门配合相关部门予以查处。
完整前件与指定办理分支
-/
def check_cf3ea7570375_12 : Rule :=
  ⟨"违反用水、用电及用气规定的", "由油区管理部门配合相关部门予以查处", .assignment⟩
theorem rule_cf3ea7570375_12 (e : Evidence) :
    applyRule check_cf3ea7570375_12 e = result check_cf3ea7570375_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf3ea7570375_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf3ea7570375_12.response = .yes :=
  triggered_iff check_cf3ea7570375_12 e
example : tests check_cf3ea7570375_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

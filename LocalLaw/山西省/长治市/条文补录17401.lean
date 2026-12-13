import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第二十八条（节选）　采取划拨方式供地设立的中小学校、幼儿园终止办学（园）的，经教育部门确认不再用于教育时，由规划和自然资源部门依法收回国有土地使用权。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0262f14c67f1_28 : Rule :=
  ⟨"采取划拨方式供地设立的中小学校、幼儿园终止办学（园）的，经教育部门确认不再用于教育时", "由规划和自然资源部门依法收回国有土地使用权", .assignment⟩
theorem rule_0262f14c67f1_28 (e : Evidence) :
    applyRule check_0262f14c67f1_28 e = result check_0262f14c67f1_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0262f14c67f1_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0262f14c67f1_28.response = .yes :=
  triggered_iff check_0262f14c67f1_28 e
example : tests check_0262f14c67f1_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第三十七条（节选）　违反本条例第十条规定，单位不符合养犬条件擅自饲养犬只的，由公安机关予以警告，并责令改正；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9dc1ad2a1490_37 : Rule :=
  ⟨"违反本条例第十条规定，单位不符合养犬条件擅自饲养犬只的", "由公安机关予以警告，并责令改正", .assignment⟩
theorem rule_9dc1ad2a1490_37 (e : Evidence) :
    applyRule check_9dc1ad2a1490_37 e = result check_9dc1ad2a1490_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dc1ad2a1490_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dc1ad2a1490_37.response = .yes :=
  triggered_iff check_9dc1ad2a1490_37 e
example : tests check_9dc1ad2a1490_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第十二条（节选）　森林草原防火期内，在森林草原防火区内野外焚烧祭祀用品的，由林业和草原行政管理部门责令停止违法行为，依据有关法律法规处理。
分句明示条件·完整前件与指定办理分支
-/
def check_9d5192c0df9d_12 : Rule :=
  ⟨"森林草原防火期内，在森林草原防火区内野外焚烧祭祀用品的", "由林业和草原行政管理部门责令停止违法行为，依据有关法律法规处理", .assignment⟩
theorem rule_9d5192c0df9d_12 (e : Evidence) :
    applyRule check_9d5192c0df9d_12 e = result check_9d5192c0df9d_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d5192c0df9d_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d5192c0df9d_12.response = .yes :=
  triggered_iff check_9d5192c0df9d_12 e
example : tests check_9d5192c0df9d_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文节选
第十五条（节选）　对行政执法人员和劝阻不文明行为的公民进行威胁、侮辱、殴打的，由公安机关依法依规处理。
分句明示条件·完整前件与指定办理分支
-/
def check_f006f1565eb7_15 : Rule :=
  ⟨"对行政执法人员和劝阻不文明行为的公民进行威胁、侮辱、殴打的", "由公安机关依法依规处理", .assignment⟩
theorem rule_f006f1565eb7_15 (e : Evidence) :
    applyRule check_f006f1565eb7_15 e = result check_f006f1565eb7_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f006f1565eb7_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f006f1565eb7_15.response = .yes :=
  triggered_iff check_f006f1565eb7_15 e
example : tests check_f006f1565eb7_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

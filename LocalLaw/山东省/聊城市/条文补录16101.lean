import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第四十四条（节选）　违反本条例规定，威胁、侮辱、殴打劝阻人、举报人的，由公安机关依据相关法律法规进行处理。
分句明示条件·完整前件与指定办理分支
-/
def check_fe26c23acc48_44 : Rule :=
  ⟨"违反本条例规定，威胁、侮辱、殴打劝阻人、举报人的", "由公安机关依据相关法律法规进行处理", .assignment⟩
theorem rule_fe26c23acc48_44 (e : Evidence) :
    applyRule check_fe26c23acc48_44 e = result check_fe26c23acc48_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe26c23acc48_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe26c23acc48_44.response = .yes :=
  triggered_iff check_fe26c23acc48_44 e
example : tests check_fe26c23acc48_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

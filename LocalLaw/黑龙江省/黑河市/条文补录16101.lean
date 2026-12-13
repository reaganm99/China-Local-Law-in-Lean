import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第三十八条（节选）　对劝阻不文明行为的公民进行威胁、侮辱、殴打的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_b6d9d8eb846f_38 : Rule :=
  ⟨"对劝阻不文明行为的公民进行威胁、侮辱、殴打的", "由公安机关依法处理", .assignment⟩
theorem rule_b6d9d8eb846f_38 (e : Evidence) :
    applyRule check_b6d9d8eb846f_38 e = result check_b6d9d8eb846f_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b6d9d8eb846f_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b6d9d8eb846f_38.response = .yes :=
  triggered_iff check_b6d9d8eb846f_38 e
example : tests check_b6d9d8eb846f_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

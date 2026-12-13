import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第十一条（节选）　已经建成公共排污管网的，应当将污水接入排污管网处理排放。
完整前件与应办分支
-/
def check_1b92b0c33d88_11 : Rule :=
  ⟨"已经建成公共排污管网的", "应当将污水接入排污管网处理排放", .duty⟩
theorem rule_1b92b0c33d88_11 (e : Evidence) :
    applyRule check_1b92b0c33d88_11 e = result check_1b92b0c33d88_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b92b0c33d88_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b92b0c33d88_11.response = .yes :=
  triggered_iff check_1b92b0c33d88_11 e
example : tests check_1b92b0c33d88_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

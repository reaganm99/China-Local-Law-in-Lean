import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第十条（节选）　村级河（湖）长不履行义务或者履行义务不当的，乡（镇）人民政府或者街道办事处可以另行选用。
完整前件与可选分支
-/
def check_8ed7f38ad01a_10 : Rule :=
  ⟨"村级河（湖）长不履行义务或者履行义务不当的", "乡（镇）人民政府或者街道办事处可以另行选用", .option⟩
theorem rule_8ed7f38ad01a_10 (e : Evidence) :
    applyRule check_8ed7f38ad01a_10 e = result check_8ed7f38ad01a_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ed7f38ad01a_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ed7f38ad01a_10.response = .yes :=
  triggered_iff check_8ed7f38ad01a_10 e
example : tests check_8ed7f38ad01a_10 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

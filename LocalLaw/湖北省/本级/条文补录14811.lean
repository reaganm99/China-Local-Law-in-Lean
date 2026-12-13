import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第六条（节选）　以单位名义组织或者参加集会、游行、示威的，还必须在向主管机关递交书面申请书时，提交经本单位负责人签署同意意见并加盖单位公章的证明。
完整前件与应办分支
-/
def check_f5ce9bba9c43_6 : Rule :=
  ⟨"以单位名义组织或者参加集会、游行、示威的", "还必须在向主管机关递交书面申请书时，提交经本单位负责人签署同意意见并加盖单位公章的证明", .duty⟩
theorem rule_f5ce9bba9c43_6 (e : Evidence) :
    applyRule check_f5ce9bba9c43_6 e = result check_f5ce9bba9c43_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f5ce9bba9c43_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f5ce9bba9c43_6.response = .yes :=
  triggered_iff check_f5ce9bba9c43_6 e
example : tests check_f5ce9bba9c43_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第十一条（节选）　申请人填写申请表确有困难的，由法律援助机构工作人员或者转交申请的机关、单位工作人员代为填写。
完整前件与指定办理分支
-/
def check_0b01b1ab2899_11 : Rule :=
  ⟨"申请人填写申请表确有困难的", "由法律援助机构工作人员或者转交申请的机关、单位工作人员代为填写", .assignment⟩
theorem rule_0b01b1ab2899_11 (e : Evidence) :
    applyRule check_0b01b1ab2899_11 e = result check_0b01b1ab2899_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b01b1ab2899_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b01b1ab2899_11.response = .yes :=
  triggered_iff check_0b01b1ab2899_11 e
example : tests check_0b01b1ab2899_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

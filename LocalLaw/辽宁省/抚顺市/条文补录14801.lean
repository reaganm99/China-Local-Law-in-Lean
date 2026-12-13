import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第十一条（节选）　有条件共享和不予共享的，应当依据法律、法规或者符合国家有关规定。
完整前件与应办分支
-/
def check_8ba5de0378f8_11 : Rule :=
  ⟨"有条件共享和不予共享的", "应当依据法律、法规或者符合国家有关规定", .duty⟩
theorem rule_8ba5de0378f8_11 (e : Evidence) :
    applyRule check_8ba5de0378f8_11 e = result check_8ba5de0378f8_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ba5de0378f8_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ba5de0378f8_11.response = .yes :=
  triggered_iff check_8ba5de0378f8_11 e
example : tests check_8ba5de0378f8_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

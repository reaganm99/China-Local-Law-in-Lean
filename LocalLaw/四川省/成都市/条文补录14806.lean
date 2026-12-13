import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第二十七条（节选）　因客观条件限制无法设置集中停放场所的，应当根据需要划出安全区域，设置相对集中的非机动车临时停放点。
完整前件与应办分支
-/
def check_096caa27ca8f_27 : Rule :=
  ⟨"因客观条件限制无法设置集中停放场所的", "应当根据需要划出安全区域，设置相对集中的非机动车临时停放点", .duty⟩
theorem rule_096caa27ca8f_27 (e : Evidence) :
    applyRule check_096caa27ca8f_27 e = result check_096caa27ca8f_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_096caa27ca8f_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_096caa27ca8f_27.response = .yes :=
  triggered_iff check_096caa27ca8f_27 e
example : tests check_096caa27ca8f_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

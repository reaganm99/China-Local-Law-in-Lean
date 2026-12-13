import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文节选
第八条（节选）　其他需要举办焰火晚会以及大型焰火燃放活动的，主办单位应当按照分级管理的规定，依法向公安机关提出申请，经许可后按照焰火燃放安全规程和燃放作业方案进行燃放作业。
分句明示条件·完整前件与应办分支
-/
def check_7226f18ca2a7_8 : Rule :=
  ⟨"其他需要举办焰火晚会以及大型焰火燃放活动的", "主办单位应当按照分级管理的规定，依法向公安机关提出申请，经许可后按照焰火燃放安全规程和燃放作业方案进行燃放作业", .duty⟩
theorem rule_7226f18ca2a7_8 (e : Evidence) :
    applyRule check_7226f18ca2a7_8 e = result check_7226f18ca2a7_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7226f18ca2a7_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7226f18ca2a7_8.response = .yes :=
  triggered_iff check_7226f18ca2a7_8 e
example : tests check_7226f18ca2a7_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

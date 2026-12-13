import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第三十八条（节选）　省内有关规定与本条例相抵触的，按本条例执行。
完整前件与适用依据分支
-/
def check_65e679f0a48d_38 : Rule :=
  ⟨"省内有关规定与本条例相抵触的", "按本条例执行", .referral⟩
theorem rule_65e679f0a48d_38 (e : Evidence) :
    applyRule check_65e679f0a48d_38 e = result check_65e679f0a48d_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65e679f0a48d_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65e679f0a48d_38.response = .yes :=
  triggered_iff check_65e679f0a48d_38 e
example : tests check_65e679f0a48d_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

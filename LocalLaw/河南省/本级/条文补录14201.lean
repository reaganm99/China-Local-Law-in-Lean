import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第六十二条（节选）　省内过去有关矿产资源管理的规定，凡与本办法抵触的，按本办法执行。
完整前件与适用依据分支
-/
def check_82a48a07c49f_62 : Rule :=
  ⟨"省内过去有关矿产资源管理的规定，凡与本办法抵触的", "按本办法执行", .referral⟩
theorem rule_82a48a07c49f_62 (e : Evidence) :
    applyRule check_82a48a07c49f_62 e = result check_82a48a07c49f_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_82a48a07c49f_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_82a48a07c49f_62.response = .yes :=
  triggered_iff check_82a48a07c49f_62 e
example : tests check_82a48a07c49f_62 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

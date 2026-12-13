import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第十五条（节选）　公民申请法律援助的事项属于非诉讼法律事务的，向有权处理机关所在地、申请人住所地或者事项发生地的法律援助机构提出。
完整前件与行权分支
-/
def check_6e07009da71d_15 : Rule :=
  ⟨"公民申请法律援助的事项属于非诉讼法律事务的", "向有权处理机关所在地、申请人住所地或者事项发生地的法律援助机构提出", .right⟩
theorem rule_6e07009da71d_15 (e : Evidence) :
    applyRule check_6e07009da71d_15 e = result check_6e07009da71d_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6e07009da71d_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6e07009da71d_15.response = .yes :=
  triggered_iff check_6e07009da71d_15 e
example : tests check_6e07009da71d_15 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

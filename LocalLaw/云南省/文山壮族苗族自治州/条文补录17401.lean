import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第三十一条（节选）　情节严重的，可以处以500元以上3000元以下罚款；
条件或办理时点对应的完整前件与可选分支
-/
def check_9f296c1890c0_31 : Rule :=
  ⟨"情节严重的", "可以处以500元以上3000元以下罚款", .option⟩
theorem rule_9f296c1890c0_31 (e : Evidence) :
    applyRule check_9f296c1890c0_31 e = result check_9f296c1890c0_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f296c1890c0_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f296c1890c0_31.response = .yes :=
  triggered_iff check_9f296c1890c0_31 e
example : tests check_9f296c1890c0_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

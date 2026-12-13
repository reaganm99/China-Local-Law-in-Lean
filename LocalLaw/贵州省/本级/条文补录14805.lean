import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第十六条（节选）　提供格式条款的一方未履行提示或者说明义务，致使对方没有注意或者理解与其有重大利害关系的条款的，对方可以主张该条款不成为合同的内容。
完整前件与可选分支
-/
def check_a9fce0a19e17_16 : Rule :=
  ⟨"提供格式条款的一方未履行提示或者说明义务，致使对方没有注意或者理解与其有重大利害关系的条款的", "对方可以主张该条款不成为合同的内容", .option⟩
theorem rule_a9fce0a19e17_16 (e : Evidence) :
    applyRule check_a9fce0a19e17_16 e = result check_a9fce0a19e17_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9fce0a19e17_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9fce0a19e17_16.response = .yes :=
  triggered_iff check_a9fce0a19e17_16 e
example : tests check_a9fce0a19e17_16 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第十八条（节选）　因用户的原因不能按照通知或者约定时间入户检查的，燃气经营者与用户应当另行约定入户检查时间。
完整前件与应办分支
-/
def check_fd9490a6d090_18 : Rule :=
  ⟨"因用户的原因不能按照通知或者约定时间入户检查的", "燃气经营者与用户应当另行约定入户检查时间", .duty⟩
theorem rule_fd9490a6d090_18 (e : Evidence) :
    applyRule check_fd9490a6d090_18 e = result check_fd9490a6d090_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd9490a6d090_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd9490a6d090_18.response = .yes :=
  triggered_iff check_fd9490a6d090_18 e
example : tests check_fd9490a6d090_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

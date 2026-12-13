import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第十八条（节选）　列入保护名录的民间传世铜鼓因转让、赠与、交换等变更所有权人的，原所有权人应当持双方身份证明、协议和原收藏证书等材料，到县（区）人民政府文化行政部门办理变更手续。
完整前件与应办分支
-/
def check_f16056c8603f_18 : Rule :=
  ⟨"列入保护名录的民间传世铜鼓因转让、赠与、交换等变更所有权人的", "原所有权人应当持双方身份证明、协议和原收藏证书等材料，到县（区）人民政府文化行政部门办理变更手续", .duty⟩
theorem rule_f16056c8603f_18 (e : Evidence) :
    applyRule check_f16056c8603f_18 e = result check_f16056c8603f_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f16056c8603f_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f16056c8603f_18.response = .yes :=
  triggered_iff check_f16056c8603f_18 e
example : tests check_f16056c8603f_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第十六条（节选）　因区划调整，城乡建设或者自然变化等原因不能续存的地名，由审批机关按照审批权限和程序销名。
事项与原文指定办理方
-/
def check_0397479e945d_16 : Rule :=
  ⟨"因区划调整，城乡建设或者自然变化等原因不能续存的地名，", "由审批机关按照审批权限和程序销名", .assignment⟩
theorem rule_0397479e945d_16 (e : Evidence) :
    applyRule check_0397479e945d_16 e = result check_0397479e945d_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0397479e945d_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0397479e945d_16.response = .yes :=
  triggered_iff check_0397479e945d_16 e
example : tests check_0397479e945d_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

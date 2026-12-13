import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第三十条（节选）　当事人逾期不履行，经催告仍不履行的，由城市管理部门拖移到指定场所。
完整前件与指定办理分支
-/
def check_6771ebc2688f_30 : Rule :=
  ⟨"当事人逾期不履行，经催告仍不履行的", "由城市管理部门拖移到指定场所", .assignment⟩
theorem rule_6771ebc2688f_30 (e : Evidence) :
    applyRule check_6771ebc2688f_30 e = result check_6771ebc2688f_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6771ebc2688f_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6771ebc2688f_30.response = .yes :=
  triggered_iff check_6771ebc2688f_30 e
example : tests check_6771ebc2688f_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第十一条（节选）　因特殊情况确需调整变动的，必须报经原审批部门批准。
完整前件与应办分支
-/
def check_57f5748c07d4_11 : Rule :=
  ⟨"因特殊情况确需调整变动的", "必须报经原审批部门批准", .duty⟩
theorem rule_57f5748c07d4_11 (e : Evidence) :
    applyRule check_57f5748c07d4_11 e = result check_57f5748c07d4_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57f5748c07d4_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57f5748c07d4_11.response = .yes :=
  triggered_iff check_57f5748c07d4_11 e
example : tests check_57f5748c07d4_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

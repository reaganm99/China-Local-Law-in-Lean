import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第十一条（节选）　民宿经营者向经营场所所在地的县（市）市场监督管理部门提出注册登记和经营许可“证照联办”申请，相关部门分类登记，完成审批后，由市场监督管理部门“证照联办”综合受理窗口统一发放证照。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_524ed0691548_11 : Rule :=
  ⟨"民宿经营者向经营场所所在地的县（市）市场监督管理部门提出注册登记和经营许可“证照联办”申请，相关部门分类登记，完成审批后", "由市场监督管理部门“证照联办”综合受理窗口统一发放证照", .assignment⟩
theorem rule_524ed0691548_11 (e : Evidence) :
    applyRule check_524ed0691548_11 e = result check_524ed0691548_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_524ed0691548_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_524ed0691548_11.response = .yes :=
  triggered_iff check_524ed0691548_11 e
example : tests check_524ed0691548_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

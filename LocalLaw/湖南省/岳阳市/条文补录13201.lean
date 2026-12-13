import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第四十条（节选）　相关部门及其工作人员在文明行为促进工作中不履行、不正确履行职责行为的，由相应主管机关按照规定予以处理。
完整前件与指定办理分支
-/
def check_b11a3c6d4e53_40 : Rule :=
  ⟨"相关部门及其工作人员在文明行为促进工作中不履行、不正确履行职责行为的", "由相应主管机关按照规定予以处理", .assignment⟩
theorem rule_b11a3c6d4e53_40 (e : Evidence) :
    applyRule check_b11a3c6d4e53_40 e = result check_b11a3c6d4e53_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b11a3c6d4e53_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b11a3c6d4e53_40.response = .yes :=
  triggered_iff check_b11a3c6d4e53_40 e
example : tests check_b11a3c6d4e53_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

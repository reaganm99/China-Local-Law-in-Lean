import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第四十七条（节选）　根据本条例规定的实施行政处罚的，具体实施行政处罚的主体，由市人民政府按照职能部门职责分工确定。
事项与原文指定办理方
-/
def check_8714938a5e45_47 : Rule :=
  ⟨"根据本条例规定的实施行政处罚的，具体实施行政处罚的主体，", "由市人民政府按照职能部门职责分工确定", .assignment⟩
theorem rule_8714938a5e45_47 (e : Evidence) :
    applyRule check_8714938a5e45_47 e = result check_8714938a5e45_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8714938a5e45_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8714938a5e45_47.response = .yes :=
  triggered_iff check_8714938a5e45_47 e
example : tests check_8714938a5e45_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第四十四条（节选）　违反本条例第十五条至第二十一条规定以及实施本条例第二十二条规定的重点治理的不文明行为的，法律、法规有行政处罚规定的，由相关行政执法部门在各自职责范围内，依法予以处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_da58e444018b_44 : Rule :=
  ⟨"违反本条例第十五条至第二十一条规定以及实施本条例第二十二条规定的重点治理的不文明行为的，法律、法规有行政处罚规定的", "由相关行政执法部门在各自职责范围内，依法予以处罚", .assignment⟩
theorem rule_da58e444018b_44 (e : Evidence) :
    applyRule check_da58e444018b_44 e = result check_da58e444018b_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da58e444018b_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da58e444018b_44.response = .yes :=
  triggered_iff check_da58e444018b_44 e
example : tests check_da58e444018b_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

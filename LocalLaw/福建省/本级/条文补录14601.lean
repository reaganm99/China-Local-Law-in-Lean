import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第十条（节选）　社会信用综合管理部门应当依据全国统一的政务失信行为认定标准，将地方各级人民政府、有关部门及其工作人员在履行职责过程中发生违法违约行为，被依法追究责任的信息纳入政务失信记录。
适用语境与履行义务
-/
def check_57dff31da651_10 : Rule :=
  ⟨"社会信用综合管理部门", "社会信用综合管理部门", "", "依据全国统一的政务失信行为认定标准，将地方各级人民政府、有关部门及其工作人员在履行职责过程中发生违法违约行为，被依法追究责任的信息纳入政务失信记录", .duty⟩
theorem rule_57dff31da651_10 (e : Evidence) :
    review check_57dff31da651_10 e = outcome check_57dff31da651_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_57dff31da651_10.context = .yes ∧ e.party check_57dff31da651_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57dff31da651_10.action = .yes ∧ qualification check_57dff31da651_10 e = .yes :=
  review_iff check_57dff31da651_10 e
example : tests check_57dff31da651_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

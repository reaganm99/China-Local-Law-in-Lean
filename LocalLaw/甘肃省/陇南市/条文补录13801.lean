import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第七条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当予以指导和支持。
适用语境与履行义务
-/
def check_7c74d41aef51_7 : Rule :=
  ⟨"市、县（区）人民政府住房和城乡建设主管部门", "市、县（区）人民政府住房和城乡建设主管部门", "", "予以指导和支持", .duty⟩
theorem rule_7c74d41aef51_7 (e : Evidence) :
    review check_7c74d41aef51_7 e = outcome check_7c74d41aef51_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c74d41aef51_7.context = .yes ∧ e.party check_7c74d41aef51_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c74d41aef51_7.action = .yes ∧ qualification check_7c74d41aef51_7 e = .yes :=
  review_iff check_7c74d41aef51_7 e
example : tests check_7c74d41aef51_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

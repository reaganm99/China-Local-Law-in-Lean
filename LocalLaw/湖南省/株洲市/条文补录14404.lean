import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第四十八条（节选）　投诉举报事项涉及多个部门单位管理职责的，接到投诉举报的部门单位应当在其职责范围内先予处理或者制止，并及时通知其他有关责任部门单位依法予以处理。
适用语境与履行义务
-/
def check_28ac0bec9152_48 : Rule :=
  ⟨"投诉举报事项涉及多个部门单位管理职责的", "接到投诉举报的部门单位", "", "在其职责范围内先予处理或者制止，并及时通知其他有关责任部门单位依法予以处理", .duty⟩
theorem rule_28ac0bec9152_48 (e : Evidence) :
    review check_28ac0bec9152_48 e = outcome check_28ac0bec9152_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_28ac0bec9152_48.context = .yes ∧ e.party check_28ac0bec9152_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28ac0bec9152_48.action = .yes ∧ qualification check_28ac0bec9152_48 e = .yes :=
  review_iff check_28ac0bec9152_48 e
example : tests check_28ac0bec9152_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

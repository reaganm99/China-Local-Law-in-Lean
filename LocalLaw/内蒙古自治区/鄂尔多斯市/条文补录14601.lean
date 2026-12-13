import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第二十九条（节选）　市、旗区人民政府文物行政部门或者其他行政执法部门应当畅通违法犯罪行为举报渠道，依法受理破坏不可移动文物的线索。
适用语境与履行义务
-/
def check_d45f46b5e009_29 : Rule :=
  ⟨"市、旗区人民政府文物行政部门或者其他行政执法部门", "市、旗区人民政府文物行政部门或者其他行政执法部门", "", "畅通违法犯罪行为举报渠道，依法受理破坏不可移动文物的线索", .duty⟩
theorem rule_d45f46b5e009_29 (e : Evidence) :
    review check_d45f46b5e009_29 e = outcome check_d45f46b5e009_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d45f46b5e009_29.context = .yes ∧ e.party check_d45f46b5e009_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d45f46b5e009_29.action = .yes ∧ qualification check_d45f46b5e009_29 e = .yes :=
  review_iff check_d45f46b5e009_29 e
example : tests check_d45f46b5e009_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

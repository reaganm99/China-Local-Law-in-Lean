import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第十一条（节选）　管委会应当加强对玉佛苑、巨型玉石造像的保护、保养。
适用语境与履行义务
-/
def check_f9b6e26766b2_11 : Rule :=
  ⟨"管委会", "管委会", "", "加强对玉佛苑、巨型玉石造像的保护、保养", .duty⟩
theorem rule_f9b6e26766b2_11 (e : Evidence) :
    review check_f9b6e26766b2_11 e = outcome check_f9b6e26766b2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9b6e26766b2_11.context = .yes ∧ e.party check_f9b6e26766b2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9b6e26766b2_11.action = .yes ∧ qualification check_f9b6e26766b2_11 e = .yes :=
  review_iff check_f9b6e26766b2_11 e
example : tests check_f9b6e26766b2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

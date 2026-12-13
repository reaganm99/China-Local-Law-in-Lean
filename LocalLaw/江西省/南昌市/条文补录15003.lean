import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第十条（节选）　在森林公园内兴建服务、文化娱乐设施和人造景点景物，应当符合森林公园总体规划。
适用语境与履行义务
-/
def check_edc15a268f3c_10 : Rule :=
  ⟨"在森林公园内兴建服务、文化娱乐设施和人造景点景物", "在森林公园内兴建服务、文化娱乐设施和人造景点景物", "", "符合森林公园总体规划", .duty⟩
theorem rule_edc15a268f3c_10 (e : Evidence) :
    review check_edc15a268f3c_10 e = outcome check_edc15a268f3c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_edc15a268f3c_10.context = .yes ∧ e.party check_edc15a268f3c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edc15a268f3c_10.action = .yes ∧ qualification check_edc15a268f3c_10 e = .yes :=
  review_iff check_edc15a268f3c_10 e
example : tests check_edc15a268f3c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

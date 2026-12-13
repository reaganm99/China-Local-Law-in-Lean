import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二十六条（节选）　人民法院、人民检察院应当坚持司法为民，深化司法体制改革，全面准确落实司法责任制，通过公正办理案件化解矛盾纠纷，防止因案件办理引发新的矛盾纠纷。
适用语境与履行义务
-/
def check_2aa8d306f41a_26 : Rule :=
  ⟨"人民法院、人民检察院", "人民法院、人民检察院", "", "坚持司法为民，深化司法体制改革，全面准确落实司法责任制，通过公正办理案件化解矛盾纠纷，防止因案件办理引发新的矛盾纠纷", .duty⟩
theorem rule_2aa8d306f41a_26 (e : Evidence) :
    review check_2aa8d306f41a_26 e = outcome check_2aa8d306f41a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aa8d306f41a_26.context = .yes ∧ e.party check_2aa8d306f41a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aa8d306f41a_26.action = .yes ∧ qualification check_2aa8d306f41a_26 e = .yes :=
  review_iff check_2aa8d306f41a_26 e
example : tests check_2aa8d306f41a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

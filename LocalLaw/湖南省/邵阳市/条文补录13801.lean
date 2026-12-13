import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第二十条（节选）　县（市、区）人民政府应当根据省级以上人民政府划定的禁烧区，结合本行政区域实际细化禁烧范围并向社会公告。
适用语境与履行义务
-/
def check_a75f9036b285_20 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "根据省级以上人民政府划定的禁烧区，结合本行政区域实际细化禁烧范围并向社会公告", .duty⟩
theorem rule_a75f9036b285_20 (e : Evidence) :
    review check_a75f9036b285_20 e = outcome check_a75f9036b285_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a75f9036b285_20.context = .yes ∧ e.party check_a75f9036b285_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a75f9036b285_20.action = .yes ∧ qualification check_a75f9036b285_20 e = .yes :=
  review_iff check_a75f9036b285_20 e
example : tests check_a75f9036b285_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

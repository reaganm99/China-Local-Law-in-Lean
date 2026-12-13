import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第三十七条（节选）　对生产者专门用于生产本条例第十条所列产品的原辅材料、包装物、工具，应当予以没收。
适用语境与履行义务
-/
def check_6c9af649edd1_37 : Rule :=
  ⟨"对生产者专门用于生产本条例第十条所列产品的原辅材料、包装物、工具", "对生产者专门用于生产本条例第十条所列产品的原辅材料、包装物、工具", "", "予以没收", .duty⟩
theorem rule_6c9af649edd1_37 (e : Evidence) :
    review check_6c9af649edd1_37 e = outcome check_6c9af649edd1_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c9af649edd1_37.context = .yes ∧ e.party check_6c9af649edd1_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c9af649edd1_37.action = .yes ∧ qualification check_6c9af649edd1_37 e = .yes :=
  review_iff check_6c9af649edd1_37 e
example : tests check_6c9af649edd1_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

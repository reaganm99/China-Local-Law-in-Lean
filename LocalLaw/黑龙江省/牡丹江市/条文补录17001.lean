import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第二十条（节选）　产生废弃食用菌菌包的单位和其他生产经营者，应当采取回收利用和其他防止污染环境的措施。
同一主体整组行为的履行义务
-/
def check_afcd06292221_20 : Rule :=
  ⟨"本条适用范围与共同条件", "产生废弃食用菌菌包的单位和其他生产经营者", "", "采取回收利用和其他防止污染环境的措施", .duty⟩
theorem rule_afcd06292221_20 (e : Evidence) :
    review check_afcd06292221_20 e = outcome check_afcd06292221_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_afcd06292221_20.context = .yes ∧ e.party check_afcd06292221_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afcd06292221_20.action = .yes ∧ qualification check_afcd06292221_20 e = .yes :=
  review_iff check_afcd06292221_20 e
example : tests check_afcd06292221_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

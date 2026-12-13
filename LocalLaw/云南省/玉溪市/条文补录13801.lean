import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第二十一条（节选）　更新范围内的国家机关、国有企业事业单位，应当主动配合拆除围墙、围栏，共享绿地、车位等设施。
适用语境与履行义务
-/
def check_bf961083adc0_21 : Rule :=
  ⟨"更新范围内的国家机关、国有企业事业单位", "更新范围内的国家机关、国有企业事业单位", "", "主动配合拆除围墙、围栏，共享绿地、车位等设施", .duty⟩
theorem rule_bf961083adc0_21 (e : Evidence) :
    review check_bf961083adc0_21 e = outcome check_bf961083adc0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf961083adc0_21.context = .yes ∧ e.party check_bf961083adc0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf961083adc0_21.action = .yes ∧ qualification check_bf961083adc0_21 e = .yes :=
  review_iff check_bf961083adc0_21 e
example : tests check_bf961083adc0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

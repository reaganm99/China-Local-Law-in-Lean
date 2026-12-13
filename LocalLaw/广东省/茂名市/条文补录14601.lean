import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第七条（节选）　森林、林木、林地的经营单位和个人应当配置必要的防火灭火设施设备，发生火情时及时报告所在地镇人民政府、街道办事处以及所在村民委员会、居民委员会，并采取早期防火灭火措施，控制火情。
适用语境与履行义务
-/
def check_5b644322a57e_7 : Rule :=
  ⟨"森林、林木、林地的经营单位和个人", "森林、林木、林地的经营单位和个人", "", "配置必要的防火灭火设施设备，发生火情时及时报告所在地镇人民政府、街道办事处以及所在村民委员会、居民委员会，并采取早期防火灭火措施，控制火情", .duty⟩
theorem rule_5b644322a57e_7 (e : Evidence) :
    review check_5b644322a57e_7 e = outcome check_5b644322a57e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b644322a57e_7.context = .yes ∧ e.party check_5b644322a57e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b644322a57e_7.action = .yes ∧ qualification check_5b644322a57e_7 e = .yes :=
  review_iff check_5b644322a57e_7 e
example : tests check_5b644322a57e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

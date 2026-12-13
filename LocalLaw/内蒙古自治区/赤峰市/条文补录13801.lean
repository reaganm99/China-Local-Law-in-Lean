import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第十四条（节选）　草原、林地经营者对所经营的草原、林地应当负有管护责任。
适用语境与履行义务
-/
def check_eb9d6bd10dd5_14 : Rule :=
  ⟨"草原、林地经营者对所经营的草原、林地", "草原、林地经营者对所经营的草原、林地", "", "负有管护责任", .duty⟩
theorem rule_eb9d6bd10dd5_14 (e : Evidence) :
    review check_eb9d6bd10dd5_14 e = outcome check_eb9d6bd10dd5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb9d6bd10dd5_14.context = .yes ∧ e.party check_eb9d6bd10dd5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb9d6bd10dd5_14.action = .yes ∧ qualification check_eb9d6bd10dd5_14 e = .yes :=
  review_iff check_eb9d6bd10dd5_14 e
example : tests check_eb9d6bd10dd5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第十五条（节选）　禁牧休牧和草畜平衡地区草原生态保护补助奖励资金的发放应当与禁牧休牧和草畜平衡制度的落实情况挂钩。
适用语境与履行义务
-/
def check_eb9d6bd10dd5_15 : Rule :=
  ⟨"禁牧休牧和草畜平衡地区草原生态保护补助奖励资金的发放", "禁牧休牧和草畜平衡地区草原生态保护补助奖励资金的发放", "", "与禁牧休牧和草畜平衡制度的落实情况挂钩", .duty⟩
theorem rule_eb9d6bd10dd5_15 (e : Evidence) :
    review check_eb9d6bd10dd5_15 e = outcome check_eb9d6bd10dd5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb9d6bd10dd5_15.context = .yes ∧ e.party check_eb9d6bd10dd5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb9d6bd10dd5_15.action = .yes ∧ qualification check_eb9d6bd10dd5_15 e = .yes :=
  review_iff check_eb9d6bd10dd5_15 e
example : tests check_eb9d6bd10dd5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

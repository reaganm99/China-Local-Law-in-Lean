import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第十六条（节选）　对尚未核定为文物保护单位的仰韶文化遗址，应当根据它们的历史、科学、艺术价值，及时申报文物保护单位。
适用语境与履行义务
-/
def check_249386732b22_16 : Rule :=
  ⟨"对尚未核定为文物保护单位的仰韶文化遗址", "对尚未核定为文物保护单位的仰韶文化遗址", "", "根据它们的历史、科学、艺术价值，及时申报文物保护单位", .duty⟩
theorem rule_249386732b22_16 (e : Evidence) :
    review check_249386732b22_16 e = outcome check_249386732b22_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_249386732b22_16.context = .yes ∧ e.party check_249386732b22_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_249386732b22_16.action = .yes ∧ qualification check_249386732b22_16 e = .yes :=
  review_iff check_249386732b22_16 e
example : tests check_249386732b22_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

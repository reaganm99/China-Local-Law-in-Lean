import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第十五条（节选）　（二）建立电梯使用安全管理制度和电梯安全技术档案，安全技术档案可以采用电子化方式。
同一事项的主体范围与选择办理
-/
def check_ff2e9311b668_15 : Rule :=
  ⟨"（二）建立电梯使用安全管理制度和电梯安全技术档案", "安全技术档案", "", "采用电子化方式", .choice⟩
theorem rule_ff2e9311b668_15 (e : Evidence) :
    review check_ff2e9311b668_15 e = outcome check_ff2e9311b668_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff2e9311b668_15.context = .yes ∧ e.party check_ff2e9311b668_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff2e9311b668_15.action = .yes ∧ qualification check_ff2e9311b668_15 e = .yes :=
  review_iff check_ff2e9311b668_15 e
example : tests check_ff2e9311b668_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第十八条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供论证情况、听证情况等必要的参阅材料。
适用语境与履行义务
-/
def check_9f0735402250_18 : Rule :=
  ⟨"提出地方性法规案", "提出地方性法规案", "", "同时提出地方性法规草案文本及其说明，并提供论证情况、听证情况等必要的参阅材料", .duty⟩
theorem rule_9f0735402250_18 (e : Evidence) :
    review check_9f0735402250_18 e = outcome check_9f0735402250_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0735402250_18.context = .yes ∧ e.party check_9f0735402250_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0735402250_18.action = .yes ∧ qualification check_9f0735402250_18 e = .yes :=
  review_iff check_9f0735402250_18 e
example : tests check_9f0735402250_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

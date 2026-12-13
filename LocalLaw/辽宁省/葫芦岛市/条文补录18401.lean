import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第二十九条（节选）　海洋渔业船舶进入渔港和渔港水域锚舶、作业，应当遵守渔港章程，
首项明确行为的履行义务
-/
def check_2a5e490a7b2b_29 : Rule :=
  ⟨"海洋渔业船舶进入渔港和渔港水域锚舶、作业，", "本分句依上下文确定的适用主体", "", "遵守渔港章程", .duty⟩
theorem rule_2a5e490a7b2b_29 (e : Evidence) :
    review check_2a5e490a7b2b_29 e = outcome check_2a5e490a7b2b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a5e490a7b2b_29.context = .yes ∧ e.party check_2a5e490a7b2b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a5e490a7b2b_29.action = .yes ∧ qualification check_2a5e490a7b2b_29 e = .yes :=
  review_iff check_2a5e490a7b2b_29 e
example : tests check_2a5e490a7b2b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

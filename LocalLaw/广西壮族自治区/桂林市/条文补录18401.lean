import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第二十九条（节选）　任何单位和个人应当维护城市环境卫生，
首项明确行为的履行义务
-/
def check_ce749d8b58c7_29 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "维护城市环境卫生", .duty⟩
theorem rule_ce749d8b58c7_29 (e : Evidence) :
    review check_ce749d8b58c7_29 e = outcome check_ce749d8b58c7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce749d8b58c7_29.context = .yes ∧ e.party check_ce749d8b58c7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce749d8b58c7_29.action = .yes ∧ qualification check_ce749d8b58c7_29 e = .yes :=
  review_iff check_ce749d8b58c7_29 e
example : tests check_ce749d8b58c7_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

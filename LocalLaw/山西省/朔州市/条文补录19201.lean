import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第六条（节选）　一切机关、组织和个人都有依法保护佛宫寺释迦塔的义务。
明文义务的履行记录
-/
def check_f3dfb5f6dd55_6 : Rule :=
  ⟨"本条适用范围与共同条件", "一切机关、组织和个人", "", "依法保护佛宫寺释迦塔", .duty⟩
theorem rule_f3dfb5f6dd55_6 (e : Evidence) :
    review check_f3dfb5f6dd55_6 e = outcome check_f3dfb5f6dd55_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3dfb5f6dd55_6.context = .yes ∧ e.party check_f3dfb5f6dd55_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3dfb5f6dd55_6.action = .yes ∧ qualification check_f3dfb5f6dd55_6 e = .yes :=
  review_iff check_f3dfb5f6dd55_6 e
example : tests check_f3dfb5f6dd55_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第七条（节选）　工业遗产的所有权人、经营管理人和使用人应当对工业遗产承担日常维护管理等保护主体责任。
适用语境与履行义务
-/
def check_6215f8bd69db_7 : Rule :=
  ⟨"工业遗产的所有权人、经营管理人和使用人", "工业遗产的所有权人、经营管理人和使用人", "", "对工业遗产承担日常维护管理等保护主体责任", .duty⟩
theorem rule_6215f8bd69db_7 (e : Evidence) :
    review check_6215f8bd69db_7 e = outcome check_6215f8bd69db_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6215f8bd69db_7.context = .yes ∧ e.party check_6215f8bd69db_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6215f8bd69db_7.action = .yes ∧ qualification check_6215f8bd69db_7 e = .yes :=
  review_iff check_6215f8bd69db_7 e
example : tests check_6215f8bd69db_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

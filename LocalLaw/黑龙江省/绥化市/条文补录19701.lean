import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文节选
第十三条（节选）　公安机关应当在松花江新发饮用水水源保护区划定禁止通行区域，设置禁行标志。
分句前提与独立义务核查
-/
def check_bd0653492104_13 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "在松花江新发饮用水水源保护区划定禁止通行区域", .duty⟩
theorem rule_bd0653492104_13 (e : Evidence) :
    review check_bd0653492104_13 e = outcome check_bd0653492104_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd0653492104_13.context = .yes ∧ e.party check_bd0653492104_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd0653492104_13.action = .yes ∧ qualification check_bd0653492104_13 e = .yes :=
  review_iff check_bd0653492104_13 e
example : tests check_bd0653492104_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

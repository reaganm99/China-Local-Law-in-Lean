import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第六十五条（节选）　法规规定明确要求有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当自法规施行之日起三个月内作出规定，
首项明确行为的履行义务
-/
def check_2655412843ea_65 : Rule :=
  ⟨"法规规定明确要求有关国家机关对专门事项作出配套的具体规定的", "有关国家机关", "", "自法规施行之日起三个月内作出规定", .duty⟩
theorem rule_2655412843ea_65 (e : Evidence) :
    review check_2655412843ea_65 e = outcome check_2655412843ea_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_2655412843ea_65.context = .yes ∧ e.party check_2655412843ea_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2655412843ea_65.action = .yes ∧ qualification check_2655412843ea_65 e = .yes :=
  review_iff check_2655412843ea_65 e
example : tests check_2655412843ea_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

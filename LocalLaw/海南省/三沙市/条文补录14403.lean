import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第二十九条（节选）　对遭到破坏的具有重要生态、经济、社会价值的海洋生态系统，应当按照保护性自然恢复为主，人工修复为辅的原则进行修复。
适用语境与履行义务
-/
def check_461eca087b79_29 : Rule :=
  ⟨"对遭到破坏的具有重要生态、经济、社会价值的海洋生态系统", "对遭到破坏的具有重要生态、经济、社会价值的海洋生态系统", "", "按照保护性自然恢复为主，人工修复为辅的原则进行修复", .duty⟩
theorem rule_461eca087b79_29 (e : Evidence) :
    review check_461eca087b79_29 e = outcome check_461eca087b79_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_461eca087b79_29.context = .yes ∧ e.party check_461eca087b79_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_461eca087b79_29.action = .yes ∧ qualification check_461eca087b79_29 e = .yes :=
  review_iff check_461eca087b79_29 e
example : tests check_461eca087b79_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

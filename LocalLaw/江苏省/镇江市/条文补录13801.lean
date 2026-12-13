import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第四十条（节选）　物业管理委员会中的业主成员应当符合本条例规定的业主委员会成员的任职条件。
适用语境与履行义务
-/
def check_d7f796a17a9e_40 : Rule :=
  ⟨"物业管理委员会中的业主成员", "物业管理委员会中的业主成员", "", "符合本条例规定的业主委员会成员的任职条件", .duty⟩
theorem rule_d7f796a17a9e_40 (e : Evidence) :
    review check_d7f796a17a9e_40 e = outcome check_d7f796a17a9e_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7f796a17a9e_40.context = .yes ∧ e.party check_d7f796a17a9e_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7f796a17a9e_40.action = .yes ∧ qualification check_d7f796a17a9e_40 e = .yes :=
  review_iff check_d7f796a17a9e_40 e
example : tests check_d7f796a17a9e_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第二十五条（节选）　活禽销售区、宰杀区、消费者之间应当物理隔离。
适用语境与履行义务
-/
def check_2b7ce37ec522_25 : Rule :=
  ⟨"活禽销售区、宰杀区、消费者之间", "活禽销售区、宰杀区、消费者之间", "", "物理隔离", .duty⟩
theorem rule_2b7ce37ec522_25 (e : Evidence) :
    review check_2b7ce37ec522_25 e = outcome check_2b7ce37ec522_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b7ce37ec522_25.context = .yes ∧ e.party check_2b7ce37ec522_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b7ce37ec522_25.action = .yes ∧ qualification check_2b7ce37ec522_25 e = .yes :=
  review_iff check_2b7ce37ec522_25 e
example : tests check_2b7ce37ec522_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

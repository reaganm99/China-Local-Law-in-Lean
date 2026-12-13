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
第六十三条（节选）　修改和废止的法规可以从公布之日起施行或者生效。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2655412843ea_63 : Rule :=
  ⟨"修改和废止的法规", "本分句依上下文确定的适用主体", "", "从公布之日起施行或者生效", .choice⟩
theorem rule_2655412843ea_63 (e : Evidence) :
    review check_2655412843ea_63 e = outcome check_2655412843ea_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_2655412843ea_63.context = .yes ∧ e.party check_2655412843ea_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2655412843ea_63.action = .yes ∧ qualification check_2655412843ea_63 e = .yes :=
  review_iff check_2655412843ea_63 e
example : tests check_2655412843ea_63 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

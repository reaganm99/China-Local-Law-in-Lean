import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第十八条（节选）　公安机关交通管理部门根据道路通行情况，可以限制、禁止电动车在一定时间、一定路段通行，限制措施应当向社会公布。
分句前提与独立选择许可核查
-/
def check_9eb4f95aee79_18 : Rule :=
  ⟨"公安机关交通管理部门根据道路通行情况，", "本分句依上下文确定的适用主体", "", "限制、禁止电动车在一定时间、一定路段通行", .choice⟩
theorem rule_9eb4f95aee79_18 (e : Evidence) :
    review check_9eb4f95aee79_18 e = outcome check_9eb4f95aee79_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eb4f95aee79_18.context = .yes ∧ e.party check_9eb4f95aee79_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eb4f95aee79_18.action = .yes ∧ qualification check_9eb4f95aee79_18 e = .yes :=
  review_iff check_9eb4f95aee79_18 e
example : tests check_9eb4f95aee79_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

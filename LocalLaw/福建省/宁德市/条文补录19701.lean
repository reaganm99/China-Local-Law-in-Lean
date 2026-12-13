import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第十七条（节选）　生态环境主管部门会同公安机关根据噪声污染防治管理需要，可以划定禁止机动车行驶和使用喇叭等声响装置的路段和时间，向社会公告，并由公安机关交通管理部门依法设置相关标志、标线。
分句前提与独立选择许可核查
-/
def check_b1ed619d3fc4_17 : Rule :=
  ⟨"生态环境主管部门会同公安机关根据噪声污染防治管理需要，", "本分句依上下文确定的适用主体", "", "划定禁止机动车行驶和使用喇叭等声响装置的路段和时间", .choice⟩
theorem rule_b1ed619d3fc4_17 (e : Evidence) :
    review check_b1ed619d3fc4_17 e = outcome check_b1ed619d3fc4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1ed619d3fc4_17.context = .yes ∧ e.party check_b1ed619d3fc4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1ed619d3fc4_17.action = .yes ∧ qualification check_b1ed619d3fc4_17 e = .yes :=
  review_iff check_b1ed619d3fc4_17 e
example : tests check_b1ed619d3fc4_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

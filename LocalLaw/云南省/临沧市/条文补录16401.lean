import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第十条（节选）　集中式饮用水水源地保护区（以下简称保护区）分为一级保护区、二级保护区，必要时可以在保护区外围划定一定的区域作为准保护区。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4911e91e39dc_10 : Rule :=
  ⟨"集中式饮用水水源地保护区（以下简称保护区）分为一级保护区、二级保护区，必要时", "本分句依上下文确定的适用主体", "", "在保护区外围划定一定的区域作为准保护区", .choice⟩
theorem rule_4911e91e39dc_10 (e : Evidence) :
    review check_4911e91e39dc_10 e = outcome check_4911e91e39dc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4911e91e39dc_10.context = .yes ∧ e.party check_4911e91e39dc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4911e91e39dc_10.action = .yes ∧ qualification check_4911e91e39dc_10 e = .yes :=
  review_iff check_4911e91e39dc_10 e
example : tests check_4911e91e39dc_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

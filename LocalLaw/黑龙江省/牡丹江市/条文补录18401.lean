import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第十一条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，
首项明确行为的选择办理
-/
def check_6a4070e826e5_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，", "本分句依上下文确定的适用主体", "", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .choice⟩
theorem rule_6a4070e826e5_11 (e : Evidence) :
    review check_6a4070e826e5_11 e = outcome check_6a4070e826e5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a4070e826e5_11.context = .yes ∧ e.party check_6a4070e826e5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a4070e826e5_11.action = .yes ∧ qualification check_6a4070e826e5_11 e = .yes :=
  review_iff check_6a4070e826e5_11 e
example : tests check_6a4070e826e5_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

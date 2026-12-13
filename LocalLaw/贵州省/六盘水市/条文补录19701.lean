import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第十九条（节选）　市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
分句前提与独立义务核查
-/
def check_d653614b330a_19 : Rule :=
  ⟨"市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿", "对重要的不同意见", "", "在审议结果报告中予以说明", .duty⟩
theorem rule_d653614b330a_19 (e : Evidence) :
    review check_d653614b330a_19 e = outcome check_d653614b330a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d653614b330a_19.context = .yes ∧ e.party check_d653614b330a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d653614b330a_19.action = .yes ∧ qualification check_d653614b330a_19 e = .yes :=
  review_iff check_d653614b330a_19 e
example : tests check_d653614b330a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

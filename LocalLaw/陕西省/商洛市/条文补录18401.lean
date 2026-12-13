import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第十五条（节选）　法制委员会对列入市人民代表大会会议议程的法规案进行统一审议，根据各代表团和有关的专门委员会的审议意见，对法规草案进行修改，向主席团提出审议结果的报告和法规草案审议稿，对涉及的合法性问题以及重要的不同意见应当在审议结果的报告中予以说明，
首项明确行为的履行义务
-/
def check_00137d7bc0d4_15 : Rule :=
  ⟨"法制委员会对列入市人民代表大会会议议程的法规案进行统一审议，根据各代表团和有关的专门委员会的审议意见，对法规草案进行修改，向主席团提出审议结果的报告和法规草案审议稿", "对涉及的合法性问题以及重要的不同意见", "", "在审议结果的报告中予以说明", .duty⟩
theorem rule_00137d7bc0d4_15 (e : Evidence) :
    review check_00137d7bc0d4_15 e = outcome check_00137d7bc0d4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_00137d7bc0d4_15.context = .yes ∧ e.party check_00137d7bc0d4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00137d7bc0d4_15.action = .yes ∧ qualification check_00137d7bc0d4_15 e = .yes :=
  review_iff check_00137d7bc0d4_15 e
example : tests check_00137d7bc0d4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

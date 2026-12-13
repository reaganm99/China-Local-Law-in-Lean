import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第十五条（节选）　家庭、学校应当关心遭受性侵害的未成年人的身心健康、学习生活等。
适用语境与履行义务
-/
def check_8c3e7e9b926d_15 : Rule :=
  ⟨"家庭、学校", "家庭、学校", "", "关心遭受性侵害的未成年人的身心健康、学习生活等", .duty⟩
theorem rule_8c3e7e9b926d_15 (e : Evidence) :
    review check_8c3e7e9b926d_15 e = outcome check_8c3e7e9b926d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3e7e9b926d_15.context = .yes ∧ e.party check_8c3e7e9b926d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3e7e9b926d_15.action = .yes ∧ qualification check_8c3e7e9b926d_15 e = .yes :=
  review_iff check_8c3e7e9b926d_15 e
example : tests check_8c3e7e9b926d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

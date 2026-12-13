import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第十九条（节选）　立法规划和计划在实施过程中需要调整的，有关机关或者组织应当提出报告，
首项明确行为的履行义务
-/
def check_832ca0ef4d41_19 : Rule :=
  ⟨"立法规划和计划在实施过程中需要调整的", "有关机关或者组织", "", "提出报告", .duty⟩
theorem rule_832ca0ef4d41_19 (e : Evidence) :
    review check_832ca0ef4d41_19 e = outcome check_832ca0ef4d41_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_832ca0ef4d41_19.context = .yes ∧ e.party check_832ca0ef4d41_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_832ca0ef4d41_19.action = .yes ∧ qualification check_832ca0ef4d41_19 e = .yes :=
  review_iff check_832ca0ef4d41_19 e
example : tests check_832ca0ef4d41_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第二十一条（节选）　市、区域内县级人民政府林业主管部门应当组织开展生物多样性研究与保护，
首项明确行为的履行义务
-/
def check_0653bb47e2a6_21 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区域内县级人民政府林业主管部门", "", "组织开展生物多样性研究与保护", .duty⟩
theorem rule_0653bb47e2a6_21 (e : Evidence) :
    review check_0653bb47e2a6_21 e = outcome check_0653bb47e2a6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653bb47e2a6_21.context = .yes ∧ e.party check_0653bb47e2a6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653bb47e2a6_21.action = .yes ∧ qualification check_0653bb47e2a6_21 e = .yes :=
  review_iff check_0653bb47e2a6_21 e
example : tests check_0653bb47e2a6_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

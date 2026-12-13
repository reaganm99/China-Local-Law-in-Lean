import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第三十二条（节选）　有关部门可以聘请文明行为协管员、监督员，协助做好文明行为宣传教育、公共秩序维护和不文明行为制止、纠正等工作。
明示主体的整句选择办理
-/
def check_b6d9d8eb846f_32 : Rule :=
  ⟨"有关部门", "有关部门", "", "聘请文明行为协管员、监督员，协助做好文明行为宣传教育、公共秩序维护和不文明行为制止、纠正等工作", .choice⟩
theorem rule_b6d9d8eb846f_32 (e : Evidence) :
    review check_b6d9d8eb846f_32 e = outcome check_b6d9d8eb846f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6d9d8eb846f_32.context = .yes ∧ e.party check_b6d9d8eb846f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6d9d8eb846f_32.action = .yes ∧ qualification check_b6d9d8eb846f_32 e = .yes :=
  review_iff check_b6d9d8eb846f_32 e
example : tests check_b6d9d8eb846f_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

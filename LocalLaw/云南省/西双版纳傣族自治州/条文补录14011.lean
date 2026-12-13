import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第十五条（节选）　农业农村行政主管部门应当推广生态环保、清洁安全的农业生产技术，采取各种科技措施，提高农作物秸秆综合利用水平。
适用语境与履行义务
-/
def check_7444f6a4f3d9_15 : Rule :=
  ⟨"农业农村行政主管部门", "农业农村行政主管部门", "", "推广生态环保、清洁安全的农业生产技术，采取各种科技措施，提高农作物秸秆综合利用水平", .duty⟩
theorem rule_7444f6a4f3d9_15 (e : Evidence) :
    review check_7444f6a4f3d9_15 e = outcome check_7444f6a4f3d9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7444f6a4f3d9_15.context = .yes ∧ e.party check_7444f6a4f3d9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7444f6a4f3d9_15.action = .yes ∧ qualification check_7444f6a4f3d9_15 e = .yes :=
  review_iff check_7444f6a4f3d9_15 e
example : tests check_7444f6a4f3d9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

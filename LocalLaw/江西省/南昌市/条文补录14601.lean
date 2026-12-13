import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第五十七条（节选）　水主管部门可以根据需要，委托其所属的城市供水和节约用水管理机构行使本条例规定的行政处罚权。
适用语境与选择办理
-/
def check_76fc65901529_57 : Rule :=
  ⟨"水主管部门", "水主管部门", "", "根据需要，委托其所属的城市供水和节约用水管理机构行使本条例规定的行政处罚权", .choice⟩
theorem rule_76fc65901529_57 (e : Evidence) :
    review check_76fc65901529_57 e = outcome check_76fc65901529_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_76fc65901529_57.context = .yes ∧ e.party check_76fc65901529_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76fc65901529_57.action = .yes ∧ qualification check_76fc65901529_57 e = .yes :=
  review_iff check_76fc65901529_57 e
example : tests check_76fc65901529_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

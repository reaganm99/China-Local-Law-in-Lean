import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第十条（节选）　农业农村主管部门应当合理设置动物狂犬病免疫接种点，指导、督促动物狂犬病免疫接种点建立犬只免疫数据库，及时汇总、整理犬只免疫信息。
同一主体整组行为的履行义务
-/
def check_ed78a2cbabdc_10 : Rule :=
  ⟨"本条适用范围与共同条件", "农业农村主管部门", "", "合理设置动物狂犬病免疫接种点，指导、督促动物狂犬病免疫接种点建立犬只免疫数据库，及时汇总、整理犬只免疫信息", .duty⟩
theorem rule_ed78a2cbabdc_10 (e : Evidence) :
    review check_ed78a2cbabdc_10 e = outcome check_ed78a2cbabdc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed78a2cbabdc_10.context = .yes ∧ e.party check_ed78a2cbabdc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed78a2cbabdc_10.action = .yes ∧ qualification check_ed78a2cbabdc_10 e = .yes :=
  review_iff check_ed78a2cbabdc_10 e
example : tests check_ed78a2cbabdc_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

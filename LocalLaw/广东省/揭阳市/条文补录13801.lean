import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第十六条（节选）　生活垃圾分类指南可以根据经济社会发展水平、生活垃圾特性和处理利用需要及时予以调整。
适用语境与选择办理
-/
def check_f77949ce1559_16 : Rule :=
  ⟨"生活垃圾分类指南", "生活垃圾分类指南", "", "根据经济社会发展水平、生活垃圾特性和处理利用需要及时予以调整", .choice⟩
theorem rule_f77949ce1559_16 (e : Evidence) :
    review check_f77949ce1559_16 e = outcome check_f77949ce1559_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f77949ce1559_16.context = .yes ∧ e.party check_f77949ce1559_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f77949ce1559_16.action = .yes ∧ qualification check_f77949ce1559_16 e = .yes :=
  review_iff check_f77949ce1559_16 e
example : tests check_f77949ce1559_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

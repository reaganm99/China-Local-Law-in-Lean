import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第四条（节选）　生活垃圾的具体分类，市、县级市人民政府可以根据经济社会发展水平、生活垃圾特性和处置利用需要予以调整。
适用语境与选择办理
-/
def check_bf401be61809_4 : Rule :=
  ⟨"生活垃圾的具体分类", "市、县级市人民政府", "", "根据经济社会发展水平、生活垃圾特性和处置利用需要予以调整", .choice⟩
theorem rule_bf401be61809_4 (e : Evidence) :
    review check_bf401be61809_4 e = outcome check_bf401be61809_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf401be61809_4.context = .yes ∧ e.party check_bf401be61809_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf401be61809_4.action = .yes ∧ qualification check_bf401be61809_4 e = .yes :=
  review_iff check_bf401be61809_4 e
example : tests check_bf401be61809_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

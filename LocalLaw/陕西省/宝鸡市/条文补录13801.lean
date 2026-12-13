import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第四十七条（节选）　市、县（区）、镇人民政府、街道办事处应当推动转变农业生产方式，发展农业循环经济，加大对废弃物综合处理的支持力度，加强对农业生产经营活动排放大气污染物的控制。
适用语境与履行义务
-/
def check_0af3265117b0_47 : Rule :=
  ⟨"市、县（区）、镇人民政府、街道办事处", "市、县（区）、镇人民政府、街道办事处", "", "推动转变农业生产方式，发展农业循环经济，加大对废弃物综合处理的支持力度，加强对农业生产经营活动排放大气污染物的控制", .duty⟩
theorem rule_0af3265117b0_47 (e : Evidence) :
    review check_0af3265117b0_47 e = outcome check_0af3265117b0_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_0af3265117b0_47.context = .yes ∧ e.party check_0af3265117b0_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0af3265117b0_47.action = .yes ∧ qualification check_0af3265117b0_47 e = .yes :=
  review_iff check_0af3265117b0_47 e
example : tests check_0af3265117b0_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

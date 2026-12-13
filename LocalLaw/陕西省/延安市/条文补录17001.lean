import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当统筹可利用土地资源，有计划地进行果园新建或者更新改造，稳定苹果种植面积；
同一主体整组行为的履行义务
-/
def check_3cef652fa6bf_31 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "统筹可利用土地资源，有计划地进行果园新建或者更新改造，稳定苹果种植面积", .duty⟩
theorem rule_3cef652fa6bf_31 (e : Evidence) :
    review check_3cef652fa6bf_31 e = outcome check_3cef652fa6bf_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cef652fa6bf_31.context = .yes ∧ e.party check_3cef652fa6bf_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cef652fa6bf_31.action = .yes ∧ qualification check_3cef652fa6bf_31 e = .yes :=
  review_iff check_3cef652fa6bf_31 e
example : tests check_3cef652fa6bf_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

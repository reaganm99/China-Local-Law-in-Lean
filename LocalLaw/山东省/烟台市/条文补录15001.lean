import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第十六条（节选）　在优化利用区内，应当节约利用海岸带资源，保持海岸线的自然形态稳定，集中布局确需占用海岸线的建设项目，严格控制占用岸线长度，合理控制建设项目规模。
适用语境与履行义务
-/
def check_3b89890049c7_16 : Rule :=
  ⟨"在优化利用区内", "在优化利用区内", "", "节约利用海岸带资源，保持海岸线的自然形态稳定，集中布局确需占用海岸线的建设项目，严格控制占用岸线长度，合理控制建设项目规模", .duty⟩
theorem rule_3b89890049c7_16 (e : Evidence) :
    review check_3b89890049c7_16 e = outcome check_3b89890049c7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b89890049c7_16.context = .yes ∧ e.party check_3b89890049c7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b89890049c7_16.action = .yes ∧ qualification check_3b89890049c7_16 e = .yes :=
  review_iff check_3b89890049c7_16 e
example : tests check_3b89890049c7_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

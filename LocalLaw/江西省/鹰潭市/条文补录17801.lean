import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第三十一条（节选）　市、区（市）人民政府（管委会）应当指定有关部门负责组织清理信江饮用水水源保护区和准保护区水域内影响水质和水生态保护的漂浮物，依法拆除、清理饮用水水源保护区陆域内的违法建筑物、设施和菜地等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b61346a612a5_31 : Rule :=
  ⟨"市、区（市）人民政府（管委会）", "本分句依上下文确定的适用主体", "", "指定有关部门负责组织清理信江饮用水水源保护区和准保护区水域内影响水质和水生态保护的漂浮物，依法拆除、清理饮用水水源保护区陆域内的违法建筑物、设施和菜地等", .duty⟩
theorem rule_b61346a612a5_31 (e : Evidence) :
    review check_b61346a612a5_31 e = outcome check_b61346a612a5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b61346a612a5_31.context = .yes ∧ e.party check_b61346a612a5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b61346a612a5_31.action = .yes ∧ qualification check_b61346a612a5_31 e = .yes :=
  review_iff check_b61346a612a5_31 e
example : tests check_b61346a612a5_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

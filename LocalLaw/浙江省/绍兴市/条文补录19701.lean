import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第二十八条（节选）　市和区、县（市）人民政府可以在学校周边、人口密集区、风景名胜区、水源保护地等区域划定禁止露天烧烤区域，并予以公布。
分句前提与独立选择许可核查
-/
def check_94a8a79196ed_28 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区、县（市）人民政府", "", "在学校周边、人口密集区、风景名胜区、水源保护地等区域划定禁止露天烧烤区域", .choice⟩
theorem rule_94a8a79196ed_28 (e : Evidence) :
    review check_94a8a79196ed_28 e = outcome check_94a8a79196ed_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_94a8a79196ed_28.context = .yes ∧ e.party check_94a8a79196ed_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94a8a79196ed_28.action = .yes ∧ qualification check_94a8a79196ed_28 e = .yes :=
  review_iff check_94a8a79196ed_28 e
example : tests check_94a8a79196ed_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

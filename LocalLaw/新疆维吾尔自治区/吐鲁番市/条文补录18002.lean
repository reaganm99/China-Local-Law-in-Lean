import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第十五条（节选）　吐鲁番-哈密百里风区公路极端天气防范应对指挥机构应当根据极端天气影响程度、范围变化等情况，决定是否调整应急响应级别或者解除应急响应，并向各相关部门下达指令。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7881e297d18d_15 : Rule :=
  ⟨"本条适用范围与共同条件", "吐鲁番-哈密百里风区公路极端天气防范应对指挥机构", "", "根据极端天气影响程度、范围变化等情况，决定是否调整应急响应级别或者解除应急响应，并向各相关部门下达指令", .duty⟩
theorem rule_7881e297d18d_15 (e : Evidence) :
    review check_7881e297d18d_15 e = outcome check_7881e297d18d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7881e297d18d_15.context = .yes ∧ e.party check_7881e297d18d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7881e297d18d_15.action = .yes ∧ qualification check_7881e297d18d_15 e = .yes :=
  review_iff check_7881e297d18d_15 e
example : tests check_7881e297d18d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

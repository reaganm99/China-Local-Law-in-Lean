import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第三十九条（节选）　运营企业应当在城市公共汽车客运主要站点的醒目位置公布禁止携带的违禁物品目录，在城市公共汽车上张贴禁止携带违禁物品乘车的提示。
分句前提与独立义务核查
-/
def check_843d252c2bb0_39 : Rule :=
  ⟨"本条适用范围与共同条件", "运营企业", "", "在城市公共汽车客运主要站点的醒目位置公布禁止携带的违禁物品目录", .duty⟩
theorem rule_843d252c2bb0_39 (e : Evidence) :
    review check_843d252c2bb0_39 e = outcome check_843d252c2bb0_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_843d252c2bb0_39.context = .yes ∧ e.party check_843d252c2bb0_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_843d252c2bb0_39.action = .yes ∧ qualification check_843d252c2bb0_39 e = .yes :=
  review_iff check_843d252c2bb0_39 e
example : tests check_843d252c2bb0_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

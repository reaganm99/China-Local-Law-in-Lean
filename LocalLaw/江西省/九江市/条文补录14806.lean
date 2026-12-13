import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第三十一条（节选）　城市公交车不得在站点以外的地点停车上下乘客。
适用语境与禁止行为
-/
def check_b8255bb92e67_31 : Rule :=
  ⟨"城市公交车", "城市公交车", "", "在站点以外的地点停车上下乘客", .ban⟩
theorem rule_b8255bb92e67_31 (e : Evidence) :
    review check_b8255bb92e67_31 e = outcome check_b8255bb92e67_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8255bb92e67_31.context = .yes ∧ e.party check_b8255bb92e67_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8255bb92e67_31.action = .yes ∧ qualification check_b8255bb92e67_31 e = .yes :=
  review_iff check_b8255bb92e67_31 e
example : tests check_b8255bb92e67_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

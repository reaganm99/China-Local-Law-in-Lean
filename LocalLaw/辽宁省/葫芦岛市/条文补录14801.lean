import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第二十九条（节选）　任何单位、个人不得在道路停车泊位、公共停车泊位、非经营性停车场内设置地桩、地锁以及放置其他障碍物圈占停车泊位。
适用语境与禁止行为
-/
def check_5ddcb8b48d9d_29 : Rule :=
  ⟨"任何单位、个人", "任何单位、个人", "", "在道路停车泊位、公共停车泊位、非经营性停车场内设置地桩、地锁以及放置其他障碍物圈占停车泊位", .ban⟩
theorem rule_5ddcb8b48d9d_29 (e : Evidence) :
    review check_5ddcb8b48d9d_29 e = outcome check_5ddcb8b48d9d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ddcb8b48d9d_29.context = .yes ∧ e.party check_5ddcb8b48d9d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ddcb8b48d9d_29.action = .yes ∧ qualification check_5ddcb8b48d9d_29 e = .yes :=
  review_iff check_5ddcb8b48d9d_29 e
example : tests check_5ddcb8b48d9d_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

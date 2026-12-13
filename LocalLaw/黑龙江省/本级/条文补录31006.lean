import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二十三条（节选）　在汛期，气象部门应当及时向各级防汛指挥机构提供有关天气预报和实时气象信息，灾害性天气预报应提前通知所在地防汛指挥机构;
整句前提与履行义务
-/
def check_d2e42380659c_23 : Rule :=
  ⟨"在汛期", "气象部门", "及时", "向各级防汛指挥机构提供有关天气预报和实时气象信息，灾害性天气预报应提前通知所在地防汛指挥机构", .duty⟩
theorem rule_d2e42380659c_23 (e : Evidence) :
    review check_d2e42380659c_23 e = outcome check_d2e42380659c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2e42380659c_23.context = .yes ∧ e.party check_d2e42380659c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2e42380659c_23.action = .yes ∧ qualification check_d2e42380659c_23 e = .yes :=
  review_iff check_d2e42380659c_23 e
example : tests check_d2e42380659c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第十三条（节选）　固原北朝隋唐墓地保护范围内不得新建建筑物、构筑物，已有的建筑物、构筑物应当限期拆除；
分句前提与独立禁止事项核查
-/
def check_0562b9d3673a_13 : Rule :=
  ⟨"固原北朝隋唐墓地保护范围内", "本分句依上下文确定的适用主体", "", "新建建筑物、构筑物", .ban⟩
theorem rule_0562b9d3673a_13 (e : Evidence) :
    review check_0562b9d3673a_13 e = outcome check_0562b9d3673a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0562b9d3673a_13.context = .yes ∧ e.party check_0562b9d3673a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0562b9d3673a_13.action = .yes ∧ qualification check_0562b9d3673a_13 e = .yes :=
  review_iff check_0562b9d3673a_13 e
example : tests check_0562b9d3673a_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

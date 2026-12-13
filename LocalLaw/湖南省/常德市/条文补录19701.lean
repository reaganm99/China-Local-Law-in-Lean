import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文节选
第七条（节选）　严格管理区禁止饲养、经营烈性犬、大型犬。
分句前提与独立禁止事项核查
-/
def check_eb20ec0ccf3c_7 : Rule :=
  ⟨"严格管理区", "本分句依上下文确定的适用主体", "", "饲养、经营烈性犬、大型犬", .ban⟩
theorem rule_eb20ec0ccf3c_7 (e : Evidence) :
    review check_eb20ec0ccf3c_7 e = outcome check_eb20ec0ccf3c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb20ec0ccf3c_7.context = .yes ∧ e.party check_eb20ec0ccf3c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb20ec0ccf3c_7.action = .yes ∧ qualification check_eb20ec0ccf3c_7 e = .yes :=
  review_iff check_eb20ec0ccf3c_7 e
example : tests check_eb20ec0ccf3c_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

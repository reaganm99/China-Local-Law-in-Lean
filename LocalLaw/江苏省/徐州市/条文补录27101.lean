import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第二十九条（节选）　居民住宅二次供水运营、维护和管理的单位应当建立健全设施维护、档案管理、应急和治安防范等制度，保证供水安全。
整句前提与履行义务
-/
def check_150bbff7aa16_29 : Rule :=
  ⟨"居民住宅二次供水运营、维护和管理的单位", "居民住宅二次供水运营、维护和管理的单位", "", "建立健全设施维护、档案管理、应急和治安防范等制度，保证供水安全", .duty⟩
theorem rule_150bbff7aa16_29 (e : Evidence) :
    review check_150bbff7aa16_29 e = outcome check_150bbff7aa16_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_150bbff7aa16_29.context = .yes ∧ e.party check_150bbff7aa16_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_150bbff7aa16_29.action = .yes ∧ qualification check_150bbff7aa16_29 e = .yes :=
  review_iff check_150bbff7aa16_29 e
example : tests check_150bbff7aa16_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第十六条（节选）　城市山体保护范围内已经依法办理土地使用权出让手续，但满两年仍未开发的建设项目，应当依法收回土地使用权。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_32e302150251_16 : Rule :=
  ⟨"城市山体保护范围内已经依法办理土地使用权出让手续，但满两年仍未开发的建设项目，", "本分句依上下文确定的适用主体", "", "依法收回土地使用权", .duty⟩
theorem rule_32e302150251_16 (e : Evidence) :
    review check_32e302150251_16 e = outcome check_32e302150251_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_32e302150251_16.context = .yes ∧ e.party check_32e302150251_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32e302150251_16.action = .yes ∧ qualification check_32e302150251_16 e = .yes :=
  review_iff check_32e302150251_16 e
example : tests check_32e302150251_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

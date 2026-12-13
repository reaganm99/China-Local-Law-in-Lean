import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第十六条（节选）　确实无法避开的，应当会同交通运输（海事）、环境保护等部门采取限速，
首项明确行为的履行义务
-/
def check_6db625576631_16 : Rule :=
  ⟨"确实无法避开的，", "本分句依上下文确定的适用主体", "", "会同交通运输（海事）、环境保护等部门采取限速", .duty⟩
theorem rule_6db625576631_16 (e : Evidence) :
    review check_6db625576631_16 e = outcome check_6db625576631_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6db625576631_16.context = .yes ∧ e.party check_6db625576631_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6db625576631_16.action = .yes ∧ qualification check_6db625576631_16 e = .yes :=
  review_iff check_6db625576631_16 e
example : tests check_6db625576631_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

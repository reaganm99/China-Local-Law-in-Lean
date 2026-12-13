import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第十八条（节选）　发生或者有可能发生上述情形时，应当及时启动应急预案，采取相应防护措施，预防和减轻对古树名木造成损害。
同一事项的主体范围与履行义务
-/
def check_0a9fe1ffa936_18 : Rule :=
  ⟨"发生或者有可能发生上述情形时", "依原条核实的行为主体或事项", "及时", "启动应急预案，采取相应防护措施，预防和减轻对古树名木造成损害", .duty⟩
theorem rule_0a9fe1ffa936_18 (e : Evidence) :
    review check_0a9fe1ffa936_18 e = outcome check_0a9fe1ffa936_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a9fe1ffa936_18.context = .yes ∧ e.party check_0a9fe1ffa936_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a9fe1ffa936_18.action = .yes ∧ qualification check_0a9fe1ffa936_18 e = .yes :=
  review_iff check_0a9fe1ffa936_18 e
example : tests check_0a9fe1ffa936_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement

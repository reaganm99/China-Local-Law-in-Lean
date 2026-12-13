import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第二十条（节选）　禁止采伐古树名木。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_14725648f1b8_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "采伐古树名木", .ban⟩
theorem rule_14725648f1b8_20 (e : Evidence) :
    review check_14725648f1b8_20 e = outcome check_14725648f1b8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_14725648f1b8_20.context = .yes ∧ e.party check_14725648f1b8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14725648f1b8_20.action = .yes ∧ qualification check_14725648f1b8_20 e = .yes :=
  review_iff check_14725648f1b8_20 e
example : tests check_14725648f1b8_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第三十条（节选）　禁止非法收购、出售、利用白天鹅及其制品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2667b19caf67_30 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "非法收购、出售、利用白天鹅及其制品", .ban⟩
theorem rule_2667b19caf67_30 (e : Evidence) :
    review check_2667b19caf67_30 e = outcome check_2667b19caf67_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2667b19caf67_30.context = .yes ∧ e.party check_2667b19caf67_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2667b19caf67_30.action = .yes ∧ qualification check_2667b19caf67_30 e = .yes :=
  review_iff check_2667b19caf67_30 e
example : tests check_2667b19caf67_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第二十九条（节选）　原有城镇排水管网窨井盖不符合前款规定要求的，应当更换、改造。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dc034aa30139_29 : Rule :=
  ⟨"原有城镇排水管网窨井盖不符合前款规定要求的，", "本分句依上下文确定的适用主体", "", "更换、改造", .duty⟩
theorem rule_dc034aa30139_29 (e : Evidence) :
    review check_dc034aa30139_29 e = outcome check_dc034aa30139_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc034aa30139_29.context = .yes ∧ e.party check_dc034aa30139_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc034aa30139_29.action = .yes ∧ qualification check_dc034aa30139_29 e = .yes :=
  review_iff check_dc034aa30139_29 e
example : tests check_dc034aa30139_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

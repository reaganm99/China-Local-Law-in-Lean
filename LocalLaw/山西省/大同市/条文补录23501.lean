import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第三条（节选）　依据法律规定的应当由市人大常委会进行的人事任免工作，适用本办法。
同一事项的主体范围与履行义务
-/
def check_9fe493ce44e8_3 : Rule :=
  ⟨"依据法律规定的", "依原条核实的行为主体或事项", "", "由市人大常委会进行的人事任免工作，适用本办法", .duty⟩
theorem rule_9fe493ce44e8_3 (e : Evidence) :
    review check_9fe493ce44e8_3 e = outcome check_9fe493ce44e8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fe493ce44e8_3.context = .yes ∧ e.party check_9fe493ce44e8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fe493ce44e8_3.action = .yes ∧ qualification check_9fe493ce44e8_3 e = .yes :=
  review_iff check_9fe493ce44e8_3 e
example : tests check_9fe493ce44e8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

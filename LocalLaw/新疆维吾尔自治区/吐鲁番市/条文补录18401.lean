import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第二十条（节选）　在市人民代表大会闭会期间，向市人民代表大会提出地方性法规案的，可以先向常务委员会提出，
首项明确行为的选择办理
-/
def check_6a70113aa015_20 : Rule :=
  ⟨"在市人民代表大会闭会期间，向市人民代表大会提出地方性法规案的，", "本分句依上下文确定的适用主体", "", "先向常务委员会提出", .choice⟩
theorem rule_6a70113aa015_20 (e : Evidence) :
    review check_6a70113aa015_20 e = outcome check_6a70113aa015_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a70113aa015_20.context = .yes ∧ e.party check_6a70113aa015_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a70113aa015_20.action = .yes ∧ qualification check_6a70113aa015_20 e = .yes :=
  review_iff check_6a70113aa015_20 e
example : tests check_6a70113aa015_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

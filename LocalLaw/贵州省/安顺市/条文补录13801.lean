import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第十五条（节选）　未经批准，严禁在城市擅自开采取用地下水。
适用语境与禁止行为
-/
def check_6a007f76af87_15 : Rule :=
  ⟨"未经批准", "未经批准", "", "在城市擅自开采取用地下水", .ban⟩
theorem rule_6a007f76af87_15 (e : Evidence) :
    review check_6a007f76af87_15 e = outcome check_6a007f76af87_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a007f76af87_15.context = .yes ∧ e.party check_6a007f76af87_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a007f76af87_15.action = .yes ∧ qualification check_6a007f76af87_15 e = .yes :=
  review_iff check_6a007f76af87_15 e
example : tests check_6a007f76af87_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

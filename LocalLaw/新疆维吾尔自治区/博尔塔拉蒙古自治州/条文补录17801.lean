import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第七条（节选）　在自治州人民代表大会闭会期间，常务委员会可以对自治州人民代表大会制定的地方性法规、自治条例和单行条例进行部分补充和修改，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1d541eeecafa_7 : Rule :=
  ⟨"在自治州人民代表大会闭会期间", "常务委员会", "", "对自治州人民代表大会制定的地方性法规、自治条例和单行条例进行部分补充和修改", .choice⟩
theorem rule_1d541eeecafa_7 (e : Evidence) :
    review check_1d541eeecafa_7 e = outcome check_1d541eeecafa_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d541eeecafa_7.context = .yes ∧ e.party check_1d541eeecafa_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d541eeecafa_7.action = .yes ∧ qualification check_1d541eeecafa_7 e = .yes :=
  review_iff check_1d541eeecafa_7 e
example : tests check_1d541eeecafa_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

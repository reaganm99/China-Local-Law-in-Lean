import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第五十二条（节选）　市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，
首项明确行为的选择办理
-/
def check_e4ca6d605263_52 : Rule :=
  ⟨"市人民代表大会闭会期间", "市人民代表大会常务委员会", "", "对市人民代表大会制定的地方性法规进行部分补充和修改", .choice⟩
theorem rule_e4ca6d605263_52 (e : Evidence) :
    review check_e4ca6d605263_52 e = outcome check_e4ca6d605263_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4ca6d605263_52.context = .yes ∧ e.party check_e4ca6d605263_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4ca6d605263_52.action = .yes ∧ qualification check_e4ca6d605263_52 e = .yes :=
  review_iff check_e4ca6d605263_52 e
example : tests check_e4ca6d605263_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第十四条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当分别对立法建议项目进行审查，
首项明确行为的履行义务
-/
def check_de3dc0281809_14 : Rule :=
  ⟨"本条适用范围与共同条件", "市人民代表大会有关的专门委员会、常务委员会法制工作机构", "分别", "对立法建议项目进行审查", .duty⟩
theorem rule_de3dc0281809_14 (e : Evidence) :
    review check_de3dc0281809_14 e = outcome check_de3dc0281809_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_de3dc0281809_14.context = .yes ∧ e.party check_de3dc0281809_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de3dc0281809_14.action = .yes ∧ qualification check_de3dc0281809_14 e = .yes :=
  review_iff check_de3dc0281809_14 e
example : tests check_de3dc0281809_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第四条（节选）　船舶必须遵守水上交通安全法律、法规，
首项明确行为的履行义务
-/
def check_0624062ffdf0_4 : Rule :=
  ⟨"船舶", "本分句依上下文确定的适用主体", "", "遵守水上交通安全法律、法规", .duty⟩
theorem rule_0624062ffdf0_4 (e : Evidence) :
    review check_0624062ffdf0_4 e = outcome check_0624062ffdf0_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0624062ffdf0_4.context = .yes ∧ e.party check_0624062ffdf0_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0624062ffdf0_4.action = .yes ∧ qualification check_0624062ffdf0_4 e = .yes :=
  review_iff check_0624062ffdf0_4 e
example : tests check_0624062ffdf0_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第十条（节选）　从事危险货物码头装卸作业的经营人应当向港口行政主管部门申请办理危险货物码头作业许可证，
首项明确行为的履行义务
-/
def check_0624062ffdf0_10 : Rule :=
  ⟨"本条适用范围与共同条件", "从事危险货物码头装卸作业的经营人", "", "向港口行政主管部门申请办理危险货物码头作业许可证", .duty⟩
theorem rule_0624062ffdf0_10 (e : Evidence) :
    review check_0624062ffdf0_10 e = outcome check_0624062ffdf0_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0624062ffdf0_10.context = .yes ∧ e.party check_0624062ffdf0_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0624062ffdf0_10.action = .yes ∧ qualification check_0624062ffdf0_10 e = .yes :=
  review_iff check_0624062ffdf0_10 e
example : tests check_0624062ffdf0_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

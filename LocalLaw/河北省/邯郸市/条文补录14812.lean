import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第十五条（节选）　排水户应当依法建设相应的沉砂池、隔油池、化粪池或者水泵井等污水预处理设施，并定期清疏，保障正常运行，保证外排水质达标。
适用语境与履行义务
-/
def check_b6fa0ff1c522_15 : Rule :=
  ⟨"排水户", "排水户", "", "依法建设相应的沉砂池、隔油池、化粪池或者水泵井等污水预处理设施，并定期清疏，保障正常运行，保证外排水质达标", .duty⟩
theorem rule_b6fa0ff1c522_15 (e : Evidence) :
    review check_b6fa0ff1c522_15 e = outcome check_b6fa0ff1c522_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6fa0ff1c522_15.context = .yes ∧ e.party check_b6fa0ff1c522_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6fa0ff1c522_15.action = .yes ∧ qualification check_b6fa0ff1c522_15 e = .yes :=
  review_iff check_b6fa0ff1c522_15 e
example : tests check_b6fa0ff1c522_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

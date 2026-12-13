import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第十四条（节选）　（二）不得投掷危及人身安全的物品；
同一事项的主体范围与禁止行为
-/
def check_e679374f2202_14 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "", "投掷危及人身安全的物品", .ban⟩
theorem rule_e679374f2202_14 (e : Evidence) :
    review check_e679374f2202_14 e = outcome check_e679374f2202_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e679374f2202_14.context = .yes ∧ e.party check_e679374f2202_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e679374f2202_14.action = .yes ∧ qualification check_e679374f2202_14 e = .yes :=
  review_iff check_e679374f2202_14 e
example : tests check_e679374f2202_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第四十四条（节选）　工会对政府有关部门不按本条例规定履行职责的，应当提请县级以上人民政府责令改正，拒不改正的，依法追究有关人员的责任。
同一事项的主体范围与履行义务
-/
def check_8565113714bb_44 : Rule :=
  ⟨"工会对政府有关部门不按本条例规定履行职责的", "依原条核实的行为主体或事项", "", "提请县级以上人民政府责令改正，拒不改正的，依法追究有关人员的责任", .duty⟩
theorem rule_8565113714bb_44 (e : Evidence) :
    review check_8565113714bb_44 e = outcome check_8565113714bb_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_8565113714bb_44.context = .yes ∧ e.party check_8565113714bb_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8565113714bb_44.action = .yes ∧ qualification check_8565113714bb_44 e = .yes :=
  review_iff check_8565113714bb_44 e
example : tests check_8565113714bb_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第二十六条（节选）　任何单位和个人有权对文明行为促进工作提出意见和建议，
首项明确行为的行使权利
-/
def check_16a035487d98_26 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "对文明行为促进工作提出意见和建议", .right⟩
theorem rule_16a035487d98_26 (e : Evidence) :
    review check_16a035487d98_26 e = outcome check_16a035487d98_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a035487d98_26.context = .yes ∧ e.party check_16a035487d98_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a035487d98_26.action = .yes ∧ qualification check_16a035487d98_26 e = .yes :=
  review_iff check_16a035487d98_26 e
example : tests check_16a035487d98_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第十一条（节选）　市、县（区）人民政府应当组织协调有关主管部门定期开展生物多样性资源本底调查，
首项明确行为的履行义务
-/
def check_6de722df97af_11 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府", "", "组织协调有关主管部门定期开展生物多样性资源本底调查", .duty⟩
theorem rule_6de722df97af_11 (e : Evidence) :
    review check_6de722df97af_11 e = outcome check_6de722df97af_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6de722df97af_11.context = .yes ∧ e.party check_6de722df97af_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6de722df97af_11.action = .yes ∧ qualification check_6de722df97af_11 e = .yes :=
  review_iff check_6de722df97af_11 e
example : tests check_6de722df97af_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

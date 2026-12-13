import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第十四条（节选）　用人单位与工会或者职工代表签订集体合同的，农民工享有集体合同规定的权利，
明文权利的行使记录
-/
def check_18d161dd8ce5_14 : Rule :=
  ⟨"用人单位与工会或者职工代表签订集体合同的，农民工", "本分句依上下文确定的适用主体", "", "集体合同规定", .right⟩
theorem rule_18d161dd8ce5_14 (e : Evidence) :
    review check_18d161dd8ce5_14 e = outcome check_18d161dd8ce5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_18d161dd8ce5_14.context = .yes ∧ e.party check_18d161dd8ce5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18d161dd8ce5_14.action = .yes ∧ qualification check_18d161dd8ce5_14 e = .yes :=
  review_iff check_18d161dd8ce5_14 e
example : tests check_18d161dd8ce5_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第六条（节选）　公民、法人和其他组织有保护抗旱设施和参加抗旱的义务，
明文义务的履行记录
-/
def check_8f1c61244536_6 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "保护抗旱设施和参加抗旱", .duty⟩
theorem rule_8f1c61244536_6 (e : Evidence) :
    review check_8f1c61244536_6 e = outcome check_8f1c61244536_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f1c61244536_6.context = .yes ∧ e.party check_8f1c61244536_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f1c61244536_6.action = .yes ∧ qualification check_8f1c61244536_6 e = .yes :=
  review_iff check_8f1c61244536_6 e
example : tests check_8f1c61244536_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

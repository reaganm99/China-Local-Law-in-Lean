import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第六条（节选）　镇人民政府、街道办事处、居（村）民委员会应当配合有关部门做好养犬管理工作，依法调解因养犬引起的纠纷。
适用语境与履行义务
-/
def check_46551f9efa12_6 : Rule :=
  ⟨"镇人民政府、街道办事处、居（村）民委员会", "镇人民政府、街道办事处、居（村）民委员会", "", "配合有关部门做好养犬管理工作，依法调解因养犬引起的纠纷", .duty⟩
theorem rule_46551f9efa12_6 (e : Evidence) :
    review check_46551f9efa12_6 e = outcome check_46551f9efa12_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_46551f9efa12_6.context = .yes ∧ e.party check_46551f9efa12_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46551f9efa12_6.action = .yes ∧ qualification check_46551f9efa12_6 e = .yes :=
  review_iff check_46551f9efa12_6 e
example : tests check_46551f9efa12_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第九条（节选）　对制止犬只伤人、举报违法养犬行为、提供无主犬只线索，经查证属实的，有关部门可以视情形给予适当奖励。
适用语境与选择办理
-/
def check_46551f9efa12_9 : Rule :=
  ⟨"对制止犬只伤人、举报违法养犬行为、提供无主犬只线索，经查证属实的", "有关部门", "", "视情形给予适当奖励", .choice⟩
theorem rule_46551f9efa12_9 (e : Evidence) :
    review check_46551f9efa12_9 e = outcome check_46551f9efa12_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_46551f9efa12_9.context = .yes ∧ e.party check_46551f9efa12_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46551f9efa12_9.action = .yes ∧ qualification check_46551f9efa12_9 e = .yes :=
  review_iff check_46551f9efa12_9 e
example : tests check_46551f9efa12_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

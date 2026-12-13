import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二十一条（节选）　市、县（区）人民政府农业农村主管部门和农作物种质资源繁育基地的管理者、使用者应当履行耕地保护责任。
同一主体整组行为的履行义务
-/
def check_edde271e7cee_21 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府农业农村主管部门和农作物种质资源繁育基地的管理者、使用者", "", "履行耕地保护责任", .duty⟩
theorem rule_edde271e7cee_21 (e : Evidence) :
    review check_edde271e7cee_21 e = outcome check_edde271e7cee_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_edde271e7cee_21.context = .yes ∧ e.party check_edde271e7cee_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edde271e7cee_21.action = .yes ∧ qualification check_edde271e7cee_21 e = .yes :=
  review_iff check_edde271e7cee_21 e
example : tests check_edde271e7cee_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第十八条（节选）　泰山景区管委会应当对泰山景区内古树名木进行定期普查、监测，登记造册，建立保护档案。
适用语境与履行义务
-/
def check_5d28ef99fd9b_18 : Rule :=
  ⟨"泰山景区管委会", "泰山景区管委会", "", "对泰山景区内古树名木进行定期普查、监测，登记造册，建立保护档案", .duty⟩
theorem rule_5d28ef99fd9b_18 (e : Evidence) :
    review check_5d28ef99fd9b_18 e = outcome check_5d28ef99fd9b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d28ef99fd9b_18.context = .yes ∧ e.party check_5d28ef99fd9b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d28ef99fd9b_18.action = .yes ∧ qualification check_5d28ef99fd9b_18 e = .yes :=
  review_iff check_5d28ef99fd9b_18 e
example : tests check_5d28ef99fd9b_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第十九条（节选）　泰山景区管委会应当合理划定禁火期和禁火区，并向社会公布。
适用语境与履行义务
-/
def check_5d28ef99fd9b_19 : Rule :=
  ⟨"泰山景区管委会", "泰山景区管委会", "", "合理划定禁火期和禁火区，并向社会公布", .duty⟩
theorem rule_5d28ef99fd9b_19 (e : Evidence) :
    review check_5d28ef99fd9b_19 e = outcome check_5d28ef99fd9b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d28ef99fd9b_19.context = .yes ∧ e.party check_5d28ef99fd9b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d28ef99fd9b_19.action = .yes ∧ qualification check_5d28ef99fd9b_19 e = .yes :=
  review_iff check_5d28ef99fd9b_19 e
example : tests check_5d28ef99fd9b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

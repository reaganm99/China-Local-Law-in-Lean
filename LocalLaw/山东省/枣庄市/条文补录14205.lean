import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第十八条（节选）　学校应当在校门口划设醒目的安全区域，设置符合防冲撞设施建设标准的拒马、隔离墩或者升降柱等硬质防冲撞设施。
适用语境与履行义务
-/
def check_97450335b7fc_18 : Rule :=
  ⟨"学校", "学校", "", "在校门口划设醒目的安全区域，设置符合防冲撞设施建设标准的拒马、隔离墩或者升降柱等硬质防冲撞设施", .duty⟩
theorem rule_97450335b7fc_18 (e : Evidence) :
    review check_97450335b7fc_18 e = outcome check_97450335b7fc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_97450335b7fc_18.context = .yes ∧ e.party check_97450335b7fc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97450335b7fc_18.action = .yes ∧ qualification check_97450335b7fc_18 e = .yes :=
  review_iff check_97450335b7fc_18 e
example : tests check_97450335b7fc_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第四十九条（节选）　人民法院、人民检察院应当坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益。
适用语境与履行义务
-/
def check_41a42e14d482_49 : Rule :=
  ⟨"人民法院、人民检察院", "人民法院、人民检察院", "", "坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益", .duty⟩
theorem rule_41a42e14d482_49 (e : Evidence) :
    review check_41a42e14d482_49 e = outcome check_41a42e14d482_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_41a42e14d482_49.context = .yes ∧ e.party check_41a42e14d482_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41a42e14d482_49.action = .yes ∧ qualification check_41a42e14d482_49 e = .yes :=
  review_iff check_41a42e14d482_49 e
example : tests check_41a42e14d482_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

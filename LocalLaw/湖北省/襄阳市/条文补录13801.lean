import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第十九条（节选）　国有历史建筑的修缮和维护由使用人负责，非国有历史建筑的修缮和维护由所有权人负责，市人民政府、襄城区人民政府可以适当给予资金补助和技术支持。
适用语境与选择办理
-/
def check_afa446c5bbe6_19 : Rule :=
  ⟨"国有历史建筑的修缮和维护由使用人负责，非国有历史建筑的修缮和维护由所有权人负责", "市人民政府、襄城区人民政府", "", "适当给予资金补助和技术支持", .choice⟩
theorem rule_afa446c5bbe6_19 (e : Evidence) :
    review check_afa446c5bbe6_19 e = outcome check_afa446c5bbe6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_afa446c5bbe6_19.context = .yes ∧ e.party check_afa446c5bbe6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afa446c5bbe6_19.action = .yes ∧ qualification check_afa446c5bbe6_19 e = .yes :=
  review_iff check_afa446c5bbe6_19 e
example : tests check_afa446c5bbe6_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文节选
第七条（节选）　已经建成的工业项目应当限期有序退出。
适用语境与履行义务
-/
def check_af7edc5a3775_7 : Rule :=
  ⟨"已经建成的工业项目", "已经建成的工业项目", "", "限期有序退出", .duty⟩
theorem rule_af7edc5a3775_7 (e : Evidence) :
    review check_af7edc5a3775_7 e = outcome check_af7edc5a3775_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_af7edc5a3775_7.context = .yes ∧ e.party check_af7edc5a3775_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af7edc5a3775_7.action = .yes ∧ qualification check_af7edc5a3775_7 e = .yes :=
  review_iff check_af7edc5a3775_7 e
example : tests check_af7edc5a3775_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

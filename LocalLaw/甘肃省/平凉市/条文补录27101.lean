import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第五条（节选）　除市人民代表大会及其常务委员会依法制定地方性法规、市人民政府依法制定规章外，其他机关、团体和社会组织不得制定发布带有立法性质的文件。
整句前提与禁止行为
-/
def check_3b295c1678ae_5 : Rule :=
  ⟨"除市人民代表大会及其常务委员会依法制定地方性法规、市人民政府依法制定规章外", "其他机关、团体和社会组织", "", "制定发布带有立法性质的文件", .ban⟩
theorem rule_3b295c1678ae_5 (e : Evidence) :
    review check_3b295c1678ae_5 e = outcome check_3b295c1678ae_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b295c1678ae_5.context = .yes ∧ e.party check_3b295c1678ae_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b295c1678ae_5.action = .yes ∧ qualification check_3b295c1678ae_5 e = .yes :=
  review_iff check_3b295c1678ae_5 e
example : tests check_3b295c1678ae_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

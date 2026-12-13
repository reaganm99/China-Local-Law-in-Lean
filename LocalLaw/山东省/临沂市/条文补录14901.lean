import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第四十七条（节选）　医疗机构可以依法设立养老机构、转型为医养结合机构或者建设运营养老服务设施，为老年人提供养老服务。
明示主体的整句选择办理
-/
def check_dfa819ccc36d_47 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "依法设立养老机构、转型为医养结合机构或者建设运营养老服务设施，为老年人提供养老服务", .choice⟩
theorem rule_dfa819ccc36d_47 (e : Evidence) :
    review check_dfa819ccc36d_47 e = outcome check_dfa819ccc36d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfa819ccc36d_47.context = .yes ∧ e.party check_dfa819ccc36d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfa819ccc36d_47.action = .yes ∧ qualification check_dfa819ccc36d_47 e = .yes :=
  review_iff check_dfa819ccc36d_47 e
example : tests check_dfa819ccc36d_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

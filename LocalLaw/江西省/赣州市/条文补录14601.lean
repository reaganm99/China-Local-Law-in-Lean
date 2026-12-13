import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第十四条（节选）　各级人民政府及有关部门应当坚持严格执法与包容审慎监管相结合，建立健全行政裁量权基准制度，实行行政执法公示、执法全过程记录、重大执法决定法制审核制度，落实依法不予行政处罚、从轻或者减轻行政处罚以及不采取行政强制措施等相关规定，依法及时纠正违法或者不当的行政执法行为，预防和减少矛盾纠纷的产生。
适用语境与履行义务
-/
def check_12aaa2da370d_14 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "", "坚持严格执法与包容审慎监管相结合，建立健全行政裁量权基准制度，实行行政执法公示、执法全过程记录、重大执法决定法制审核制度，落实依法不予行政处罚、从轻或者减轻行政处罚以及不采取行政强制措施等相关规定，依法及时纠正违法或者不当的行政执法行为，预防和减少矛盾纠纷的产生", .duty⟩
theorem rule_12aaa2da370d_14 (e : Evidence) :
    review check_12aaa2da370d_14 e = outcome check_12aaa2da370d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_12aaa2da370d_14.context = .yes ∧ e.party check_12aaa2da370d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12aaa2da370d_14.action = .yes ∧ qualification check_12aaa2da370d_14 e = .yes :=
  review_iff check_12aaa2da370d_14 e
example : tests check_12aaa2da370d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

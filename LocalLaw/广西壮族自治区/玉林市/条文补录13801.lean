import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第六十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会，县（市、区）人民代表大会常务委员会可以书面向市人民代表大会常务委员会提出地方性法规解释要求。
限定方式与选择办理
-/
def check_ff8c0b74d175_61 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会", "县（市、区）人民代表大会常务委员会", "书面", "向市人民代表大会常务委员会提出地方性法规解释要求", .choice⟩
theorem rule_ff8c0b74d175_61 (e : Evidence) :
    review check_ff8c0b74d175_61 e = outcome check_ff8c0b74d175_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff8c0b74d175_61.context = .yes ∧ e.party check_ff8c0b74d175_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff8c0b74d175_61.action = .yes ∧ qualification check_ff8c0b74d175_61 e = .yes :=
  review_iff check_ff8c0b74d175_61 e
example : tests check_ff8c0b74d175_61 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement

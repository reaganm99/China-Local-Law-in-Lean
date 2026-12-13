import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第十二条（节选）　在市人民代表大会闭会期间，经过代表总数五分之一以上代表提议，可以提议临时召集市人民代表大会会议。
适用语境与选择办理
-/
def check_fc288d91b5cd_12 : Rule :=
  ⟨"在市人民代表大会闭会期间，经过代表总数五分之一以上代表提议", "在市人民代表大会闭会期间，经过代表总数五分之一以上代表提议", "", "提议临时召集市人民代表大会会议", .choice⟩
theorem rule_fc288d91b5cd_12 (e : Evidence) :
    review check_fc288d91b5cd_12 e = outcome check_fc288d91b5cd_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc288d91b5cd_12.context = .yes ∧ e.party check_fc288d91b5cd_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc288d91b5cd_12.action = .yes ∧ qualification check_fc288d91b5cd_12 e = .yes :=
  review_iff check_fc288d91b5cd_12 e
example : tests check_fc288d91b5cd_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第五十九条（节选）　市辖县（区）人民代表大会代表工作可以参照本条例。
适用语境与选择办理
-/
def check_fc288d91b5cd_59 : Rule :=
  ⟨"市辖县（区）人民代表大会代表工作", "市辖县（区）人民代表大会代表工作", "", "参照本条例", .choice⟩
theorem rule_fc288d91b5cd_59 (e : Evidence) :
    review check_fc288d91b5cd_59 e = outcome check_fc288d91b5cd_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc288d91b5cd_59.context = .yes ∧ e.party check_fc288d91b5cd_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc288d91b5cd_59.action = .yes ∧ qualification check_fc288d91b5cd_59 e = .yes :=
  review_iff check_fc288d91b5cd_59 e
example : tests check_fc288d91b5cd_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

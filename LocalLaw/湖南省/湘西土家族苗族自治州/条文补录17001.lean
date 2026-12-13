import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第二十一条（节选）　必要时，州、县（市）人民政府可以采取交通管制、决定停工停业停课、临时征用应急救援所需设备、设施、场地、交通工具等应急处置措施。
同一主体整组行为的选择办理
-/
def check_3245bf218c37_21 : Rule :=
  ⟨"必要时", "州、县（市）人民政府", "", "采取交通管制、决定停工停业停课、临时征用应急救援所需设备、设施、场地、交通工具等应急处置措施", .choice⟩
theorem rule_3245bf218c37_21 (e : Evidence) :
    review check_3245bf218c37_21 e = outcome check_3245bf218c37_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_21.context = .yes ∧ e.party check_3245bf218c37_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_21.action = .yes ∧ qualification check_3245bf218c37_21 e = .yes :=
  review_iff check_3245bf218c37_21 e
example : tests check_3245bf218c37_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第二十五条（节选）　【灾后调查评估】气象灾害应急处置工作结束后，灾害发生地本级人民政府应当组织有关部门、单位对气象灾害进行调查与评估，制定恢复重建计划，并向上一级人民政府报告。
同一主体整组行为的履行义务
-/
def check_3245bf218c37_25 : Rule :=
  ⟨"【灾后调查评估】气象灾害应急处置工作结束后", "灾害发生地本级人民政府", "", "组织有关部门、单位对气象灾害进行调查与评估，制定恢复重建计划，并向上一级人民政府报告", .duty⟩
theorem rule_3245bf218c37_25 (e : Evidence) :
    review check_3245bf218c37_25 e = outcome check_3245bf218c37_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_25.context = .yes ∧ e.party check_3245bf218c37_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_25.action = .yes ∧ qualification check_3245bf218c37_25 e = .yes :=
  review_iff check_3245bf218c37_25 e
example : tests check_3245bf218c37_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第二十六条（节选）　【应急处置信息传播】任何单位和个人不得编造或者传播有关气象灾害事态发展和应急处置工作的虚假信息。
同一主体整组行为的禁止行为
-/
def check_3245bf218c37_26 : Rule :=
  ⟨"本条适用范围与共同条件", "【应急处置信息传播】任何单位和个人", "", "编造或者传播有关气象灾害事态发展和应急处置工作的虚假信息", .ban⟩
theorem rule_3245bf218c37_26 (e : Evidence) :
    review check_3245bf218c37_26 e = outcome check_3245bf218c37_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_26.context = .yes ∧ e.party check_3245bf218c37_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_26.action = .yes ∧ qualification check_3245bf218c37_26 e = .yes :=
  review_iff check_3245bf218c37_26 e
example : tests check_3245bf218c37_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

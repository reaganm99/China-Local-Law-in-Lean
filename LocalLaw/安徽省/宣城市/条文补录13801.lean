import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第二十三条（节选）　业主大会、业主委员会应当配合居（村）民委员会依法履行自治管理职责。
适用语境与履行义务
-/
def check_dab41733de86_23 : Rule :=
  ⟨"业主大会、业主委员会", "业主大会、业主委员会", "", "配合居（村）民委员会依法履行自治管理职责", .duty⟩
theorem rule_dab41733de86_23 (e : Evidence) :
    review check_dab41733de86_23 e = outcome check_dab41733de86_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_dab41733de86_23.context = .yes ∧ e.party check_dab41733de86_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dab41733de86_23.action = .yes ∧ qualification check_dab41733de86_23 e = .yes :=
  review_iff check_dab41733de86_23 e
example : tests check_dab41733de86_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第四十五条（节选）　建设单位尚未出售的车位、车库，不得以只售不租为由拒绝出租给业主、物业使用人停放车辆。
适用语境与禁止行为
-/
def check_dab41733de86_45 : Rule :=
  ⟨"建设单位尚未出售的车位、车库", "建设单位尚未出售的车位、车库", "", "以只售不租为由拒绝出租给业主、物业使用人停放车辆", .ban⟩
theorem rule_dab41733de86_45 (e : Evidence) :
    review check_dab41733de86_45 e = outcome check_dab41733de86_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_dab41733de86_45.context = .yes ∧ e.party check_dab41733de86_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dab41733de86_45.action = .yes ∧ qualification check_dab41733de86_45 e = .yes :=
  review_iff check_dab41733de86_45 e
example : tests check_dab41733de86_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

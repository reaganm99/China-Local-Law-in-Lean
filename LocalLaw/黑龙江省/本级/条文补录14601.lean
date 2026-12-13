import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第四十一条（节选）　县级以上人民政府及其派出机构和有关部门可以在不违反现行法律法规的前提下，通过提供公共产品抵顶优惠政策兑现、以会签方式确认前置要件、补办手续等方式处置未按期有效解决事项。
适用语境与选择办理
-/
def check_d525f3e32ae3_41 : Rule :=
  ⟨"县级以上人民政府及其派出机构和有关部门", "县级以上人民政府及其派出机构和有关部门", "", "在不违反现行法律法规的前提下，通过提供公共产品抵顶优惠政策兑现、以会签方式确认前置要件、补办手续等方式处置未按期有效解决事项", .choice⟩
theorem rule_d525f3e32ae3_41 (e : Evidence) :
    review check_d525f3e32ae3_41 e = outcome check_d525f3e32ae3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_d525f3e32ae3_41.context = .yes ∧ e.party check_d525f3e32ae3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d525f3e32ae3_41.action = .yes ∧ qualification check_d525f3e32ae3_41 e = .yes :=
  review_iff check_d525f3e32ae3_41 e
example : tests check_d525f3e32ae3_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

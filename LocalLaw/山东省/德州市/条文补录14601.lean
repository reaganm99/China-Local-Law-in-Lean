import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第十二条（节选）　市、县（市、区）人民政府及其体育主管部门应当扶持、加强农村公共体育场地设施建设，支持村民委员会、农村集体经济组织利用农村公共文化设施、村内闲置建筑以及室外公共场地等场所，根据农村生产劳动和生活习惯，因地制宜建设和配置健身步道、球类设施、器械类设施等公共体育场地设施。
适用语境与履行义务
-/
def check_01a8c92a13f5_12 : Rule :=
  ⟨"市、县（市、区）人民政府及其体育主管部门", "市、县（市、区）人民政府及其体育主管部门", "", "扶持、加强农村公共体育场地设施建设，支持村民委员会、农村集体经济组织利用农村公共文化设施、村内闲置建筑以及室外公共场地等场所，根据农村生产劳动和生活习惯，因地制宜建设和配置健身步道、球类设施、器械类设施等公共体育场地设施", .duty⟩
theorem rule_01a8c92a13f5_12 (e : Evidence) :
    review check_01a8c92a13f5_12 e = outcome check_01a8c92a13f5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a8c92a13f5_12.context = .yes ∧ e.party check_01a8c92a13f5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a8c92a13f5_12.action = .yes ∧ qualification check_01a8c92a13f5_12 e = .yes :=
  review_iff check_01a8c92a13f5_12 e
example : tests check_01a8c92a13f5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第二十八条（节选）　公安、民政、卫生健康、生态环境、交通运输、文化和旅游、市场监管、城市管理、网信等部门应当建立不文明行为信息共享和联合执法机制，建立健全日常检查制度，及时发现、制止、治理相关领域的不文明行为。
明示主体的整句履行义务
-/
def check_230b6b215b5e_28 : Rule :=
  ⟨"公安、民政、卫生健康、生态环境、交通运输、文化和旅游、市场监管、城市管理、网信等部门", "公安、民政、卫生健康、生态环境、交通运输、文化和旅游、市场监管、城市管理、网信等部门", "", "建立不文明行为信息共享和联合执法机制，建立健全日常检查制度，及时发现、制止、治理相关领域的不文明行为", .duty⟩
theorem rule_230b6b215b5e_28 (e : Evidence) :
    review check_230b6b215b5e_28 e = outcome check_230b6b215b5e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_230b6b215b5e_28.context = .yes ∧ e.party check_230b6b215b5e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_230b6b215b5e_28.action = .yes ∧ qualification check_230b6b215b5e_28 e = .yes :=
  review_iff check_230b6b215b5e_28 e
example : tests check_230b6b215b5e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

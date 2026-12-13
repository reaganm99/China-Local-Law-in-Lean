import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第六条（节选）　市、县（市、区）人民政府发展和改革、教育、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、文化广电旅游体育、卫生健康、市场监督、城市管理和综合执法、网络安全与信息化等部门应当按照各自职责分工，共同做好文明行为促进工作。
同一主体整组行为的履行义务
-/
def check_72aa8655c830_6 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府发展和改革、教育、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、文化广电旅游体育、卫生健康、市场监督、城市管理和综合执法、网络安全与信息化等部门", "", "按照各自职责分工，共同做好文明行为促进工作", .duty⟩
theorem rule_72aa8655c830_6 (e : Evidence) :
    review check_72aa8655c830_6 e = outcome check_72aa8655c830_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_72aa8655c830_6.context = .yes ∧ e.party check_72aa8655c830_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72aa8655c830_6.action = .yes ∧ qualification check_72aa8655c830_6 e = .yes :=
  review_iff check_72aa8655c830_6 e
example : tests check_72aa8655c830_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

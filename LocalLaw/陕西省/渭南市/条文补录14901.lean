import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第二十三条（节选）　城市道路、排水、园林等相关部门和单位应当按照职责，在城市雨水行泄通道、易发生内涝路段、地下通道和城市绿地中的湿塘、雨水湿地等易发生危险区域设置警示标识标牌，落实应急处理措施，确保安全。
明示主体的整句履行义务
-/
def check_8e637a517c4f_23 : Rule :=
  ⟨"城市道路、排水、园林等相关部门和单位", "城市道路、排水、园林等相关部门和单位", "", "按照职责，在城市雨水行泄通道、易发生内涝路段、地下通道和城市绿地中的湿塘、雨水湿地等易发生危险区域设置警示标识标牌，落实应急处理措施，确保安全", .duty⟩
theorem rule_8e637a517c4f_23 (e : Evidence) :
    review check_8e637a517c4f_23 e = outcome check_8e637a517c4f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e637a517c4f_23.context = .yes ∧ e.party check_8e637a517c4f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e637a517c4f_23.action = .yes ∧ qualification check_8e637a517c4f_23 e = .yes :=
  review_iff check_8e637a517c4f_23 e
example : tests check_8e637a517c4f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

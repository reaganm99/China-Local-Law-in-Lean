import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第二十条（节选）　海绵城市设施运行维护责任人应当针对城市雨水行泄通道、易发生内涝路段、下穿隧道、调节塘等存在安全隐患的海绵城市设施及服务区域，制定应急处理预案。
明示主体的整句履行义务
-/
def check_5e4999fb96d6_20 : Rule :=
  ⟨"海绵城市设施运行维护责任人", "海绵城市设施运行维护责任人", "", "针对城市雨水行泄通道、易发生内涝路段、下穿隧道、调节塘等存在安全隐患的海绵城市设施及服务区域，制定应急处理预案", .duty⟩
theorem rule_5e4999fb96d6_20 (e : Evidence) :
    review check_5e4999fb96d6_20 e = outcome check_5e4999fb96d6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e4999fb96d6_20.context = .yes ∧ e.party check_5e4999fb96d6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e4999fb96d6_20.action = .yes ∧ qualification check_5e4999fb96d6_20 e = .yes :=
  review_iff check_5e4999fb96d6_20 e
example : tests check_5e4999fb96d6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第三十一条（节选）　公安机关交通管理部门、交通运输管理部门和城市管理综合执法部门应当根据道路交通情况，在非机动车道设置电动自行车的限速提示。
明示主体的整句履行义务
-/
def check_005da758baf8_31 : Rule :=
  ⟨"公安机关交通管理部门、交通运输管理部门和城市管理综合执法部门", "公安机关交通管理部门、交通运输管理部门和城市管理综合执法部门", "", "根据道路交通情况，在非机动车道设置电动自行车的限速提示", .duty⟩
theorem rule_005da758baf8_31 (e : Evidence) :
    review check_005da758baf8_31 e = outcome check_005da758baf8_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_005da758baf8_31.context = .yes ∧ e.party check_005da758baf8_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_005da758baf8_31.action = .yes ∧ qualification check_005da758baf8_31 e = .yes :=
  review_iff check_005da758baf8_31 e
example : tests check_005da758baf8_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

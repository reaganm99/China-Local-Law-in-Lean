import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第三十六条（节选）　卫生健康、医疗保障、民政部门应当支持养老机构设立医疗服务机构，将符合条件的医疗机构纳入医保定点范围。
明示主体的整句履行义务
-/
def check_9fdd23174186_36 : Rule :=
  ⟨"卫生健康、医疗保障、民政部门", "卫生健康、医疗保障、民政部门", "", "支持养老机构设立医疗服务机构，将符合条件的医疗机构纳入医保定点范围", .duty⟩
theorem rule_9fdd23174186_36 (e : Evidence) :
    review check_9fdd23174186_36 e = outcome check_9fdd23174186_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fdd23174186_36.context = .yes ∧ e.party check_9fdd23174186_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fdd23174186_36.action = .yes ∧ qualification check_9fdd23174186_36 e = .yes :=
  review_iff check_9fdd23174186_36 e
example : tests check_9fdd23174186_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

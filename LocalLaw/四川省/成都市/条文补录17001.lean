import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第二十二条（节选）　市和县（市、区）人民政府及有关部门应当建立健全智慧蓉城建设运行中的信息网络安全管理制度和安全责任制度，完善安全应急管理体系，保证安全技术措施与智慧蓉城建设项目同步规划、同步建设、同步使用，确保智慧蓉城信息网络稳定可靠和数据资源全生命周期安全。
同一主体整组行为的履行义务
-/
def check_ebf144c54044_22 : Rule :=
  ⟨"本条适用范围与共同条件", "市和县（市、区）人民政府及有关部门", "", "建立健全智慧蓉城建设运行中的信息网络安全管理制度和安全责任制度，完善安全应急管理体系，保证安全技术措施与智慧蓉城建设项目同步规划、同步建设、同步使用，确保智慧蓉城信息网络稳定可靠和数据资源全生命周期安全", .duty⟩
theorem rule_ebf144c54044_22 (e : Evidence) :
    review check_ebf144c54044_22 e = outcome check_ebf144c54044_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebf144c54044_22.context = .yes ∧ e.party check_ebf144c54044_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebf144c54044_22.action = .yes ∧ qualification check_ebf144c54044_22 e = .yes :=
  review_iff check_ebf144c54044_22 e
example : tests check_ebf144c54044_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

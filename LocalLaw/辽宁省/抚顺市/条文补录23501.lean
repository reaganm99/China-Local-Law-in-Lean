import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第三十六条（节选）　物业服务人应当按照物业服务合同和相关的服务标准、技术规范对物业进行管理，加强物业共用部位、共用设施设备运行状况的日常检查，依照法律、法规规定委托具备相应资质的检测机构对电梯、消防设施等特种设备进行定期检验检测并定期向业主委员会书面报告物业共用部位、共用设施设备运行状况。
同一事项的主体范围与履行义务
-/
def check_59f22f234ef8_36 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "物业服务人", "", "按照物业服务合同和相关的服务标准、技术规范对物业进行管理，加强物业共用部位、共用设施设备运行状况的日常检查，依照法律、法规规定委托具备相应资质的检测机构对电梯、消防设施等特种设备进行定期检验检测并定期向业主委员会书面报告物业共用部位、共用设施设备运行状况", .duty⟩
theorem rule_59f22f234ef8_36 (e : Evidence) :
    review check_59f22f234ef8_36 e = outcome check_59f22f234ef8_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_59f22f234ef8_36.context = .yes ∧ e.party check_59f22f234ef8_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59f22f234ef8_36.action = .yes ∧ qualification check_59f22f234ef8_36 e = .yes :=
  review_iff check_59f22f234ef8_36 e
example : tests check_59f22f234ef8_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

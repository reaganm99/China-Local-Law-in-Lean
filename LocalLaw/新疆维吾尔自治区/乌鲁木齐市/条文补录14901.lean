import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第十一条（节选）　消防安全重点单位可以根据实际需要聘请注册消防工程师或者委托消防技术服务机构参与消防工作。
明示主体的整句选择办理
-/
def check_1750f1c76530_11 : Rule :=
  ⟨"消防安全重点单位", "消防安全重点单位", "", "根据实际需要聘请注册消防工程师或者委托消防技术服务机构参与消防工作", .choice⟩
theorem rule_1750f1c76530_11 (e : Evidence) :
    review check_1750f1c76530_11 e = outcome check_1750f1c76530_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1750f1c76530_11.context = .yes ∧ e.party check_1750f1c76530_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1750f1c76530_11.action = .yes ∧ qualification check_1750f1c76530_11 e = .yes :=
  review_iff check_1750f1c76530_11 e
example : tests check_1750f1c76530_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第三十八条（节选）　卫生健康、生态环境、城市管理、林业和草原等部门应当在各自职责范围内，加强对医疗废物和生活垃圾收运处置的监督管理，防止危害公众健康、污染环境。
明示主体的整句履行义务
-/
def check_69ddfbab9c65_38 : Rule :=
  ⟨"卫生健康、生态环境、城市管理、林业和草原等部门", "卫生健康、生态环境、城市管理、林业和草原等部门", "", "在各自职责范围内，加强对医疗废物和生活垃圾收运处置的监督管理，防止危害公众健康、污染环境", .duty⟩
theorem rule_69ddfbab9c65_38 (e : Evidence) :
    review check_69ddfbab9c65_38 e = outcome check_69ddfbab9c65_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_69ddfbab9c65_38.context = .yes ∧ e.party check_69ddfbab9c65_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69ddfbab9c65_38.action = .yes ∧ qualification check_69ddfbab9c65_38 e = .yes :=
  review_iff check_69ddfbab9c65_38 e
example : tests check_69ddfbab9c65_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

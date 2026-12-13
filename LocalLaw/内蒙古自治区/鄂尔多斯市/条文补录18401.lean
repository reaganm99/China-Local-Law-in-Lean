import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第十条（节选）　养老服务设施应当按照国家和自治区规定的建设标准、设计规范进行建设，
首项明确行为的履行义务
-/
def check_9f28d338bd12_10 : Rule :=
  ⟨"本条适用范围与共同条件", "养老服务设施", "", "按照国家和自治区规定的建设标准、设计规范进行建设", .duty⟩
theorem rule_9f28d338bd12_10 (e : Evidence) :
    review check_9f28d338bd12_10 e = outcome check_9f28d338bd12_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f28d338bd12_10.context = .yes ∧ e.party check_9f28d338bd12_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f28d338bd12_10.action = .yes ∧ qualification check_9f28d338bd12_10 e = .yes :=
  review_iff check_9f28d338bd12_10 e
example : tests check_9f28d338bd12_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第二十二条（节选）　市、旗区人民政府应当加强煤矸石和煤田自燃治理，
首项明确行为的履行义务
-/
def check_b092dfed780c_22 : Rule :=
  ⟨"本条适用范围与共同条件", "市、旗区人民政府", "", "加强煤矸石和煤田自燃治理", .duty⟩
theorem rule_b092dfed780c_22 (e : Evidence) :
    review check_b092dfed780c_22 e = outcome check_b092dfed780c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b092dfed780c_22.context = .yes ∧ e.party check_b092dfed780c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b092dfed780c_22.action = .yes ∧ qualification check_b092dfed780c_22 e = .yes :=
  review_iff check_b092dfed780c_22 e
example : tests check_b092dfed780c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第十二条（节选）　市、有关旗区人民政府农牧主管部门应当提供技术指导，
首项明确行为的履行义务
-/
def check_64b1d751ff19_12 : Rule :=
  ⟨"本条适用范围与共同条件", "市、有关旗区人民政府农牧主管部门", "", "提供技术指导", .duty⟩
theorem rule_64b1d751ff19_12 (e : Evidence) :
    review check_64b1d751ff19_12 e = outcome check_64b1d751ff19_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_64b1d751ff19_12.context = .yes ∧ e.party check_64b1d751ff19_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64b1d751ff19_12.action = .yes ∧ qualification check_64b1d751ff19_12 e = .yes :=
  review_iff check_64b1d751ff19_12 e
example : tests check_64b1d751ff19_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

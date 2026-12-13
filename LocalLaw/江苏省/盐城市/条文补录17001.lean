import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第十六条（节选）　采矿、金属冶炼、建筑施工、船舶制造修理拆解、道路运输单位和危险物品的生产、经营、储存单位，以及粉尘涉爆、涉氨制冷作业单位的主要负责人、分管安全生产的负责人以及其他安全生产管理人员，应当通过负有安全生产监督管理职责的主管部门的安全生产知识和管理能力考核。
同一主体整组行为的履行义务
-/
def check_0919c8706069_16 : Rule :=
  ⟨"采矿、金属冶炼、建筑施工、船舶制造修理拆解、道路运输单位和危险物品的生产、经营、储存单位", "以及粉尘涉爆、涉氨制冷作业单位的主要负责人、分管安全生产的负责人以及其他安全生产管理人员", "", "通过负有安全生产监督管理职责的主管部门的安全生产知识和管理能力考核", .duty⟩
theorem rule_0919c8706069_16 (e : Evidence) :
    review check_0919c8706069_16 e = outcome check_0919c8706069_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0919c8706069_16.context = .yes ∧ e.party check_0919c8706069_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0919c8706069_16.action = .yes ∧ qualification check_0919c8706069_16 e = .yes :=
  review_iff check_0919c8706069_16 e
example : tests check_0919c8706069_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第三十四条（节选）　电梯检验、检测机构应当按照法律、法规以及安全技术规范和标准要求开展检验、检测工作，客观、公正、及时出具检验、检测报告，对检验、检测结果和鉴定结论负责。
同一主体整组行为的履行义务
-/
def check_47ce0af61449_34 : Rule :=
  ⟨"本条适用范围与共同条件", "电梯检验、检测机构", "", "按照法律、法规以及安全技术规范和标准要求开展检验、检测工作，客观、公正、及时出具检验、检测报告，对检验、检测结果和鉴定结论负责", .duty⟩
theorem rule_47ce0af61449_34 (e : Evidence) :
    review check_47ce0af61449_34 e = outcome check_47ce0af61449_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_47ce0af61449_34.context = .yes ∧ e.party check_47ce0af61449_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47ce0af61449_34.action = .yes ∧ qualification check_47ce0af61449_34 e = .yes :=
  review_iff check_47ce0af61449_34 e
example : tests check_47ce0af61449_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第三十一条（节选）　列入省市投资计划的重大项目，政务服务单位应当根据土地挂牌出让或者划拨时间，同步开展事项审查和开工前条件准备，为市场主体提供创新高效的审批服务，对同一阶段内有前置关系的审批事项在并联审批过程中按照规定同步办理，推动市场主体及早开工。
同一主体整组行为的履行义务
-/
def check_86e46b5115c1_31 : Rule :=
  ⟨"列入省市投资计划的重大项目", "政务服务单位", "", "根据土地挂牌出让或者划拨时间，同步开展事项审查和开工前条件准备，为市场主体提供创新高效的审批服务，对同一阶段内有前置关系的审批事项在并联审批过程中按照规定同步办理，推动市场主体及早开工", .duty⟩
theorem rule_86e46b5115c1_31 (e : Evidence) :
    review check_86e46b5115c1_31 e = outcome check_86e46b5115c1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_86e46b5115c1_31.context = .yes ∧ e.party check_86e46b5115c1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86e46b5115c1_31.action = .yes ∧ qualification check_86e46b5115c1_31 e = .yes :=
  review_iff check_86e46b5115c1_31 e
example : tests check_86e46b5115c1_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

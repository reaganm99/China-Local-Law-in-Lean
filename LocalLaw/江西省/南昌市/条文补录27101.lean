import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第三十条（节选）　除公安机关、司法机关和市交通运输主管部门及其市客运管理机构依法执行公务外，其他任何单位和个人不得拦阻、扣押营运中的公共汽车电车客运车辆。
整句前提与禁止行为
-/
def check_abe2e8cb0423_30 : Rule :=
  ⟨"除公安机关、司法机关和市交通运输主管部门及其市客运管理机构依法执行公务外", "其他任何单位和个人", "", "拦阻、扣押营运中的公共汽车电车客运车辆", .ban⟩
theorem rule_abe2e8cb0423_30 (e : Evidence) :
    review check_abe2e8cb0423_30 e = outcome check_abe2e8cb0423_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_abe2e8cb0423_30.context = .yes ∧ e.party check_abe2e8cb0423_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abe2e8cb0423_30.action = .yes ∧ qualification check_abe2e8cb0423_30 e = .yes :=
  review_iff check_abe2e8cb0423_30 e
example : tests check_abe2e8cb0423_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

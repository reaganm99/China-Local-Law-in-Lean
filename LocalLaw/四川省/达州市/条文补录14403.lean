import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第三十五条（节选）　建设单位代为管理使用的人防工程、未交存建筑物及其附属设施的维修资金的自持或者待售物业，应当按物业面积分摊共有部分、共用设施设备保修期满后的维修、更新和改造费用。
适用语境与履行义务
-/
def check_098003c0081d_35 : Rule :=
  ⟨"建设单位代为管理使用的人防工程、未交存建筑物及其附属设施的维修资金的自持或者待售物业", "建设单位代为管理使用的人防工程、未交存建筑物及其附属设施的维修资金的自持或者待售物业", "", "按物业面积分摊共有部分、共用设施设备保修期满后的维修、更新和改造费用", .duty⟩
theorem rule_098003c0081d_35 (e : Evidence) :
    review check_098003c0081d_35 e = outcome check_098003c0081d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_098003c0081d_35.context = .yes ∧ e.party check_098003c0081d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_098003c0081d_35.action = .yes ∧ qualification check_098003c0081d_35 e = .yes :=
  review_iff check_098003c0081d_35 e
example : tests check_098003c0081d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

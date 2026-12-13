import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第四十条（节选）　公安机关交通管理部门、应急管理部门根据需要可以通过道路运输车辆动态信息公共服务平台，随时或者定期调取系统数据。
同一事项的主体范围与选择办理
-/
def check_d5ea0dcba52e_40 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "公安机关交通管理部门、应急管理部门根据需要", "", "通过道路运输车辆动态信息公共服务平台，随时或者定期调取系统数据", .choice⟩
theorem rule_d5ea0dcba52e_40 (e : Evidence) :
    review check_d5ea0dcba52e_40 e = outcome check_d5ea0dcba52e_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5ea0dcba52e_40.context = .yes ∧ e.party check_d5ea0dcba52e_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5ea0dcba52e_40.action = .yes ∧ qualification check_d5ea0dcba52e_40 e = .yes :=
  review_iff check_d5ea0dcba52e_40 e
example : tests check_d5ea0dcba52e_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

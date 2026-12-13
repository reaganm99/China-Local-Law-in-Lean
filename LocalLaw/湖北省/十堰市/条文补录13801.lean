import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第十二条（节选）　新建住宅小区内，建设单位应当按照规划建设车辆充电设施或者预留建设安装条件。
适用语境与履行义务
-/
def check_2c1429b4073b_12 : Rule :=
  ⟨"新建住宅小区内", "建设单位", "", "按照规划建设车辆充电设施或者预留建设安装条件", .duty⟩
theorem rule_2c1429b4073b_12 (e : Evidence) :
    review check_2c1429b4073b_12 e = outcome check_2c1429b4073b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c1429b4073b_12.context = .yes ∧ e.party check_2c1429b4073b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c1429b4073b_12.action = .yes ∧ qualification check_2c1429b4073b_12 e = .yes :=
  review_iff check_2c1429b4073b_12 e
example : tests check_2c1429b4073b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

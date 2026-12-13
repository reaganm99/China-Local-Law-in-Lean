import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第九条（节选）　市、县（区）人民政府及其城乡规划主管部门应当应用现代科技手段，加强基础地理信息和各类城乡规划数据库建设，建立城乡规划管理信息系统，促进各有关部门之间信息资源共建共享，对城乡规划实施动态监测，提高城乡规划信息化水平和管理效能。
明示主体的整句履行义务
-/
def check_0ad143170747_9 : Rule :=
  ⟨"市、县（区）人民政府及其城乡规划主管部门", "市、县（区）人民政府及其城乡规划主管部门", "", "应用现代科技手段，加强基础地理信息和各类城乡规划数据库建设，建立城乡规划管理信息系统，促进各有关部门之间信息资源共建共享，对城乡规划实施动态监测，提高城乡规划信息化水平和管理效能", .duty⟩
theorem rule_0ad143170747_9 (e : Evidence) :
    review check_0ad143170747_9 e = outcome check_0ad143170747_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad143170747_9.context = .yes ∧ e.party check_0ad143170747_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad143170747_9.action = .yes ∧ qualification check_0ad143170747_9 e = .yes :=
  review_iff check_0ad143170747_9 e
example : tests check_0ad143170747_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

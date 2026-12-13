import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第十四条（节选）　实行垂直管理的工作部门，在履行城市管理工作职责时，应当配合所在地县级以上人民政府或者城市管理委员会的调度指挥。
适用语境与履行义务
-/
def check_b173d151d448_14 : Rule :=
  ⟨"实行垂直管理的工作部门，在履行城市管理工作职责时", "实行垂直管理的工作部门，在履行城市管理工作职责时", "", "配合所在地县级以上人民政府或者城市管理委员会的调度指挥", .duty⟩
theorem rule_b173d151d448_14 (e : Evidence) :
    review check_b173d151d448_14 e = outcome check_b173d151d448_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b173d151d448_14.context = .yes ∧ e.party check_b173d151d448_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b173d151d448_14.action = .yes ∧ qualification check_b173d151d448_14 e = .yes :=
  review_iff check_b173d151d448_14 e
example : tests check_b173d151d448_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第二十一条（节选）　对中断交通的施工作业道路，施工单位应当维护建设项目施工路段出入口的交通秩序。
适用语境与履行义务
-/
def check_5d7f81370d13_21 : Rule :=
  ⟨"对中断交通的施工作业道路", "施工单位", "", "维护建设项目施工路段出入口的交通秩序", .duty⟩
theorem rule_5d7f81370d13_21 (e : Evidence) :
    review check_5d7f81370d13_21 e = outcome check_5d7f81370d13_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d7f81370d13_21.context = .yes ∧ e.party check_5d7f81370d13_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d7f81370d13_21.action = .yes ∧ qualification check_5d7f81370d13_21 e = .yes :=
  review_iff check_5d7f81370d13_21 e
example : tests check_5d7f81370d13_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

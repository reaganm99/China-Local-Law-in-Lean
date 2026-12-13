import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第十一条（节选）　市、县（市）自然资源和规划部门应当会同公安机关交通管理、住房城乡建设、城市管理等部门，根据国家有关规定、城乡交通发展情况和停车需求变化，科学合理确定新建、改建、扩建项目停车位配建标准并实行动态调整。
明示主体的整句履行义务
-/
def check_7604100afbcc_11 : Rule :=
  ⟨"市、县（市）自然资源和规划部门", "市、县（市）自然资源和规划部门", "", "会同公安机关交通管理、住房城乡建设、城市管理等部门，根据国家有关规定、城乡交通发展情况和停车需求变化，科学合理确定新建、改建、扩建项目停车位配建标准并实行动态调整", .duty⟩
theorem rule_7604100afbcc_11 (e : Evidence) :
    review check_7604100afbcc_11 e = outcome check_7604100afbcc_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7604100afbcc_11.context = .yes ∧ e.party check_7604100afbcc_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7604100afbcc_11.action = .yes ∧ qualification check_7604100afbcc_11 e = .yes :=
  review_iff check_7604100afbcc_11 e
example : tests check_7604100afbcc_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第十八条（节选）　公安机关交通管理部门可以在停车需求矛盾突出的居住小区周边，根据区域交通和周边停车设施使用状况，设置时段性道路停车泊位，并明确停放时段。
明示主体的整句选择办理
-/
def check_7604100afbcc_18 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "在停车需求矛盾突出的居住小区周边，根据区域交通和周边停车设施使用状况，设置时段性道路停车泊位，并明确停放时段", .choice⟩
theorem rule_7604100afbcc_18 (e : Evidence) :
    review check_7604100afbcc_18 e = outcome check_7604100afbcc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7604100afbcc_18.context = .yes ∧ e.party check_7604100afbcc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7604100afbcc_18.action = .yes ∧ qualification check_7604100afbcc_18 e = .yes :=
  review_iff check_7604100afbcc_18 e
example : tests check_7604100afbcc_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

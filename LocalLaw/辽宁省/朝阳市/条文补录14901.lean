import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第十五条（节选）　公安机关交通管理部门和城市管理综合行政执法部门应当每两年对设置道路停车泊位路段的交通状况评估一次，根据道路交通状况和周边停车需求变化，对道路停车泊位进行及时调整。
明示主体的整句履行义务
-/
def check_5464e99e9e12_15 : Rule :=
  ⟨"公安机关交通管理部门和城市管理综合行政执法部门", "公安机关交通管理部门和城市管理综合行政执法部门", "", "每两年对设置道路停车泊位路段的交通状况评估一次，根据道路交通状况和周边停车需求变化，对道路停车泊位进行及时调整", .duty⟩
theorem rule_5464e99e9e12_15 (e : Evidence) :
    review check_5464e99e9e12_15 e = outcome check_5464e99e9e12_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5464e99e9e12_15.context = .yes ∧ e.party check_5464e99e9e12_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5464e99e9e12_15.action = .yes ∧ qualification check_5464e99e9e12_15 e = .yes :=
  review_iff check_5464e99e9e12_15 e
example : tests check_5464e99e9e12_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

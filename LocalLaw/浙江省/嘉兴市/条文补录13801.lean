import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第三条（节选）　市、县（市、区）应当确定网格化服务管理主管部门，负责统筹协调、指导和监督网格化服务管理工作。
适用语境与履行义务
-/
def check_e11cdba5adc5_3 : Rule :=
  ⟨"市、县（市、区）", "市、县（市、区）", "", "确定网格化服务管理主管部门，负责统筹协调、指导和监督网格化服务管理工作", .duty⟩
theorem rule_e11cdba5adc5_3 (e : Evidence) :
    review check_e11cdba5adc5_3 e = outcome check_e11cdba5adc5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e11cdba5adc5_3.context = .yes ∧ e.party check_e11cdba5adc5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e11cdba5adc5_3.action = .yes ∧ qualification check_e11cdba5adc5_3 e = .yes :=
  review_iff check_e11cdba5adc5_3 e
example : tests check_e11cdba5adc5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第十条（节选）　城市临街建筑边界与道路红线之间区域内停车场的管理者负责施划区域路面维护、保养等工作，市政设施主管部门应当加强指导。
适用语境与履行义务
-/
def check_b6589fee1801_10 : Rule :=
  ⟨"城市临街建筑边界与道路红线之间区域内停车场的管理者负责施划区域路面维护、保养等工作", "市政设施主管部门", "", "加强指导", .duty⟩
theorem rule_b6589fee1801_10 (e : Evidence) :
    review check_b6589fee1801_10 e = outcome check_b6589fee1801_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6589fee1801_10.context = .yes ∧ e.party check_b6589fee1801_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6589fee1801_10.action = .yes ∧ qualification check_b6589fee1801_10 e = .yes :=
  review_iff check_b6589fee1801_10 e
example : tests check_b6589fee1801_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第七条（节选）　自然资源、住房和城乡建设主管部门应当会同公安机关交通管理、城市管理等部门按照相关规范和标准依法组织道路的规划、设计和建设工作。
明示主体的整句履行义务
-/
def check_ea365291c51e_7 : Rule :=
  ⟨"自然资源、住房和城乡建设主管部门", "自然资源、住房和城乡建设主管部门", "", "会同公安机关交通管理、城市管理等部门按照相关规范和标准依法组织道路的规划、设计和建设工作", .duty⟩
theorem rule_ea365291c51e_7 (e : Evidence) :
    review check_ea365291c51e_7 e = outcome check_ea365291c51e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea365291c51e_7.context = .yes ∧ e.party check_ea365291c51e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea365291c51e_7.action = .yes ∧ qualification check_ea365291c51e_7 e = .yes :=
  review_iff check_ea365291c51e_7 e
example : tests check_ea365291c51e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

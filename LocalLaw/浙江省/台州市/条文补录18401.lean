import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第二十八条（节选）　电梯生产单位、维护保养单位、管理责任人和检验、检测机构应当按照特种设备安全监督管理部门的要求报送电梯安全管理相关信息，
首项明确行为的履行义务
-/
def check_8fe19cdc3d45_28 : Rule :=
  ⟨"本条适用范围与共同条件", "电梯生产单位、维护保养单位、管理责任人和检验、检测机构", "", "按照特种设备安全监督管理部门的要求报送电梯安全管理相关信息", .duty⟩
theorem rule_8fe19cdc3d45_28 (e : Evidence) :
    review check_8fe19cdc3d45_28 e = outcome check_8fe19cdc3d45_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fe19cdc3d45_28.context = .yes ∧ e.party check_8fe19cdc3d45_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fe19cdc3d45_28.action = .yes ∧ qualification check_8fe19cdc3d45_28 e = .yes :=
  review_iff check_8fe19cdc3d45_28 e
example : tests check_8fe19cdc3d45_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第十三条（节选）　农业农村、林业主管部门应当会同饮用水水源保护范围内的乡（镇）人民政府推进农业绿色发展，
首项明确行为的履行义务
-/
def check_b34c6488b7fd_13 : Rule :=
  ⟨"本条适用范围与共同条件", "农业农村、林业主管部门", "", "会同饮用水水源保护范围内的乡（镇）人民政府推进农业绿色发展", .duty⟩
theorem rule_b34c6488b7fd_13 (e : Evidence) :
    review check_b34c6488b7fd_13 e = outcome check_b34c6488b7fd_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b34c6488b7fd_13.context = .yes ∧ e.party check_b34c6488b7fd_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b34c6488b7fd_13.action = .yes ∧ qualification check_b34c6488b7fd_13 e = .yes :=
  review_iff check_b34c6488b7fd_13 e
example : tests check_b34c6488b7fd_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

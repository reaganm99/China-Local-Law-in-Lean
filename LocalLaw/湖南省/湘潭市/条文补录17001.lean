import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第十九条（节选）　教育主管部门应当会同公安、城市管理、市场监管、文旅广体、应急管理等有关主管部门建立健全学生安全区域制度，完善校园（幼儿园）及周边综合治理长效机制，做好安全防范工作。
同一主体整组行为的履行义务
-/
def check_12f1d109c61f_19 : Rule :=
  ⟨"本条适用范围与共同条件", "教育主管部门", "", "会同公安、城市管理、市场监管、文旅广体、应急管理等有关主管部门建立健全学生安全区域制度，完善校园（幼儿园）及周边综合治理长效机制，做好安全防范工作", .duty⟩
theorem rule_12f1d109c61f_19 (e : Evidence) :
    review check_12f1d109c61f_19 e = outcome check_12f1d109c61f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_12f1d109c61f_19.context = .yes ∧ e.party check_12f1d109c61f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12f1d109c61f_19.action = .yes ∧ qualification check_12f1d109c61f_19 e = .yes :=
  review_iff check_12f1d109c61f_19 e
example : tests check_12f1d109c61f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

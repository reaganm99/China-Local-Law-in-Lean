import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六十五条（节选）　安宁河流域县级以上地方人民政府应当与相邻同级人民政府加强在森林草原火灾的科学预防、信息共享、组织扑救、应急处置和防灭火基础设施建设衔接等方面的协同。
明示主体的整句履行义务
-/
def check_25d18bb74d44_65 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "安宁河流域县级以上地方人民政府", "", "与相邻同级人民政府加强在森林草原火灾的科学预防、信息共享、组织扑救、应急处置和防灭火基础设施建设衔接等方面的协同", .duty⟩
theorem rule_25d18bb74d44_65 (e : Evidence) :
    review check_25d18bb74d44_65 e = outcome check_25d18bb74d44_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_65.context = .yes ∧ e.party check_25d18bb74d44_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_65.action = .yes ∧ qualification check_25d18bb74d44_65 e = .yes :=
  review_iff check_25d18bb74d44_65 e
example : tests check_25d18bb74d44_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

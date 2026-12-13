import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第十一条（节选）　自治州人民政府市场监督管理部门应当会同中医药、医疗保障主管部门，
首项明确行为的履行义务
-/
def check_570e1d1c54eb_11 : Rule :=
  ⟨"本条适用范围与共同条件", "自治州人民政府市场监督管理部门", "", "会同中医药、医疗保障主管部门", .duty⟩
theorem rule_570e1d1c54eb_11 (e : Evidence) :
    review check_570e1d1c54eb_11 e = outcome check_570e1d1c54eb_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_11.context = .yes ∧ e.party check_570e1d1c54eb_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_11.action = .yes ∧ qualification check_570e1d1c54eb_11 e = .yes :=
  review_iff check_570e1d1c54eb_11 e
example : tests check_570e1d1c54eb_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

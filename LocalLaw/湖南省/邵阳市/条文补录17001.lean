import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邵阳市崀山脐橙产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193249a62c238fe
原文节选
第四条（节选）　市、新宁县人民政府应当加强崀山脐橙种质资源管理，加强对母本园（树）的保护与利用，支持选育优良单株和品种，建立优良种质资源档案。
同一主体整组行为的履行义务
-/
def check_225c2b875bbf_4 : Rule :=
  ⟨"本条适用范围与共同条件", "市、新宁县人民政府", "", "加强崀山脐橙种质资源管理，加强对母本园（树）的保护与利用，支持选育优良单株和品种，建立优良种质资源档案", .duty⟩
theorem rule_225c2b875bbf_4 (e : Evidence) :
    review check_225c2b875bbf_4 e = outcome check_225c2b875bbf_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_225c2b875bbf_4.context = .yes ∧ e.party check_225c2b875bbf_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_225c2b875bbf_4.action = .yes ∧ qualification check_225c2b875bbf_4 e = .yes :=
  review_iff check_225c2b875bbf_4 e
example : tests check_225c2b875bbf_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

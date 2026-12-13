import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第十一条（节选）　市、县级人民政府应当建设人工影响天气基础设施，建立、健全人工影响天气应急作业机制，组织人工影响天气作业单位开展人工增雨（雪）、防雹作业，减轻气象灾害的影响。
明示主体的整句履行义务
-/
def check_f1b305a135e4_11 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "建设人工影响天气基础设施，建立、健全人工影响天气应急作业机制，组织人工影响天气作业单位开展人工增雨（雪）、防雹作业，减轻气象灾害的影响", .duty⟩
theorem rule_f1b305a135e4_11 (e : Evidence) :
    review check_f1b305a135e4_11 e = outcome check_f1b305a135e4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1b305a135e4_11.context = .yes ∧ e.party check_f1b305a135e4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1b305a135e4_11.action = .yes ∧ qualification check_f1b305a135e4_11 e = .yes :=
  review_iff check_f1b305a135e4_11 e
example : tests check_f1b305a135e4_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

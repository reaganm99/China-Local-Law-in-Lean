import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第二十四条（节选）　省人民政府林业主管部门可以根据保护濒危、稀有、珍贵古树名木的需要，将古树名木种质资源纳入省级林木种质资源设施保存库。
明示主体的整句选择办理
-/
def check_0a1b5ce57a17_24 : Rule :=
  ⟨"省人民政府林业主管部门", "省人民政府林业主管部门", "", "根据保护濒危、稀有、珍贵古树名木的需要，将古树名木种质资源纳入省级林木种质资源设施保存库", .choice⟩
theorem rule_0a1b5ce57a17_24 (e : Evidence) :
    review check_0a1b5ce57a17_24 e = outcome check_0a1b5ce57a17_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a1b5ce57a17_24.context = .yes ∧ e.party check_0a1b5ce57a17_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a1b5ce57a17_24.action = .yes ∧ qualification check_0a1b5ce57a17_24 e = .yes :=
  review_iff check_0a1b5ce57a17_24 e
example : tests check_0a1b5ce57a17_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

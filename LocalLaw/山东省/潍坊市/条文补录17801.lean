import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第十五条（节选）　服务对象对12345热线工作人员的服务态度、工作效率和工作作风等，有权如实进行评价、投诉和举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fd39b590c43e_15 : Rule :=
  ⟨"服务对象对12345热线工作人员的服务态度、工作效率和工作作风等，", "本分句依上下文确定的适用主体", "如实", "进行评价、投诉和举报", .right⟩
theorem rule_fd39b590c43e_15 (e : Evidence) :
    review check_fd39b590c43e_15 e = outcome check_fd39b590c43e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd39b590c43e_15.context = .yes ∧ e.party check_fd39b590c43e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd39b590c43e_15.action = .yes ∧ qualification check_fd39b590c43e_15 e = .yes :=
  review_iff check_fd39b590c43e_15 e
example : tests check_fd39b590c43e_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

end LocalLaw.Supplement

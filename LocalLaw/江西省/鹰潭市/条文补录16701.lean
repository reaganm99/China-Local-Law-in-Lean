import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第二十四条（节选）　保护区管理机构可以按照规定，在进出江西阳际峰保护区的主要路口设立资源保护检查站。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_af16bb8c4a13_24 : Rule :=
  ⟨"本条适用范围与共同条件", "保护区管理机构", "", "按照规定，在进出江西阳际峰保护区的主要路口设立资源保护检查站", .choice⟩
theorem rule_af16bb8c4a13_24 (e : Evidence) :
    review check_af16bb8c4a13_24 e = outcome check_af16bb8c4a13_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_af16bb8c4a13_24.context = .yes ∧ e.party check_af16bb8c4a13_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af16bb8c4a13_24.action = .yes ∧ qualification check_af16bb8c4a13_24 e = .yes :=
  review_iff check_af16bb8c4a13_24 e
example : tests check_af16bb8c4a13_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第二十二条（节选）　任何单位或者个人不得伪造、变造或者使用伪造、变造的电动自行车号牌、行驶证;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5576143d476_22 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位或者个人", "", "伪造、变造或者使用伪造、变造的电动自行车号牌、行驶证", .ban⟩
theorem rule_a5576143d476_22 (e : Evidence) :
    review check_a5576143d476_22 e = outcome check_a5576143d476_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5576143d476_22.context = .yes ∧ e.party check_a5576143d476_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5576143d476_22.action = .yes ∧ qualification check_a5576143d476_22 e = .yes :=
  review_iff check_a5576143d476_22 e
example : tests check_a5576143d476_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

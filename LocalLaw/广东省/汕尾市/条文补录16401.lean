import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第五十九条（节选）　有关国家机关未能在期限内作出配套的具体规定，应当向市人民代表大会常务委员会说明情况。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_689b32c685c6_59 : Rule :=
  ⟨"有关国家机关未能在期限内作出配套的具体规定，", "本分句依上下文确定的适用主体", "", "向市人民代表大会常务委员会说明情况", .duty⟩
theorem rule_689b32c685c6_59 (e : Evidence) :
    review check_689b32c685c6_59 e = outcome check_689b32c685c6_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_689b32c685c6_59.context = .yes ∧ e.party check_689b32c685c6_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_689b32c685c6_59.action = .yes ∧ qualification check_689b32c685c6_59 e = .yes :=
  review_iff check_689b32c685c6_59 e
example : tests check_689b32c685c6_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

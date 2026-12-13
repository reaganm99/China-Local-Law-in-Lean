import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第十六条（节选）　禁止携带宠物进入嘉兴南湖中共“一大”会址、南湖革命纪念馆的保护控制范围。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_44e3c0022ed4_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "携带宠物进入嘉兴南湖中共“一大”会址、南湖革命纪念馆的保护控制范围", .ban⟩
theorem rule_44e3c0022ed4_16 (e : Evidence) :
    review check_44e3c0022ed4_16 e = outcome check_44e3c0022ed4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_44e3c0022ed4_16.context = .yes ∧ e.party check_44e3c0022ed4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44e3c0022ed4_16.action = .yes ∧ qualification check_44e3c0022ed4_16 e = .yes :=
  review_iff check_44e3c0022ed4_16 e
example : tests check_44e3c0022ed4_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

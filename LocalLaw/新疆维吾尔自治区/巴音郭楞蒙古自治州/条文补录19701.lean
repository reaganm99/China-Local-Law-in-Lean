import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第十六条（节选）　禁止在饮用水水源保护区、河流、湖泊、灌排渠设置排污口，兴建与水资源保护无关的建设项目，已设置的排污口应当限期拆除。
分句前提与独立禁止事项核查
-/
def check_573fad5025a7_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在饮用水水源保护区、河流、湖泊、灌排渠设置排污口", .ban⟩
theorem rule_573fad5025a7_16 (e : Evidence) :
    review check_573fad5025a7_16 e = outcome check_573fad5025a7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_16.context = .yes ∧ e.party check_573fad5025a7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_16.action = .yes ∧ qualification check_573fad5025a7_16 e = .yes :=
  review_iff check_573fad5025a7_16 e
example : tests check_573fad5025a7_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

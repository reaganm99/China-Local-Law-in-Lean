import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第五十条（节选）　在地下水超采区禁止新建地下水取水工程，并应当按照批准的地下水超采治理方案，采取推广节水农业、河湖地下水回补等措施，逐步实现地下水采补平衡；
分句前提与独立禁止事项核查
-/
def check_b9019dab9155_50 : Rule :=
  ⟨"在地下水超采区", "本分句依上下文确定的适用主体", "", "新建地下水取水工程", .ban⟩
theorem rule_b9019dab9155_50 (e : Evidence) :
    review check_b9019dab9155_50 e = outcome check_b9019dab9155_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_50.context = .yes ∧ e.party check_b9019dab9155_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_50.action = .yes ∧ qualification check_b9019dab9155_50 e = .yes :=
  review_iff check_b9019dab9155_50 e
example : tests check_b9019dab9155_50 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

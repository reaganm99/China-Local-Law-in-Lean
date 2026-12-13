import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第二十七条（节选）　不得在遗址上挖掘、取土，损坏城墙基础。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_58af7047817d_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在遗址上挖掘、取土，损坏城墙基础", .ban⟩
theorem rule_58af7047817d_27 (e : Evidence) :
    review check_58af7047817d_27 e = outcome check_58af7047817d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_58af7047817d_27.context = .yes ∧ e.party check_58af7047817d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58af7047817d_27.action = .yes ∧ qualification check_58af7047817d_27 e = .yes :=
  review_iff check_58af7047817d_27 e
example : tests check_58af7047817d_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

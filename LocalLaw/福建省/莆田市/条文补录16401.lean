import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第十八条（节选）　二级保护区内的农作物种植实行总面积控制，禁止进行耕地、园地开发。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e06f906e2bcf_18 : Rule :=
  ⟨"二级保护区内的农作物种植实行总面积控制，", "本分句依上下文确定的适用主体", "", "进行耕地、园地开发", .ban⟩
theorem rule_e06f906e2bcf_18 (e : Evidence) :
    review check_e06f906e2bcf_18 e = outcome check_e06f906e2bcf_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e06f906e2bcf_18.context = .yes ∧ e.party check_e06f906e2bcf_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e06f906e2bcf_18.action = .yes ∧ qualification check_e06f906e2bcf_18 e = .yes :=
  review_iff check_e06f906e2bcf_18 e
example : tests check_e06f906e2bcf_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第十七条（节选）　在自然保护区、风景名胜区、饮用水水源保护区、基本农田保护区和其他需要特别保护的区域内，禁止建设废弃食用菌包集中贮存、利用、处置的设施、场所和填埋场。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_104cfee60a20_17 : Rule :=
  ⟨"在自然保护区、风景名胜区、饮用水水源保护区、基本农田保护区和其他需要特别保护的区域内，", "本分句依上下文确定的适用主体", "", "建设废弃食用菌包集中贮存、利用、处置的设施、场所和填埋场", .ban⟩
theorem rule_104cfee60a20_17 (e : Evidence) :
    review check_104cfee60a20_17 e = outcome check_104cfee60a20_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_104cfee60a20_17.context = .yes ∧ e.party check_104cfee60a20_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_104cfee60a20_17.action = .yes ∧ qualification check_104cfee60a20_17 e = .yes :=
  review_iff check_104cfee60a20_17 e
example : tests check_104cfee60a20_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

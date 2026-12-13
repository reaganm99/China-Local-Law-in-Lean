import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第十条（节选）　村庄建设应当集约节约用地，优先利用原宅基地、空闲地、荒山荒地，合理安排各项建设用地，严格控制占用耕地，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ae0edef0af31_10 : Rule :=
  ⟨"本条适用范围与共同条件", "村庄建设", "", "集约节约用地，优先利用原宅基地、空闲地、荒山荒地，合理安排各项建设用地，严格控制占用耕地", .duty⟩
theorem rule_ae0edef0af31_10 (e : Evidence) :
    review check_ae0edef0af31_10 e = outcome check_ae0edef0af31_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae0edef0af31_10.context = .yes ∧ e.party check_ae0edef0af31_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae0edef0af31_10.action = .yes ∧ qualification check_ae0edef0af31_10 e = .yes :=
  review_iff check_ae0edef0af31_10 e
example : tests check_ae0edef0af31_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

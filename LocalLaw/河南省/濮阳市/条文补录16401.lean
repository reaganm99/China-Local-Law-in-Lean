import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第十四条（节选）　禁止在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域，建设农村生活垃圾处置设施、场所。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_409e03e541f8_14 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域，建设农村生活垃圾处置设施、场所", .ban⟩
theorem rule_409e03e541f8_14 (e : Evidence) :
    review check_409e03e541f8_14 e = outcome check_409e03e541f8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_409e03e541f8_14.context = .yes ∧ e.party check_409e03e541f8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_409e03e541f8_14.action = .yes ∧ qualification check_409e03e541f8_14 e = .yes :=
  review_iff check_409e03e541f8_14 e
example : tests check_409e03e541f8_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第十四条（节选）　未经法定程序，任何组织和个人不得擅自改变居家社区养老服务设施建设用地用途或者养老服务设施性质和用途，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5d1db6630303_14 : Rule :=
  ⟨"未经法定程序", "任何组织和个人", "", "擅自改变居家社区养老服务设施建设用地用途或者养老服务设施性质和用途", .ban⟩
theorem rule_5d1db6630303_14 (e : Evidence) :
    review check_5d1db6630303_14 e = outcome check_5d1db6630303_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d1db6630303_14.context = .yes ∧ e.party check_5d1db6630303_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d1db6630303_14.action = .yes ∧ qualification check_5d1db6630303_14 e = .yes :=
  review_iff check_5d1db6630303_14 e
example : tests check_5d1db6630303_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第五十七条（节选）　城镇管理主管部门根据政府购买服务的相关规定聘用协管员，协助行政执法人员开展城镇管理工作，宣传城镇管理相关法律法规，劝阻、制止城镇管理违法行为，但不得实施行政处罚和行政强制。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0a398d4df8c8_57 : Rule :=
  ⟨"城镇管理主管部门根据政府购买服务的相关规定聘用协管员，协助行政执法人员开展城镇管理工作，宣传城镇管理相关法律法规，劝阻、制止城镇管理违法行为，但", "本分句依上下文确定的适用主体", "", "实施行政处罚和行政强制", .ban⟩
theorem rule_0a398d4df8c8_57 (e : Evidence) :
    review check_0a398d4df8c8_57 e = outcome check_0a398d4df8c8_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a398d4df8c8_57.context = .yes ∧ e.party check_0a398d4df8c8_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a398d4df8c8_57.action = .yes ∧ qualification check_0a398d4df8c8_57 e = .yes :=
  review_iff check_0a398d4df8c8_57 e
example : tests check_0a398d4df8c8_57 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

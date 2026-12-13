import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第十九条（节选）　市、县（市、区）人民政府司法行政部门应当指导和推动法律服务机构为市场主体提供便捷高效的法律服务，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cad716ad2233_19 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府司法行政部门", "", "指导和推动法律服务机构为市场主体提供便捷高效的法律服务", .duty⟩
theorem rule_cad716ad2233_19 (e : Evidence) :
    review check_cad716ad2233_19 e = outcome check_cad716ad2233_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cad716ad2233_19.context = .yes ∧ e.party check_cad716ad2233_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cad716ad2233_19.action = .yes ∧ qualification check_cad716ad2233_19 e = .yes :=
  review_iff check_cad716ad2233_19 e
example : tests check_cad716ad2233_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第二十条（节选）　禁止在严格保护区域和限制开发区域采挖海砂、砂石，开展洗砂活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dde4cba85065_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在严格保护区域和限制开发区域采挖海砂、砂石，开展洗砂活动", .ban⟩
theorem rule_dde4cba85065_20 (e : Evidence) :
    review check_dde4cba85065_20 e = outcome check_dde4cba85065_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_dde4cba85065_20.context = .yes ∧ e.party check_dde4cba85065_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dde4cba85065_20.action = .yes ∧ qualification check_dde4cba85065_20 e = .yes :=
  review_iff check_dde4cba85065_20 e
example : tests check_dde4cba85065_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

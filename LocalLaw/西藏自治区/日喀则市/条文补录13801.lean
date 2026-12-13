import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第三十七条（节选）　物业服务人应当采取必要的安全保障措施，防止建筑物、构筑物或者其他设施及其搁置物、悬挂物发生脱落、坠落。
适用语境与履行义务
-/
def check_b6f896f333dd_37 : Rule :=
  ⟨"物业服务人", "物业服务人", "", "采取必要的安全保障措施，防止建筑物、构筑物或者其他设施及其搁置物、悬挂物发生脱落、坠落", .duty⟩
theorem rule_b6f896f333dd_37 (e : Evidence) :
    review check_b6f896f333dd_37 e = outcome check_b6f896f333dd_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6f896f333dd_37.context = .yes ∧ e.party check_b6f896f333dd_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6f896f333dd_37.action = .yes ∧ qualification check_b6f896f333dd_37 e = .yes :=
  review_iff check_b6f896f333dd_37 e
example : tests check_b6f896f333dd_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第三十四条（节选）　市、雅鲁藏布江流域县（区）人民政府应当因地制宜建设农村污水、垃圾处理设施，逐步推进农村污水、垃圾集中处理。
适用语境与履行义务
-/
def check_9b3688ca4533_34 : Rule :=
  ⟨"市、雅鲁藏布江流域县（区）人民政府", "市、雅鲁藏布江流域县（区）人民政府", "", "因地制宜建设农村污水、垃圾处理设施，逐步推进农村污水、垃圾集中处理", .duty⟩
theorem rule_9b3688ca4533_34 (e : Evidence) :
    review check_9b3688ca4533_34 e = outcome check_9b3688ca4533_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b3688ca4533_34.context = .yes ∧ e.party check_9b3688ca4533_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b3688ca4533_34.action = .yes ∧ qualification check_9b3688ca4533_34 e = .yes :=
  review_iff check_9b3688ca4533_34 e
example : tests check_9b3688ca4533_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

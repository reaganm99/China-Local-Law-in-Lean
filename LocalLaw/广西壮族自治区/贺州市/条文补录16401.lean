import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文节选
第十三条（节选）　需要举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当按照分级管理的规定，依法向公安机关提出申请，取得《焰火燃放许可证》，按照焰火燃放安全规程和经许可的燃放作业方案燃放。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e6f6df3e5137_13 : Rule :=
  ⟨"需要举办焰火晚会以及其他大型焰火燃放活动的", "主办单位", "", "按照分级管理的规定，依法向公安机关提出申请，取得《焰火燃放许可证》，按照焰火燃放安全规程和经许可的燃放作业方案燃放", .duty⟩
theorem rule_e6f6df3e5137_13 (e : Evidence) :
    review check_e6f6df3e5137_13 e = outcome check_e6f6df3e5137_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6f6df3e5137_13.context = .yes ∧ e.party check_e6f6df3e5137_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6f6df3e5137_13.action = .yes ∧ qualification check_e6f6df3e5137_13 e = .yes :=
  review_iff check_e6f6df3e5137_13 e
example : tests check_e6f6df3e5137_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

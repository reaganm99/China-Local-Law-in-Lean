import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第三十一条（节选）　城管执法部门应当根据违法行为的性质和危害后果在法定幅度内实施行政处罚；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_075d1a84ec31_31 : Rule :=
  ⟨"本条适用范围与共同条件", "城管执法部门", "", "根据违法行为的性质和危害后果在法定幅度内实施行政处罚", .duty⟩
theorem rule_075d1a84ec31_31 (e : Evidence) :
    review check_075d1a84ec31_31 e = outcome check_075d1a84ec31_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_075d1a84ec31_31.context = .yes ∧ e.party check_075d1a84ec31_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_075d1a84ec31_31.action = .yes ∧ qualification check_075d1a84ec31_31 e = .yes :=
  review_iff check_075d1a84ec31_31 e
example : tests check_075d1a84ec31_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第四条（节选）　文明行为促进工作应当坚持党的全面领导、坚持以人民为中心，遵循规范与倡导相结合、政府主导与社会共治相结合、重点治理与统筹推进相结合、教育与处罚相结合的原则，发挥公民主体作用，形成文明建设长效机制。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_72fe52c6eb0c_4 : Rule :=
  ⟨"本条适用范围与共同条件", "文明行为促进工作", "", "坚持党的全面领导、坚持以人民为中心，遵循规范与倡导相结合、政府主导与社会共治相结合、重点治理与统筹推进相结合、教育与处罚相结合的原则，发挥公民主体作用，形成文明建设长效机制", .duty⟩
theorem rule_72fe52c6eb0c_4 (e : Evidence) :
    review check_72fe52c6eb0c_4 e = outcome check_72fe52c6eb0c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_72fe52c6eb0c_4.context = .yes ∧ e.party check_72fe52c6eb0c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72fe52c6eb0c_4.action = .yes ∧ qualification check_72fe52c6eb0c_4 e = .yes :=
  review_iff check_72fe52c6eb0c_4 e
example : tests check_72fe52c6eb0c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

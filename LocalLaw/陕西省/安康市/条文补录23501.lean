import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第二十一条（节选）　（二）重要事件、战役、工程的发生地，应当加强建筑物、构筑物以及环境、景观特征的保护；
同一事项的主体范围与履行义务
-/
def check_279066df337a_21 : Rule :=
  ⟨"（二）重要事件、战役、工程的发生地", "依原条核实的行为主体或事项", "", "加强建筑物、构筑物以及环境、景观特征的保护", .duty⟩
theorem rule_279066df337a_21 (e : Evidence) :
    review check_279066df337a_21 e = outcome check_279066df337a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_279066df337a_21.context = .yes ∧ e.party check_279066df337a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_279066df337a_21.action = .yes ∧ qualification check_279066df337a_21 e = .yes :=
  review_iff check_279066df337a_21 e
example : tests check_279066df337a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

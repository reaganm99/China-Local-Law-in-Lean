import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第十三条（节选）　市、县（市、区）人民政府及其有关部门应当加强对红色资源的保护与利用，
首项明确行为的履行义务
-/
def check_7fd1e2458ee1_13 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府及其有关部门", "", "加强对红色资源的保护与利用", .duty⟩
theorem rule_7fd1e2458ee1_13 (e : Evidence) :
    review check_7fd1e2458ee1_13 e = outcome check_7fd1e2458ee1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fd1e2458ee1_13.context = .yes ∧ e.party check_7fd1e2458ee1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fd1e2458ee1_13.action = .yes ∧ qualification check_7fd1e2458ee1_13 e = .yes :=
  review_iff check_7fd1e2458ee1_13 e
example : tests check_7fd1e2458ee1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第二十三条（节选）　起草单位应当根据立法计划规定的时间提请常务委员会审议法规案，
首项明确行为的履行义务
-/
def check_ff8c0b74d175_23 : Rule :=
  ⟨"本条适用范围与共同条件", "起草单位", "", "根据立法计划规定的时间提请常务委员会审议法规案", .duty⟩
theorem rule_ff8c0b74d175_23 (e : Evidence) :
    review check_ff8c0b74d175_23 e = outcome check_ff8c0b74d175_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff8c0b74d175_23.context = .yes ∧ e.party check_ff8c0b74d175_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff8c0b74d175_23.action = .yes ∧ qualification check_ff8c0b74d175_23 e = .yes :=
  review_iff check_ff8c0b74d175_23 e
example : tests check_ff8c0b74d175_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

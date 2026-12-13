import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第三十三条（节选）　宠物随地便溺的，饲养人或管理人应当即时清理，
首项明确行为的履行义务
-/
def check_b8fd2ca845e3_33 : Rule :=
  ⟨"宠物随地便溺的", "饲养人或管理人", "", "即时清理", .duty⟩
theorem rule_b8fd2ca845e3_33 (e : Evidence) :
    review check_b8fd2ca845e3_33 e = outcome check_b8fd2ca845e3_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8fd2ca845e3_33.context = .yes ∧ e.party check_b8fd2ca845e3_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8fd2ca845e3_33.action = .yes ∧ qualification check_b8fd2ca845e3_33 e = .yes :=
  review_iff check_b8fd2ca845e3_33 e
example : tests check_b8fd2ca845e3_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第十四条（节选）　对城中村、老旧小区、老旧街区等区域进行更新、改造，应当同步规划、建设公共消防设施。
同一事项的主体范围与履行义务
-/
def check_499aab650e6e_14 : Rule :=
  ⟨"对城中村、老旧小区、老旧街区等区域进行更新、改造", "依原条核实的行为主体或事项", "同步", "规划、建设公共消防设施", .duty⟩
theorem rule_499aab650e6e_14 (e : Evidence) :
    review check_499aab650e6e_14 e = outcome check_499aab650e6e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_499aab650e6e_14.context = .yes ∧ e.party check_499aab650e6e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_499aab650e6e_14.action = .yes ∧ qualification check_499aab650e6e_14 e = .yes :=
  review_iff check_499aab650e6e_14 e
example : tests check_499aab650e6e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement

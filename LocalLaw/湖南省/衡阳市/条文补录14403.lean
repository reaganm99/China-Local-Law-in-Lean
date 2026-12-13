import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第八条（节选）　专项规划的主要内容应当纳入详细规划。
适用语境与履行义务
-/
def check_6354d1eb0403_8 : Rule :=
  ⟨"专项规划的主要内容", "专项规划的主要内容", "", "纳入详细规划", .duty⟩
theorem rule_6354d1eb0403_8 (e : Evidence) :
    review check_6354d1eb0403_8 e = outcome check_6354d1eb0403_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6354d1eb0403_8.context = .yes ∧ e.party check_6354d1eb0403_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6354d1eb0403_8.action = .yes ∧ qualification check_6354d1eb0403_8 e = .yes :=
  review_iff check_6354d1eb0403_8 e
example : tests check_6354d1eb0403_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

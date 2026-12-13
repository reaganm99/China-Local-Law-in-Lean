import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第三十一条（节选）　生活垃圾应当密闭运输，并运送到指定的生活垃圾转运站、处理厂内集中处置。
适用语境与履行义务
-/
def check_67478a49b90c_31 : Rule :=
  ⟨"生活垃圾", "生活垃圾", "", "密闭运输，并运送到指定的生活垃圾转运站、处理厂内集中处置", .duty⟩
theorem rule_67478a49b90c_31 (e : Evidence) :
    review check_67478a49b90c_31 e = outcome check_67478a49b90c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_67478a49b90c_31.context = .yes ∧ e.party check_67478a49b90c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67478a49b90c_31.action = .yes ∧ qualification check_67478a49b90c_31 e = .yes :=
  review_iff check_67478a49b90c_31 e
example : tests check_67478a49b90c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

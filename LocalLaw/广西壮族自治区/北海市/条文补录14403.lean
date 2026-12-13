import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第三十一条（节选）　商品交易市场的所有权人或者管理人应当保持市场环境整洁，并根据市场垃圾量设置密闭式垃圾收集容器，对垃圾实行日产日清。
适用语境与履行义务
-/
def check_1a2c3b94b74e_31 : Rule :=
  ⟨"商品交易市场的所有权人或者管理人", "商品交易市场的所有权人或者管理人", "", "保持市场环境整洁，并根据市场垃圾量设置密闭式垃圾收集容器，对垃圾实行日产日清", .duty⟩
theorem rule_1a2c3b94b74e_31 (e : Evidence) :
    review check_1a2c3b94b74e_31 e = outcome check_1a2c3b94b74e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a2c3b94b74e_31.context = .yes ∧ e.party check_1a2c3b94b74e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a2c3b94b74e_31.action = .yes ∧ qualification check_1a2c3b94b74e_31 e = .yes :=
  review_iff check_1a2c3b94b74e_31 e
example : tests check_1a2c3b94b74e_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
